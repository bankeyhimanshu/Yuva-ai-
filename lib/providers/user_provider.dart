import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../services/service_locator.dart';
class UserProvider extends ChangeNotifier {
  UserModel? _user;
  bool _isLoggedIn = false;
  bool _isLoading = false;
  String? _errorMessage;

  UserModel? get user => _user;
  bool get isLoggedIn => _isLoggedIn;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> init() async {
    _isLoading = true;
    notifyListeners();

    _user = await ServiceLocator.localStorage.getUser();
    _isLoggedIn = _user != null;

    _isLoading = false;
    notifyListeners();
  }

  Future<bool> register({
    required String name,
    required String email,
    required String password,
    required String college,
    required String branch,
    required String year,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final user = UserModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: name,
        email: email,
        password: password,
        college: college,
        branch: branch,
        year: year,
        aptitudeCompleted: false,
        isPremium: false,
        aptitudeScores: {},
        createdAt: DateTime.now(),
      );

      await ServiceLocator.localStorage.saveUser(user);
      _user = user;
      _isLoggedIn = true;
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Registration failed. Try again.';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> login(String email, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final saved = await ServiceLocator.localStorage.getUser();
      if (saved == null) {
        _errorMessage = 'Email registered nahi hai';
        _isLoading = false;
        notifyListeners();
        return false;
      }
      if (saved.email != email) {
        _errorMessage = 'Email registered nahi hai';
        _isLoading = false;
        notifyListeners();
        return false;
      }
      if (saved.password != password) {
        _errorMessage = 'Password galat hai';
        _isLoading = false;
        notifyListeners();
        return false;
      }

      _user = saved;
      _isLoggedIn = true;
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Login failed. Try again.';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<void> markAptitudeDone(Map<String, dynamic> scores) async {
    if (_user == null) return;

    final updated = _user!.copyWith(
      aptitudeCompleted: true,
      aptitudeScores: scores,
    );

    await ServiceLocator.localStorage.saveUser(updated);
    _user = updated;
    await ServiceLocator.localStorage.setAptitudeDone(true);
    notifyListeners();
  }

  Future<void> logout() async {
    await ServiceLocator.localStorage.clearAll();
    _user = null;
    _isLoggedIn = false;
    notifyListeners();
  }
}