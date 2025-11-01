import 'package:flutter/material.dart';
// Removed unused imports
import 'package:smart_hospital_management/screens/appointments/book_appointment_screen.dart';
import 'package:smart_hospital_management/widgets/custom_button.dart';

class DoctorDetailsScreen extends StatelessWidget {
  final Map<String, dynamic> doctor;

  const DoctorDetailsScreen({Key? key, required this.doctor}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Doctor Details'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Doctor Profile Header
            Container(
              padding: const EdgeInsets.all(16),
              color: Theme.of(context).primaryColor.withAlpha(26),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundColor: Theme.of(context).primaryColor.withAlpha(51),
                    child: Icon(
                      Icons.person,
                      size: 40,
                      color: Theme.of(context).primaryColor,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          doctor['name'],
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          doctor['specialty'],
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                color: Colors.grey[600],
                              ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Icon(
                              Icons.star,
                              color: Colors.amber,
                              size: 18,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '${doctor['rating']} (${doctor['reviews']} reviews)',
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            
            // Doctor Info
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildInfoSection(
                    context,
                    'Experience',
                    doctor['experience'],
                    Icons.work,
                  ),
                  const Divider(),
                  _buildInfoSection(
                    context,
                    'Availability',
                    'Mon, Wed, Fri (9:00 AM - 5:00 PM)',
                    Icons.calendar_today,
                  ),
                  const Divider(),
                  _buildInfoSection(
                    context,
                    'Consultation Fee',
                    '\$100',
                    Icons.attach_money,
                  ),
                  const Divider(),
                  
                  // About
                  const SizedBox(height: 16),
                  Text(
                    'About',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Dr. ${doctor['name'].split(' ')[1]} is a highly skilled ${doctor['specialty']} specialist with ${doctor['experience']} of experience. Specializing in advanced diagnostic and treatment procedures, the doctor has helped numerous patients recover from various conditions.',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  
                  // Services
                  const SizedBox(height: 24),
                  Text(
                    'Services',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 8),
                  _buildServicesList(context),
                  
                  // Book Appointment Button
                  const SizedBox(height: 32),
                  CustomButton(
                    text: 'Book Appointment',
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => BookAppointmentScreen(doctor: doctor),
                        ),
                      );
                    },
                    width: double.infinity,
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoSection(
    BuildContext context,
    String title,
    String value,
    IconData icon,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(
            icon,
            color: Theme.of(context).primaryColor,
            size: 20,
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.grey[600],
                    ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildServicesList(BuildContext context) {
    final services = [
      'General Consultation',
      'Specialized Treatment',
      'Follow-up Visits',
      'Medical Certificates',
      'Health Check-ups',
    ];

    return Column(
      children: services.map((service) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Row(
            children: [
              Icon(
                Icons.check_circle,
                color: Theme.of(context).primaryColor,
                size: 18,
              ),
              const SizedBox(width: 12),
              Text(
                service,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}