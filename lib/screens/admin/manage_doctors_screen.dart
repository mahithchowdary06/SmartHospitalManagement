import 'package:flutter/material.dart';
import 'package:smart_hospital_management/models/doctor_model.dart';
import 'package:smart_hospital_management/screens/admin/add_edit_doctor_screen.dart';

class ManageDoctorsScreen extends StatefulWidget {
  const ManageDoctorsScreen({Key? key}) : super(key: key);

  @override
  State<ManageDoctorsScreen> createState() => _ManageDoctorsScreenState();
}

class _ManageDoctorsScreenState extends State<ManageDoctorsScreen> {
  // Mock list of doctors
  final List<DoctorModel> _doctors = [
    DoctorModel(
      id: '1',
      userId: 'user1',
      name: 'Dr. John Smith',
      specialization: 'Cardiology',
      qualification: 'MD, Cardiology',
      experienceYears: 10,
      email: 'john.smith@hospital.com',
      phoneNumber: '+1234567890',
      availableDays: ['Monday', 'Wednesday', 'Friday'],
      availableSlots: [{'start': '09:00', 'end': '12:00'}, {'start': '14:00', 'end': '17:00'}],
      profileImageUrl: 'https://randomuser.me/api/portraits/men/36.jpg',
      hospitalName: 'City General Hospital',
      rating: 4.8,
      bio: 'Experienced cardiologist with expertise in heart surgeries.',
      consultationFee: 150,
      languagesSpoken: ['English', 'Spanish'],
      awards: ['Best Cardiologist 2022'],
      servicesOffered: ['Heart Surgery', 'Cardiac Consultation'],
      consultationType: 'Both',
      videoConsultationLink: 'https://meet.hospital.com/dr-smith',
      availabilityStatus: 'Available',
      averageConsultationTime: '30 minutes',
      ratingsHistory: {'1': 0, '2': 2, '3': 5, '4': 15, '5': 30},
      createdAt: DateTime.now(),
      totalRatings: 52,
      isAvailable: true,
    ),
    DoctorModel(
      id: '2',
      userId: 'user2',
      name: 'Dr. Sarah Johnson',
      specialization: 'Dermatology',
      qualification: 'MD, Dermatology',
      experienceYears: 8,
      email: 'sarah.johnson@hospital.com',
      phoneNumber: '+1234567891',
      availableDays: ['Tuesday', 'Thursday', 'Saturday'],
      availableSlots: [{'start': '10:00', 'end': '13:00'}, {'start': '15:00', 'end': '18:00'}],
      profileImageUrl: 'https://randomuser.me/api/portraits/women/65.jpg',
      hospitalName: 'City General Hospital',
      rating: 4.6,
      bio: 'Specializes in skin disorders and cosmetic dermatology.',
      consultationFee: 120,
      languagesSpoken: ['English', 'French'],
      awards: ['Dermatology Excellence Award 2021'],
      servicesOffered: ['Skin Treatment', 'Cosmetic Procedures'],
      consultationType: 'Both',
      videoConsultationLink: 'https://meet.hospital.com/dr-johnson',
      availabilityStatus: 'Available',
      averageConsultationTime: '25 minutes',
      ratingsHistory: {'1': 1, '2': 3, '3': 8, '4': 20, '5': 25},
      createdAt: DateTime.now(),
      totalRatings: 57,
      isAvailable: true,
    ),
    DoctorModel(
      id: '3',
      userId: 'user3',
      name: 'Dr. Michael Brown',
      specialization: 'Neurology',
      qualification: 'MD, Neurology',
      experienceYears: 15,
      email: 'michael.brown@hospital.com',
      phoneNumber: '+1234567892',
      availableDays: ['Monday', 'Tuesday', 'Friday'],
      availableSlots: [{'start': '09:30', 'end': '13:30'}, {'start': '15:30', 'end': '18:30'}],
      profileImageUrl: 'https://randomuser.me/api/portraits/men/32.jpg',
      hospitalName: 'City General Hospital',
      rating: 4.9,
      bio: 'Expert in treating neurological disorders and brain conditions.',
      consultationFee: 180,
      languagesSpoken: ['English', 'German'],
      awards: ['Neurology Research Award 2020', 'Best Doctor 2022'],
      servicesOffered: ['Neurological Consultation', 'Brain Disorder Treatment'],
      consultationType: 'In-person',
      videoConsultationLink: null,
      availabilityStatus: 'Available',
      averageConsultationTime: '45 minutes',
      ratingsHistory: {'1': 0, '2': 1, '3': 3, '4': 10, '5': 40},
      createdAt: DateTime.now(),
      totalRatings: 54,
      isAvailable: true,
    ),
  ];

  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    // Filter doctors based on search query
    final filteredDoctors = _doctors.where((doctor) {
      return doctor.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          doctor.specialization.toLowerCase().contains(_searchQuery.toLowerCase());
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Doctors'),
        elevation: 0,
      ),
      body: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
              decoration: InputDecoration(
                hintText: 'Search doctors...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.grey[100],
              ),
            ),
          ),
          
          // Doctors list
          Expanded(
            child: filteredDoctors.isEmpty
                ? const Center(
                    child: Text('No doctors found'),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: filteredDoctors.length,
                    itemBuilder: (context, index) {
                      final doctor = filteredDoctors[index];
                      return _buildDoctorCard(context, doctor);
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const AddEditDoctorScreen(),
            ),
          ).then((_) {
            // Refresh the list when returning from add/edit screen
            setState(() {});
          });
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildDoctorCard(BuildContext context, DoctorModel doctor) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            // Doctor image
            CircleAvatar(
              radius: 30,
              backgroundImage: NetworkImage(doctor.imageUrl),
            ),
            const SizedBox(width: 16),
            // Doctor info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    doctor.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    doctor.specialization,
                    style: TextStyle(
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${doctor.experience} years exp • \$${doctor.consultationFee}',
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            // Action buttons
            Column(
              children: [
                IconButton(
                  icon: const Icon(Icons.edit),
                  color: Colors.blue,
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => AddEditDoctorScreen(doctor: doctor),
                      ),
                    ).then((_) {
                      // Refresh the list when returning from edit screen
                      setState(() {});
                    });
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.delete),
                  color: Colors.red,
                  onPressed: () {
                    _showDeleteConfirmationDialog(doctor);
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showDeleteConfirmationDialog(DoctorModel doctor) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Doctor'),
        content: Text('Are you sure you want to delete ${doctor.name}?'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              // Delete doctor from the list
              setState(() {
                _doctors.removeWhere((d) => d.id == doctor.id);
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('${doctor.name} has been deleted'),
                  backgroundColor: Colors.red,
                ),
              );
            },
            child: const Text(
              'Delete',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }
}