import 'dart:io';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationHelper {
  static final notification = FlutterLocalNotificationsPlugin();
  static initialize() async {
    AndroidInitializationSettings android = AndroidInitializationSettings(
      '@mipmap/ic_launcher',
    );
    DarwinInitializationSettings ios = DarwinInitializationSettings();
    InitializationSettings initializationSettings = InitializationSettings(
      android: android,
      iOS: ios,
    );
    notification.initialize(initializationSettings);
    if (Platform.isAndroid) {
      await notification
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >()
          ?.requestNotificationsPermission();
    } else {
      await notification
          .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin
          >()
          ?.requestPermissions();
    }
  }

  static show(RemoteMessage message) async {
    AndroidNotificationDetails android = AndroidNotificationDetails(
      'channelId',
      'channelName',
    );
    DarwinNotificationDetails ios = DarwinNotificationDetails();
    NotificationDetails notificationDetails = NotificationDetails(
      android: android,
      iOS: ios,
    );
    await notification.show(
      message.hashCode,
      message.notification?.title,
      message.notification?.body,
      notificationDetails,
    );
  }
}
