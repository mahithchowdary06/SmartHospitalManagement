import 'package:cloud_firestore/cloud_firestore.dart';

class AppointmentModel {
  final String id;
  final String patientId;
  final String doctorId;
  final String? patientName; // Added for UI display
  final String? doctorName; // Added for UI display
  final DateTime appointmentDate;
  final String timeSlot;
  final String status; // booked, completed, cancelled, rescheduled
  final String paymentStatus; // paid, pending, not required
  final bool isPaid; // Simplified payment status for UI
  final String consultationMode; // "Online", "In-person"
  final String? consultationLink; // For online appointments
  final String reason;
  final double fee;
  final String? prescriptionUrl;
  final String? diagnosisSummary;
  final DateTime? followUpDate;
  final bool feedbackGiven;
  final String? cancellationReason;
  final int? queueNumber;
  final int durationMinutes;
  final String bookingChannel; // "Mobile App", "Website", "Admin Panel"
  final DateTime createdAt;
  final DateTime? updatedAt;
  final String? notes;
  final bool reminderSent;

  AppointmentModel({
    required this.id,
    required this.patientId,
    required this.doctorId,
    this.patientName,
    this.doctorName,
    required this.appointmentDate,
    required this.timeSlot,
    required this.status,
    required this.paymentStatus,
    this.isPaid = false,
    this.consultationMode = "In-person",
    this.consultationLink,
    required this.reason,
    required this.fee,
    this.prescriptionUrl,
    this.diagnosisSummary,
    this.followUpDate,
    this.feedbackGiven = false,
    this.cancellationReason,
    this.queueNumber,
    this.durationMinutes = 30,
    this.bookingChannel = "Mobile App",
    required this.createdAt,
    this.updatedAt,
    this.notes,
    this.reminderSent = false,
  });

  factory AppointmentModel.fromJson(Map<String, dynamic> json) {
    return AppointmentModel(
      id: json['id'] ?? '',
      patientId: json['patientId'] ?? json['patient_id'] ?? '',
      doctorId: json['doctorId'] ?? json['doctor_id'] ?? '',
      patientName: json['patientName'] ?? json['patient_name'],
      doctorName: json['doctorName'] ?? json['doctor_name'],
      appointmentDate: json['appointmentDate'] != null 
          ? (json['appointmentDate'] is Timestamp 
              ? (json['appointmentDate'] as Timestamp).toDate() 
              : DateTime.parse(json['appointmentDate'].toString()))
          : DateTime.now(),
      timeSlot: json['timeSlot'] ?? json['time_slot'] ?? '',
      status: json['status'] ?? 'booked',
      paymentStatus: json['paymentStatus'] ?? json['payment_status'] ?? 'pending',
      isPaid: json['isPaid'] ?? json['is_paid'] ?? (json['paymentStatus'] == 'paid' || json['payment_status'] == 'paid'),
      consultationMode: json['consultationMode'] ?? json['consultation_mode'] ?? 'In-person',
      consultationLink: json['consultationLink'] ?? json['consultation_link'],
      reason: json['reason'] ?? '',
      fee: (json['fee'] ?? 0).toDouble(),
      prescriptionUrl: json['prescriptionUrl'] ?? json['prescription_url'],
      diagnosisSummary: json['diagnosisSummary'] ?? json['diagnosis_summary'],
      followUpDate: json['followUpDate'] != null 
          ? (json['followUpDate'] is Timestamp 
              ? (json['followUpDate'] as Timestamp).toDate() 
              : DateTime.parse(json['followUpDate'].toString()))
          : null,
      feedbackGiven: json['feedbackGiven'] ?? json['feedback_given'] ?? false,
      cancellationReason: json['cancellationReason'] ?? json['cancellation_reason'],
      queueNumber: json['queueNumber'] ?? json['queue_number'],
      durationMinutes: json['durationMinutes'] ?? json['duration_minutes'] ?? 30,
      bookingChannel: json['bookingChannel'] ?? json['booking_channel'] ?? 'Mobile App',
      createdAt: json['createdAt'] != null 
          ? (json['createdAt'] is Timestamp 
              ? (json['createdAt'] as Timestamp).toDate() 
              : DateTime.parse(json['createdAt'].toString()))
          : DateTime.now(),
      updatedAt: json['updatedAt'] != null 
          ? (json['updatedAt'] is Timestamp 
              ? (json['updatedAt'] as Timestamp).toDate() 
              : DateTime.parse(json['updatedAt'].toString()))
          : null,
      notes: json['notes'],
      reminderSent: json['reminderSent'] ?? json['reminder_sent'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'patient_id': patientId,
      'doctor_id': doctorId,
      'patient_name': patientName,
      'doctor_name': doctorName,
      'appointment_date': appointmentDate,
      'time_slot': timeSlot,
      'status': status,
      'payment_status': paymentStatus,
      'is_paid': isPaid,
      'consultation_mode': consultationMode,
      'consultation_link': consultationLink,
      'reason': reason,
      'fee': fee,
      'prescription_url': prescriptionUrl,
      'diagnosis_summary': diagnosisSummary,
      'follow_up_date': followUpDate,
      'feedback_given': feedbackGiven,
      'cancellation_reason': cancellationReason,
      'queue_number': queueNumber,
      'duration_minutes': durationMinutes,
      'booking_channel': bookingChannel,
      'created_at': createdAt,
      'updated_at': updatedAt ?? DateTime.now(),
      'notes': notes,
      'reminder_sent': reminderSent,
    };
  }
}