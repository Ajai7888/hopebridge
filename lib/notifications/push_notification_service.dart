import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter/material.dart';

class PushNotificationService {
  static final FirebaseMessaging _firebaseMessaging =
      FirebaseMessaging.instance;
  static final FlutterLocalNotificationsPlugin _localNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  /// Initialize both foreground and background notifications
  static Future<void> initialize(BuildContext context) async {
    await _firebaseMessaging.requestPermission();

    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const InitializationSettings initSettings = InitializationSettings(
      android: androidSettings,
    );

    await _localNotificationsPlugin.initialize(initSettings);

    // Foreground messages
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      _showNotification(message);
    });

    // Background messages
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      _handleMessageTap(context, message);
    });
  }

  /// Retrieve device token (can be used to store in Firestore)
  static Future<String?> getDeviceToken() async {
    return await _firebaseMessaging.getToken();
  }

  /// Show local notification while app is in foreground
  static Future<void> _showNotification(RemoteMessage message) async {
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
          'default_channel',
          'Default Notifications',
          channelDescription: 'For all basic notifications',
          importance: Importance.max,
          priority: Priority.high,
        );

    const NotificationDetails notificationDetails = NotificationDetails(
      android: androidDetails,
    );

    await _localNotificationsPlugin.show(
      message.notification.hashCode,
      message.notification?.title ?? 'Alert',
      message.notification?.body ?? '',
      notificationDetails,
    );
  }

  /// Handle tap on notification
  static void _handleMessageTap(BuildContext context, RemoteMessage message) {
    final data = message.data;
    final String? type = data['type'];

    // Example: route based on type of message
    if (type == 'new_report') {
      Navigator.pushNamed(context, '/admin/reports');
    }
  }
}
