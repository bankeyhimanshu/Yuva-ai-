import 'package:shared_preferences/shared_preferences.dart';
import 'local_storage_service.dart';

class ServiceLocator {
  static late LocalStorageService localStorage;

  static Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    localStorage = LocalStorageService(prefs);
  }
}