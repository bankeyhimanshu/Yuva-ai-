import 'package:flutter/material.dart';
import '../models/skill_model.dart';
import '../services/decay_service.dart';
import '../services/local_storage_service.dart';
import '../services/service_locator.dart';

class SkillProvider extends ChangeNotifier {
  List<SkillModel> _skills = [];
  bool _isLoading = false;
  final DecayService _decay = DecayService();
  final LocalStorageService _storage = ServiceLocator.localStorage;

  List<SkillModel> get skills => _skills;
  bool get isLoading => _isLoading;
  int get skillCount => _skills.length;

  /// Calculate overall retention score
  double get overallScore {
    if (_skills.isEmpty) return 0;
    
    double totalRetention = 0;
    for (var skill in _skills) {
      final daysSince = DateTime.now().difference(skill.lastPracticed).inDays;
      final retention = _decay.calculateRetention(daysSince, skill.type);
      totalRetention += retention;
    }
    
    return totalRetention / _skills.length;
  }

  /// Get skills with retention below 40%
  List<SkillModel> get criticalSkills {
    List<SkillModel> critical = [];
    
    for (var skill in _skills) {
      final daysSince = DateTime.now().difference(skill.lastPracticed).inDays;
      final retention = _decay.calculateRetention(daysSince, skill.type);
      
      if (retention < 40) {
        critical.add(skill);
      }
    }
    
    return critical;
  }

  /// Get skill with highest retention
  SkillModel? get topSkill {
    if (_skills.isEmpty) return null;
    
    SkillModel? top;
    double maxRetention = 0;
    
    for (var skill in _skills) {
      final daysSince = DateTime.now().difference(skill.lastPracticed).inDays;
      final retention = _decay.calculateRetention(daysSince, skill.type);
      
      if (retention > maxRetention) {
        maxRetention = retention;
        top = skill;
      }
    }
    
    return top;
  }

  /// Get total practice streak days
  int get totalStreakDays {
    if (_skills.isEmpty) return 0;
    
    int total = 0;
    for (var skill in _skills) {
      total += skill.streakDays;
    }
    
    return total;
  }

