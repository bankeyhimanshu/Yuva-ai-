import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();

  Future<void> init() async {
    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const settings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _notifications.initialize(settings);
  }

  Future<void> scheduleDailyReminder() async {
    const androidDetails = AndroidNotificationDetails(
      'daily_reminder',
      'Daily Skill Practice',
      channelDescription: 'Daily reminders to practice your skills',
      importance: Importance.high,
      priority: Priority.high,
    );

    const iosDetails = DarwinNotificationDetails();

    const details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _notifications.show(
      0,
      'YuvaAI Reminder 🔔',
      'Teri skills rust ho rahi hain! Aaj 20 min practice kar le.',
      details,
    );
  }

  Future<void> showSkillDecayAlert(String skillName, double retention) async {
    const androidDetails = AndroidNotificationDetails(
      'skill_decay',
      'Skill Decay Alerts',
      channelDescription: 'Alerts when skills are decaying',
      importance: Importance.max,
      priority: Priority.max,
    );

    const iosDetails = DarwinNotificationDetails();

    const details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _notifications.show(
      1,
      'Critical: $skillName Decay Alert! 🔴',
      'Retention: ${retention.toStringAsFixed(0)}% — Practice karo abhi!',
      details,
    );
  }
}