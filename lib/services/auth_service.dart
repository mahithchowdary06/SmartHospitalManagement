import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:smart_hospital_management/models/user_model.dart';

class AuthService extends ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  
  User? get currentUser => _auth.currentUser;
  Stream<User?> get authStateChanges => _auth.authStateChanges();
  
  UserModel? _userModel;
  UserModel? get userModel => _userModel;
  
  // Sign in with email and password
  Future<UserCredential> signInWithEmailAndPassword(String email, String password) async {
    try {
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      
      // Fetch user data from Firestore
      await getUserData();
      
      return userCredential;
    } catch (e) {
      rethrow;
    }
  }
  
  // Register with email and password
  Future<UserCredential> registerWithEmailAndPassword(
    String name, 
    String email, 
    String password, 
    String phone, 
    String role,
    {String? gender, 
    DateTime? dateOfBirth,
    String? address,
    String? profileImageUrl}
  ) async {
    try {
      UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      
      // Create user in Firestore
      UserModel newUser = UserModel(
        id: userCredential.user!.uid,
        name: name,
        email: email,
        phone: phone,
        role: role,
        dateOfBirth: dateOfBirth,
        gender: gender,
        address: address,
        profileImageUrl: profileImageUrl,
        createdAt: DateTime.now(),
        isActive: true,
      );
      
      await _firestore.collection('users').doc(newUser.id).set(newUser.toJson());
      _userModel = newUser;
      notifyListeners();
      
      return userCredential;
    } catch (e) {
      rethrow;
    }
  }
  
  // Sign out
  Future<void> signOut() async {
    await _auth.signOut();
    _userModel = null;
    notifyListeners();
  }
  
  // Get current user data from Firestore
  Future<UserModel?> getCurrentUser() async {
    try {
      if (_auth.currentUser == null) return null;
      
      DocumentSnapshot doc = await _firestore
          .collection('users')
          .doc(_auth.currentUser!.uid)
          .get();
      
      if (doc.exists) {
        _userModel = UserModel.fromJson(doc.data() as Map<String, dynamic>);
        notifyListeners();
        return _userModel;
      }
      
      return null;
    } catch (e) {
      print('Error getting current user: $e');
      return null;
    }
  }
  
  // Get user data from Firestore
  Future<void> getUserData() async {
    try {
      if (_auth.currentUser == null) return;
      
      DocumentSnapshot doc = await _firestore
          .collection('users')
          .doc(_auth.currentUser!.uid)
          .get();
      
      if (doc.exists) {
        _userModel = UserModel.fromJson({
          'id': doc.id,
          ...doc.data() as Map<String, dynamic>
        });
        notifyListeners();
      }
    } catch (e) {
      print('Error getting user data: $e');
    }
  }
  
  // Update user profile
  Future<void> updateUserProfile({
    String? name,
    String? phone,
    String? profileImageUrl,
    String? gender,
    DateTime? dateOfBirth,
    String? address,
  }) async {
    if (currentUser != null && _userModel != null) {
      try {
        Map<String, dynamic> updateData = {};
        
        if (name != null) updateData['name'] = name;
        if (phone != null) updateData['phone'] = phone;
        if (profileImageUrl != null) updateData['profileImageUrl'] = profileImageUrl;
        if (gender != null) updateData['gender'] = gender;
        if (dateOfBirth != null) updateData['dateOfBirth'] = dateOfBirth;
        if (address != null) updateData['address'] = address;
        updateData['updatedAt'] = DateTime.now();
        
        await _firestore.collection('users').doc(currentUser!.uid).update(updateData);
        
        // Refresh user data
        await getUserData();
      } catch (e) {
        print('Error updating profile: $e');
        rethrow;
      }
    }
  }
  
  // Reset password
  Future<void> resetPassword(String email) async {
    await _auth.sendPasswordResetEmail(email: email);
  }
}