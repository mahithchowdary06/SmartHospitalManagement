import 'package:cloud_firestore/cloud_firestore.dart';

class NotificationModel {
  final String id;
  final String userId;
  final String title;
  final String message;
  final String type; // appointment_reminder, admin_announcement, etc.
  final DateTime sentAt;
  final bool readStatus;

  NotificationModel({
    required this.id,
    required this.userId,
    required this.title,
    required this.message,
    required this.type,
    required this.sentAt,
    this.readStatus = false,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      id: json['id'] ?? json['notification_id'] ?? '',
      userId: json['userId'] ?? json['user_id'] ?? '',
      title: json['title'] ?? '',
      message: json['message'] ?? '',
      type: json['type'] ?? 'general',
      sentAt: json['sentAt'] != null 
          ? (json['sentAt'] is Timestamp 
              ? (json['sentAt'] as Timestamp).toDate() 
              : DateTime.parse(json['sentAt']))
          : DateTime.now(),
      readStatus: json['readStatus'] ?? json['read_status'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'notification_id': id,
      'user_id': userId,
      'title': title,
      'message': message,
      'type': type,
      'sent_at': sentAt,
      'read_status': readStatus,
    };
  }
}