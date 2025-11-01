import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter_native_timezone/flutter_native_timezone.dart';
// No change required in this file; add the missing dependency to pubspec.yaml:
// dependencies:
//   timezone: ^0.9.1
// No change required in this file; add the missing dependency to pubspec.yaml:
// dependencies:
//   timezone: ^0.9.1
// (No change needed in this file; add the missing dependency to pubspec.yaml:
// dependencies:
//   timezone: ^0.9.1)

import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest_all.dart' as tz_data;

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  // Initialize the notification service
  Future<void> init() async {
    // Initialize timezone data
    tz_data.initializeTimeZones();

    // Request permission for notifications
    await _firebaseMessaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    // Initialize local notifications
    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const DarwinInitializationSettings iosSettings =
        DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );
    const InitializationSettings initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _flutterLocalNotificationsPlugin.initialize(
      initSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response) {
        // Handle notification tap
      },
    );

    // Handle background messages
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

    // Handle foreground messages
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      _showLocalNotification(message);
    });

    // Get FCM token and save to Firestore
    await _saveTokenToFirestore();
  }

  Future<void> _saveTokenToFirestore() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      final token = await _firebaseMessaging.getToken();
      if (token != null) {
        await FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .update({
          'fcmToken': token,
          'lastTokenUpdate': FieldValue.serverTimestamp(),
        });
      }
    }
  }

  Future<void> _showLocalNotification(RemoteMessage message) async {
    final notification = message.notification;
    final android = message.notification?.android;

    if (notification != null) {
      await _flutterLocalNotificationsPlugin.show(
        notification.hashCode,
        notification.title,
        notification.body,
        NotificationDetails(
          android: AndroidNotificationDetails(
            'appointment_channel',
            'Appointment Notifications',
            channelDescription: 'Notifications for appointment reminders',
            importance: Importance.high,
            priority: Priority.high,
            icon: android?.smallIcon,
          ),
          iOS: const DarwinNotificationDetails(
            presentAlert: true,
            presentBadge: true,
            presentSound: true,
          ),
        ),
        payload: message.data['appointmentId'],
      );
    }
  }

  Future<void> scheduleAppointmentReminder(
    String appointmentId,
    String doctorName,
    DateTime appointmentDate,
    String timeSlot,
  ) async {
    // Schedule a notification 24 hours before the appointment
    final scheduledDate = appointmentDate.subtract(const Duration(hours: 24));

    if (scheduledDate.isAfter(DateTime.now())) {
      const androidDetails = AndroidNotificationDetails(
        'appointment_reminder_channel',
        'Appointment Reminders',
        channelDescription: 'Reminders for upcoming appointments',
        importance: Importance.high,
        priority: Priority.high,
      );

      const iosDetails = DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: true,
      );

      final platformDetails = const NotificationDetails(
        android: androidDetails,
        iOS: iosDetails,
      );

      await _flutterLocalNotificationsPlugin.zonedSchedule(
        appointmentId.hashCode,
        'Appointment Reminder',
        'You have an appointment with $doctorName tomorrow at $timeSlot',
        tz.TZDateTime.from(scheduledDate, tz.local),
        platformDetails,
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
        payload: appointmentId,
      );
    }

    // Schedule another notification 1 hour before the appointment
    final oneHourBefore = appointmentDate.subtract(const Duration(hours: 1));

    if (oneHourBefore.isAfter(DateTime.now())) {
      const androidDetails = AndroidNotificationDetails(
        'appointment_reminder_channel',
        'Appointment Reminders',
        channelDescription: 'Reminders for upcoming appointments',
        importance: Importance.high,
        priority: Priority.high,
      );

      const iosDetails = DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: true,
      );

      final platformDetails = NotificationDetails(
        android: androidDetails,
        iOS: iosDetails,
      );

      await _flutterLocalNotificationsPlugin.zonedSchedule(
        '${appointmentId}_1hour'.hashCode,
        'Upcoming Appointment',
        'Your appointment with $doctorName is in 1 hour at $timeSlot',
        tz.TZDateTime.from(oneHourBefore, tz.local),
        platformDetails,
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
        payload: appointmentId,
      );
    }
  }

  Future<void> cancelAppointmentReminders(String appointmentId) async {
    await _flutterLocalNotificationsPlugin.cancel(appointmentId.hashCode);
    await _flutterLocalNotificationsPlugin
        .cancel('${appointmentId}_1hour'.hashCode);
  }
}

// Handle background messages
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // Handle background messages
  // Consider using a logging framework like 'logger' or 'dart:developer' for production logging
  // Example: log('Handling a background message: ${message.messageId}');
}
