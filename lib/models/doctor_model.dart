import 'package:cloud_firestore/cloud_firestore.dart';

class DoctorModel {
  final String id;
  final String userId;
  final String name;
  final String specialization;
  final String qualification;
  final int experienceYears;
  final String email;
  final String phoneNumber;
  final List<String> availableDays;
  final List<Map<String, dynamic>> availableSlots;
  final String profileImageUrl;
  final String hospitalName;
  final double consultationFee;
  final String bio;
  final List<String> languagesSpoken;
  final List<String> awards;
  final List<String> servicesOffered;
  final String consultationType; // "In-person", "Online", or "Both"
  final String? videoConsultationLink;
  final String availabilityStatus; // "Available", "On Leave", "Busy"
  final String averageConsultationTime;
  final Map<String, int> ratingsHistory; // Breakdown of ratings (1⭐ → 5⭐ counts)
  final DateTime? lastSeen;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final double rating;
  final int totalRatings;
  final bool isAvailable;
  
  // Getter methods for backward compatibility
  int get experience => experienceYears;
  String get imageUrl => profileImageUrl;
  String get about => bio;

  DoctorModel({
    required this.id,
    required this.userId,
    required this.name,
    required this.specialization,
    required this.qualification,
    required this.experienceYears,
    required this.email,
    required this.phoneNumber,
    required this.availableDays,
    required this.availableSlots,
    required this.profileImageUrl,
    required this.hospitalName,
    required this.consultationFee,
    required this.bio,
    this.languagesSpoken = const [],
    this.awards = const [],
    this.servicesOffered = const [],
    this.consultationType = "In-person",
    this.videoConsultationLink,
    this.availabilityStatus = "Available",
    this.averageConsultationTime = "30 minutes",
    this.ratingsHistory = const {},
    this.lastSeen,
    required this.createdAt,
    this.updatedAt,
    this.rating = 0.0,
    this.totalRatings = 0,
    this.isAvailable = true,
  });

  factory DoctorModel.fromJson(Map<String, dynamic> json) {
    return DoctorModel(
      id: json['id'] ?? json['doctor_id'] ?? '',
      userId: json['userId'] ?? json['user_id'] ?? '',
      name: json['name'] ?? '',
      specialization: json['specialization'] ?? '',
      qualification: json['qualification'] ?? '',
      experienceYears: json['experienceYears'] ?? json['experience_years'] ?? 0,
      email: json['email'] ?? '',
      phoneNumber: json['phoneNumber'] ?? json['phone_number'] ?? '',
      availableDays: List<String>.from(json['availableDays'] ?? json['available_days'] ?? []),
      availableSlots: List<Map<String, dynamic>>.from(json['availableSlots'] ?? json['available_slots'] ?? []),
      profileImageUrl: json['profileImageUrl'] ?? json['profile_image_url'] ?? '',
      hospitalName: json['hospitalName'] ?? json['hospital_name'] ?? '',
      consultationFee: (json['consultationFee'] ?? json['consultation_fee'] ?? 0).toDouble(),
      bio: json['bio'] ?? json['about'] ?? '',
      languagesSpoken: List<String>.from(json['languagesSpoken'] ?? json['languages_spoken'] ?? []),
      awards: List<String>.from(json['awards'] ?? []),
      servicesOffered: List<String>.from(json['servicesOffered'] ?? json['services_offered'] ?? []),
      consultationType: json['consultationType'] ?? json['consultation_type'] ?? 'In-person',
      videoConsultationLink: json['videoConsultationLink'] ?? json['video_consultation_link'],
      availabilityStatus: json['availabilityStatus'] ?? json['availability_status'] ?? 'Available',
      averageConsultationTime: json['averageConsultationTime'] ?? json['average_consultation_time'] ?? '30 minutes',
      ratingsHistory: Map<String, int>.from(json['ratingsHistory'] ?? json['ratings_history'] ?? {}),
      lastSeen: json['lastSeen'] != null 
          ? (json['lastSeen'] is Timestamp 
              ? (json['lastSeen'] as Timestamp).toDate() 
              : (json['lastSeen'] is DateTime 
                  ? json['lastSeen'] 
                  : DateTime.parse(json['lastSeen'].toString())))
          : null,
      createdAt: json['createdAt'] != null 
          ? (json['createdAt'] is Timestamp 
              ? (json['createdAt'] as Timestamp).toDate() 
              : (json['createdAt'] is DateTime 
                  ? json['createdAt'] 
                  : DateTime.parse(json['createdAt'].toString())))
          : DateTime.now(),
      updatedAt: json['updatedAt'] != null 
          ? (json['updatedAt'] is Timestamp 
              ? (json['updatedAt'] as Timestamp).toDate() 
              : (json['updatedAt'] is DateTime 
                  ? json['updatedAt'] 
                  : DateTime.parse(json['updatedAt'].toString())))
          : null,
      rating: (json['rating'] ?? 0).toDouble(),
      totalRatings: json['totalRatings'] ?? json['total_reviews'] ?? 0,
      isAvailable: json['isAvailable'] ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'doctor_id': id,
      'user_id': userId,
      'name': name,
      'specialization': specialization,
      'qualification': qualification,
      'experience_years': experienceYears,
      'email': email,
      'phone_number': phoneNumber,
      'available_days': availableDays,
      'available_slots': availableSlots,
      'profile_image_url': profileImageUrl,
      'hospital_name': hospitalName,
      'consultation_fee': consultationFee,
      'bio': bio,
      'languages_spoken': languagesSpoken,
      'awards': awards,
      'services_offered': servicesOffered,
      'consultation_type': consultationType,
      'video_consultation_link': videoConsultationLink,
      'availability_status': availabilityStatus,
      'average_consultation_time': averageConsultationTime,
      'ratings_history': ratingsHistory,
      'last_seen': lastSeen,
      'created_at': createdAt,
      'updated_at': updatedAt ?? DateTime.now(),
      'rating': rating,
      'total_ratings': totalRatings,
      'is_available': isAvailable,
    };
  }
}