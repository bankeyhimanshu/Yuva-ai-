// lib/services/local_storage_service.dart
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart';     // ← Use UserModel

class LocalStorageService {
  final SharedPreferences _prefs;

  LocalStorageService(this._prefs);

  static const String _userKey = 'user';
  static const String _aptitudeDoneKey = 'aptitude_done';
  static const String _onboardingSeenKey = 'onboarding_seen';
  static const String _skillsKey = 'skills';

  // ================== USER ==================
  Future<UserModel?> getUser() async {
    final String? userJson = _prefs.getString(_userKey);
    if (userJson == null) return null;
    try {
      return UserModel.fromJson(jsonDecode(userJson));
    } catch (e) {
      return null;
    }
  }

  Future<void> saveUser(UserModel user) async {
    final String userJson = jsonEncode(user.toJson());
    await _prefs.setString(_userKey, userJson);
  }

  // ================== APTITUDE ==================
  Future<bool> isAptitudeDone() async {
    return _prefs.getBool(_aptitudeDoneKey) ?? false;
  }

  Future<void> setAptitudeDone(bool value) async {
    await _prefs.setBool(_aptitudeDoneKey, value);
  }

  // ================== ONBOARDING ==================
  Future<bool> isOnboardingSeen() async {
    return _prefs.getBool(_onboardingSeenKey) ?? false;
  }

  Future<void> setOnboardingSeen(bool value) async {
    await _prefs.setBool(_onboardingSeenKey, value);
  }

  // ================== SKILLS ==================
  Future<List<dynamic>> loadSkills() async {
    final String? skillsJson = _prefs.getString(_skillsKey);
    if (skillsJson == null) return [];
    try {
      return jsonDecode(skillsJson) as List<dynamic>;
    } catch (e) {
      return [];
    }
  }

  Future<void> saveSkills(List<dynamic> skills) async {
    await _prefs.setString(_skillsKey, jsonEncode(skills));
  }

  Future<void> clearSkills() async {
    await _prefs.remove(_skillsKey);
  }

  Future<void> clearAll() async {
    await _prefs.clear();
  }
}