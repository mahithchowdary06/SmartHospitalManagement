import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String role; // patient, doctor, admin
  final String? profileImageUrl;
  final DateTime? dateOfBirth;
  final String? gender;
  final String? address;
  final String? bloodGroup;
  final List<String> allergies;
  final List<String> medicalConditions;
  final Map<String, String>? emergencyContact;
  final String? insuranceProvider;
  final String? insuranceNumber;
  final String? preferredHospital;
  final Map<String, bool> notificationPreferences;
  final bool darkModePreference;
  final String languagePreference;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final bool isActive;
  final Map<String, dynamic>? permissions;

  var phoneNumber; // For admin users

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.role,
    this.profileImageUrl,
    this.dateOfBirth,
    this.gender,
    this.address,
    this.bloodGroup,
    this.allergies = const [],
    this.medicalConditions = const [],
    this.emergencyContact,
    this.insuranceProvider,
    this.insuranceNumber,
    this.preferredHospital,
    this.notificationPreferences = const {'sms': true, 'email': true, 'push': true},
    this.darkModePreference = false,
    this.languagePreference = 'English',
    required this.createdAt,
    this.updatedAt,
    required this.isActive,
    this.permissions,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? json['user_id'] ?? '',
      name: json['name'] ?? json['full_name'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? json['phone_number'] ?? '',
      role: json['role'] ?? 'patient',
      profileImageUrl: json['profileImageUrl'] ?? json['profile_image_url'],
      dateOfBirth: json['dateOfBirth'] != null 
          ? (json['dateOfBirth'] is Timestamp 
              ? (json['dateOfBirth'] as Timestamp).toDate() 
              : (json['dateOfBirth'] is DateTime 
                  ? json['dateOfBirth'] 
                  : DateTime.parse(json['dateOfBirth'].toString())))
          : null,
      gender: json['gender'],
      address: json['address'],
      bloodGroup: json['bloodGroup'] ?? json['blood_group'],
      allergies: List<String>.from(json['allergies'] ?? []),
      medicalConditions: List<String>.from(json['medicalConditions'] ?? json['medical_conditions'] ?? []),
      emergencyContact: json['emergencyContact'] != null ? Map<String, String>.from(json['emergencyContact']) : 
                        json['emergency_contact'] != null ? Map<String, String>.from(json['emergency_contact']) : null,
      insuranceProvider: json['insuranceProvider'] ?? json['insurance_provider'],
      insuranceNumber: json['insuranceNumber'] ?? json['insurance_number'],
      preferredHospital: json['preferredHospital'] ?? json['preferred_hospital'],
      notificationPreferences: json['notificationPreferences'] != null ? 
                              Map<String, bool>.from(json['notificationPreferences']) : 
                              json['notification_preferences'] != null ? 
                              Map<String, bool>.from(json['notification_preferences']) : 
                              {'sms': true, 'email': true, 'push': true},
      darkModePreference: json['darkModePreference'] ?? json['dark_mode_preference'] ?? false,
      languagePreference: json['languagePreference'] ?? json['language_preference'] ?? 'English',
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
      isActive: json['isActive'] ?? true,
      permissions: json['permissions'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': id,
      'full_name': name,
      'email': email,
      'phone_number': phone,
      'role': role,
      'profile_image_url': profileImageUrl,
      'date_of_birth': dateOfBirth,
      'gender': gender,
      'address': address,
      'blood_group': bloodGroup,
      'allergies': allergies,
      'medical_conditions': medicalConditions,
      'emergency_contact': emergencyContact,
      'insurance_provider': insuranceProvider,
      'insurance_number': insuranceNumber,
      'preferred_hospital': preferredHospital,
      'notification_preferences': notificationPreferences,
      'dark_mode_preference': darkModePreference,
      'language_preference': languagePreference,
      'created_at': createdAt,
      'updated_at': updatedAt ?? DateTime.now(),
      'isActive': isActive,
      if (permissions != null) 'permissions': permissions,
    };
  }

  UserModel copyWith({
    String? id,
    String? name,
    String? email,
    String? phone,
    String? role,
    String? profileImage,
    DateTime? createdAt,
    bool? isActive,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      role: role ?? this.role,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      createdAt: createdAt ?? this.createdAt,
      isActive: isActive ?? this.isActive,
    );
  }
}