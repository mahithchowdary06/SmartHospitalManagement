import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:smart_hospital_management/models/appointment_model.dart';
import 'package:smart_hospital_management/widgets/custom_button.dart';
import 'package:smart_hospital_management/widgets/custom_text_field.dart';

class BookAppointmentScreen extends StatefulWidget {
  final Map<String, dynamic> doctor;

  const BookAppointmentScreen({Key? key, required this.doctor}) : super(key: key);

  @override
  State<BookAppointmentScreen> createState() => _BookAppointmentScreenState();
}

class _BookAppointmentScreenState extends State<BookAppointmentScreen> {
  final TextEditingController _reasonController = TextEditingController();
  DateTime _selectedDate = DateTime.now().add(const Duration(days: 1));
  String? _selectedTimeSlot;
  bool _isLoading = false;

  // Available time slots
  final List<String> _morningSlots = [
    '09:00 AM', '09:30 AM', '10:00 AM', '10:30 AM', '11:00 AM', '11:30 AM'
  ];
  final List<String> _afternoonSlots = [
    '01:00 PM', '01:30 PM', '02:00 PM', '02:30 PM', '03:00 PM', '03:30 PM', 
    '04:00 PM', '04:30 PM'
  ];

  // Mock booked slots (in a real app, these would come from Firestore)
  final List<String> _bookedSlots = ['09:30 AM', '02:00 PM'];

  @override
  void dispose() {
    _reasonController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 30)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: Theme.of(context).primaryColor,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
        _selectedTimeSlot = null; // Reset time slot when date changes
      });
    }
  }

  bool _isSlotBooked(String slot) {
    // In a real app, check against Firestore data
    return _bookedSlots.contains(slot);
  }

  Future<void> _bookAppointment() async {
    if (_selectedTimeSlot == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a time slot')),
      );
      return;
    }

    if (_reasonController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter reason for appointment')),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      // In a real app, this would save to Firestore
      final currentUser = FirebaseAuth.instance.currentUser;
      if (currentUser == null) {
        throw Exception('User not logged in');
      }

      final appointmentId = FirebaseFirestore.instance.collection('appointments').doc().id;
      
      // Create and save the appointment
      await FirebaseFirestore.instance.collection('appointments').doc(appointmentId).set({
        'id': appointmentId,
        'patientId': currentUser.uid,
        'doctorId': widget.doctor['id'],
        'appointmentDate': _selectedDate,
        'timeSlot': _selectedTimeSlot!,
        'status': 'pending',
        'reason': _reasonController.text.trim(),
        'fee': 100.0, // Mock fee, in real app would come from doctor data
        'createdAt': DateTime.now(),
        'isPaid': false,
        'paymentStatus': 'unpaid',
      });

      // Simulate saving to Firestore
      await Future.delayed(const Duration(seconds: 1));
      
      // Show success and navigate back
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Appointment booked successfully!')),
        );
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error booking appointment: ${e.toString()}')),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Book Appointment'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Doctor info card
            Card(
              margin: const EdgeInsets.only(bottom: 24),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 30,
                      backgroundColor: Theme.of(context).primaryColor.withAlpha(51),
                      child: Icon(
                        Icons.person,
                        size: 30,
                        color: Theme.of(context).primaryColor,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.doctor['name'],
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            widget.doctor['specialty'],
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  color: Colors.grey[600],
                                ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Consultation Fee: \$100',
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  fontWeight: FontWeight.w500,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Date selection
            Text(
              'Select Date',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 12),
            InkWell(
              onTap: () => _selectDate(context),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      DateFormat('EEEE, MMM d, yyyy').format(_selectedDate),
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    Icon(
                      Icons.calendar_today,
                      color: Theme.of(context).primaryColor,
                      size: 20,
                    ),
                  ],
                ),
              ),
            ),

            // Time slots
            const SizedBox(height: 24),
            Text(
              'Select Time Slot',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 12),
            
            // Morning slots
            Text(
              'Morning',
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: Colors.grey[600],
                  ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _morningSlots.map((slot) {
                final isBooked = _isSlotBooked(slot);
                final isSelected = _selectedTimeSlot == slot;
                
                return ChoiceChip(
                  label: Text(slot),
                  selected: isSelected,
                  onSelected: isBooked 
                      ? null 
                      : (selected) {
                          setState(() {
                            _selectedTimeSlot = selected ? slot : null;
                          });
                        },
                  backgroundColor: Colors.grey.shade100,
                  selectedColor: Theme.of(context).primaryColor.withAlpha(51),
                  disabledColor: Colors.grey.shade200,
                  labelStyle: TextStyle(
                    color: isBooked 
                        ? Colors.grey.shade400 
                        : (isSelected ? Theme.of(context).primaryColor : Colors.black87),
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  ),
                );
              }).toList(),
            ),
            
            // Afternoon slots
            const SizedBox(height: 16),
            Text(
              'Afternoon',
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: Colors.grey[600],
                  ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _afternoonSlots.map((slot) {
                final isBooked = _isSlotBooked(slot);
                final isSelected = _selectedTimeSlot == slot;
                
                return ChoiceChip(
                  label: Text(slot),
                  selected: isSelected,
                  onSelected: isBooked 
                      ? null 
                      : (selected) {
                          setState(() {
                            _selectedTimeSlot = selected ? slot : null;
                          });
                        },
                  backgroundColor: Colors.grey.shade100,
                  selectedColor: Theme.of(context).primaryColor.withAlpha(51),
                  disabledColor: Colors.grey.shade200,
                  labelStyle: TextStyle(
                    color: isBooked 
                        ? Colors.grey.shade400 
                        : (isSelected ? Theme.of(context).primaryColor : Colors.black87),
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  ),
                );
              }).toList(),
            ),

            // Reason for appointment
            const SizedBox(height: 24),
            Text(
              'Reason for Appointment',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 12),
            CustomTextField(
              controller: _reasonController,
              labelText: 'Reason',
              hintText: 'Enter reason for appointment',
              maxLines: 3,
            ),

            // Book button
            const SizedBox(height: 32),
            CustomButton(
              text: 'Book Appointment',
              onPressed: _bookAppointment,
              isLoading: _isLoading,
              width: double.infinity,
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}