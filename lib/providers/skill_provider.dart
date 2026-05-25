import 'package:flutter/material.dart';
import '../models/skill_model.dart';
import '../services/decay_service.dart';
import '../services/local_storage_service.dart';

class SkillProvider extends ChangeNotifier {
  List<SkillModel> _skills = [];
  bool _isLoading = false;
  final DecayService _decay = DecayService();
  final LocalStorageService _storage = LocalStorageService(); // Add this instance

  List<SkillModel> get skills => _skills;
  bool get isLoading => _isLoading;

  double get overallScore {
    if (_skills.isEmpty) return 0;
    return _skills.map((s) => s.currentRetention).reduce((a, b) => a + b) /
        _skills.length;
  }

  List<SkillModel> get criticalSkills =>
      _skills.where((s) => s.currentRetention < 40).toList();

  SkillModel? get topSkill => _skills.isEmpty
      ? null
      : _skills.reduce(
          (a, b) => a.currentRetention > b.currentRetention ? a : b);

  int get totalStreakDays => _skills.isEmpty
      ? 0
      : _skills.map((s) => s.streakDays).reduce((a, b) => a + b);

  Future<void> loadAndUpdateSkills() async {
    _isLoading = true;
    notifyListeners();

    _skills = await _storage.getSkills(); // Use _storage instance

    // Update retention based on decay
    for (var skill in _skills) {
      final daysSince = DateTime.now().difference(skill.lastPracticed).inDays;
      skill.currentRetention = _decay.calculateRetention(daysSince, skill.type);
    }

    await _storage.saveSkills(_skills); // Use _storage instance
    _isLoading = false;
    notifyListeners();
  }

  Future<void> addSkill(SkillModel skill) async {
    _skills.add(skill);
    await _storage.saveSkills(_skills); // Use _storage instance
    notifyListeners();
  }

  Future<void> practiceSkill(String skillId, int quizScore) async {
    final index = _skills.indexWhere((s) => s.id == skillId);
    if (index == -1) return;

    final skill = _skills[index];
    final newRetention = _decay.updateAfterPractice(
      skill.currentRetention,
      quizScore,
    );

    final updatedSkill = skill.copyWith(
      currentRetention: newRetention,
      lastPracticed: DateTime.now(),
      streakDays: skill.streakDays + 1,
      practiceHistory: [
        ...skill.practiceHistory,
        {
          'date': DateTime.now().toIso8601String(),
          'score': quizScore,
          'retentionAfter': newRetention,
        }
      ],
    );

    _skills[index] = updatedSkill;
    await _storage.saveSkills(_skills); // Use _storage instance
    notifyListeners();
  }

  Future<void> deleteSkill(String skillId) async {
    _skills.removeWhere((s) => s.id == skillId);
    await _storage.saveSkills(_skills); // Use _storage instance
    notifyListeners();
  }
}