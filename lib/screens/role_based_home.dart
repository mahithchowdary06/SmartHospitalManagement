import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:smart_hospital_management/models/user_model.dart';
import 'package:smart_hospital_management/screens/admin/admin_dashboard.dart';
import 'package:smart_hospital_management/screens/home/home_screen.dart';
import 'package:smart_hospital_management/services/auth_service.dart';

class RoleBasedHome extends StatelessWidget {
  const RoleBasedHome({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final authService = Provider.of<AuthService>(context);
    
    return FutureBuilder<UserModel?>(
      future: authService.getCurrentUser(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }
        
        final user = snapshot.data;
        
        // If no user or error, redirect to login (handled by SplashScreen)
        if (user == null) {
          return const Scaffold(
            body: Center(
              child: Text('User not found. Please login again.'),
            ),
          );
        }
        
        // Direct to appropriate screen based on role
        if (user.role == 'admin') {
          return const AdminDashboard();
        } else {
          // Default to patient/doctor home screen
          return const HomeScreen();
        }
      },
    );
  }
}