  /// Load skills from storage and update retention values
  Future<void> loadAndUpdateSkills() async {
    _isLoading = true;
    notifyListeners();

    try {
      // Load skills from local storage
      final skillsData = await _storage.loadSkills();
      _skills = skillsData.map((data) => SkillModel.fromJson(data)).toList();

      // Update retention based on decay
      for (int i = 0; i < _skills.length; i++) {
        final skill = _skills[i];
        final daysSince = DateTime.now().difference(skill.lastPracticed).inDays;
        final updatedRetention = _decay.calculateRetention(daysSince, skill.type);
        
        // Update the skill's current retention
        skill.currentRetention = updatedRetention;
      }
      
      await _saveSkills();
      
    } catch (e) {
      print('Error loading skills: $e');
      _skills = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Get current retention for a skill
  double getSkillRetention(SkillModel skill) {
    final daysSince = DateTime.now().difference(skill.lastPracticed).inDays;
    return _decay.calculateRetention(daysSince, skill.type);
  }

  /// Add new skill
  Future<void> addSkill(SkillModel skill) async {
    _skills.add(skill);
    await _saveSkills();
    notifyListeners();
  }

  /// Practice a skill and update retention
  Future<void> practiceSkill(String skillId, int quizScore) async {
    final index = _skills.indexWhere((s) => s.id == skillId);
    if (index == -1) {
      print('Skill not found with id: $skillId');
      return;
    }

    final skill = _skills[index];
    
    // Calculate current retention before practice
    final daysSince = DateTime.now().difference(skill.lastPracticed).inDays;
    final currentRetention = _decay.calculateRetention(daysSince, skill.type);
    
    // Calculate new retention after practice
    final newRetention = _decay.updateAfterPractice(
      currentRetention,
      quizScore,
    );

    // Add to practice history
    final updatedHistory = [
      ...skill.practiceHistory,
      {
        'date': DateTime.now().toIso8601String(),
        'score': quizScore,
        'retentionAfter': newRetention,
      }
    ];

    // Update skill properties
    skill.currentRetention = newRetention;
    skill.lastPracticed = DateTime.now();
    skill.streakDays = skill.streakDays + 1;
    skill.practiceHistory = updatedHistory;

    notifyListeners();
    await _saveSkills();
  }

  /// Update skill by index
  Future<void> updateSkill(int index, SkillModel skill) async {
    if (index >= 0 && index < _skills.length) {
      _skills[index] = skill;
      await _saveSkills();
      notifyListeners();
    }
  }

  /// Update skill by name
  Future<void> updateSkillByName(String name, SkillModel updatedSkill) async {
    final index = _skills.indexWhere((s) => s.name == name);
    if (index != -1) {
      _skills[index] = updatedSkill;
      await _saveSkills();
      notifyListeners();
    }
  }

  /// Update skill by ID
  Future<void> updateSkillById(String id, SkillModel updatedSkill) async {
    final index = _skills.indexWhere((s) => s.id == id);
    if (index != -1) {
      _skills[index] = updatedSkill;
      await _saveSkills();
      notifyListeners();
    }
  }

  /// Delete skill by name
  Future<void> deleteSkill(String skillName) async {
    _skills.removeWhere((s) => s.name == skillName);
    await _saveSkills();
    notifyListeners();
  }

  /// Delete skill by ID
  Future<void> deleteSkillById(String skillId) async {
    _skills.removeWhere((s) => s.id == skillId);
    await _saveSkills();
    notifyListeners();
  }

  /// Delete skill by index
  Future<void> deleteSkillAt(int index) async {
    if (index >= 0 && index < _skills.length) {
      _skills.removeAt(index);
      await _saveSkills();
      notifyListeners();
    }
  }

  /// Clear all skills
  Future<void> clearAllSkills() async {
    _skills.clear();
    await _storage.clearSkills();
    notifyListeners();
  }

  /// Save skills to local storage
  Future<void> _saveSkills() async {
    try {
      final skillsData = _skills.map((skill) => skill.toJson()).toList();
      await _storage.saveSkills(skillsData);
    } catch (e) {
      print('Error saving skills: $e');
    }
  }

  /// Get skill by name
  SkillModel? getSkillByName(String name) {
    try {
      return _skills.firstWhere((s) => s.name == name);
    } catch (e) {
      return null;
    }
  }

  /// Get skill by ID
  SkillModel? getSkillById(String id) {
    try {
      return _skills.firstWhere((s) => s.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Get skill by index
  SkillModel? getSkill(int index) {
    if (index >= 0 && index < _skills.length) {
      return _skills[index];
    }
    return null;
  }

  /// Get skills by type
  List<SkillModel> getSkillsByType(String type) {
    return _skills.where((s) => s.type == type).toList();
  }

  /// Get skills that need practice today
  List<SkillModel> get skillsNeedingPractice {
    List<SkillModel> needsPractice = [];
    
    for (var skill in _skills) {
      final daysSince = DateTime.now().difference(skill.lastPracticed).inDays;
      final retention = _decay.calculateRetention(daysSince, skill.type);
      
      // If retention below 60% or last practiced more than 2 days ago
      if (retention < 60 || daysSince > 2) {
        needsPractice.add(skill);
      }
    }
    
    // Sort by retention (lowest first)
    needsPractice.sort((a, b) {
      final retentionA = getSkillRetention(a);
      final retentionB = getSkillRetention(b);
      return retentionA.compareTo(retentionB);
    });
    
    return needsPractice;
  }

  /// Get average quiz score for a skill
  double getAverageScore(SkillModel skill) {
    if (skill.practiceHistory.isEmpty) return 0;
    
    double total = 0;
    for (var entry in skill.practiceHistory) {
      final score = entry['score'];
      if (score is int) {
        total += score.toDouble();
      } else if (score is double) {
        total += score;
      }
    }
    
    return total / skill.practiceHistory.length;
  }

  /// Check if skill was practiced today
  bool isPracticedToday(SkillModel skill) {
    final today = DateTime.now();
    final lastPracticed = skill.lastPracticed;
    
    return today.year == lastPracticed.year &&
           today.month == lastPracticed.month &&
           today.day == lastPracticed.day;
  }

  /// Refresh skills from storage
  Future<void> refresh() async {
    await loadAndUpdateSkills();
  }
}