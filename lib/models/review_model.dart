import 'package:cloud_firestore/cloud_firestore.dart';

class ReviewModel {
  final String id;
  final String appointmentId;
  final String doctorId;
  final String patientId;
  final double rating;
  final String comment;
  final DateTime createdAt;
  final bool verifiedPatient;

  ReviewModel({
    required this.id,
    required this.appointmentId,
    required this.doctorId,
    required this.patientId,
    required this.rating,
    required this.comment,
    required this.createdAt,
    this.verifiedPatient = true,
  });

  factory ReviewModel.fromJson(Map<String, dynamic> json) {
    return ReviewModel(
      id: json['id'] ?? json['review_id'] ?? '',
      appointmentId: json['appointmentId'] ?? json['appointment_id'] ?? '',
      doctorId: json['doctorId'] ?? json['doctor_id'] ?? '',
      patientId: json['patientId'] ?? json['patient_id'] ?? '',
      rating: (json['rating'] ?? 0).toDouble(),
      comment: json['comment'] ?? '',
      createdAt: json['createdAt'] != null 
          ? (json['createdAt'] is Timestamp 
              ? (json['createdAt'] as Timestamp).toDate() 
              : DateTime.parse(json['createdAt'].toString()))
          : DateTime.now(),
      verifiedPatient: json['verifiedPatient'] ?? json['verified_patient'] ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'review_id': id,
      'appointment_id': appointmentId,
      'doctor_id': doctorId,
      'patient_id': patientId,
      'rating': rating,
      'comment': comment,
      'created_at': createdAt,
      'verified_patient': verifiedPatient,
    };
  }
}