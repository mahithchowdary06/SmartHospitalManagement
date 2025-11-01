import 'package:flutter/material.dart';
import 'package:smart_hospital_management/widgets/custom_button.dart';
import 'package:smart_hospital_management/widgets/custom_text_field.dart';

class AdminNotificationsScreen extends StatefulWidget {
  const AdminNotificationsScreen({Key? key}) : super(key: key);

  @override
  State<AdminNotificationsScreen> createState() => _AdminNotificationsScreenState();
}

class _AdminNotificationsScreenState extends State<AdminNotificationsScreen> {
  // State and helpers are defined first; build is implemented below.
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _messageController = TextEditingController();
  
  String _selectedRecipientType = 'All Users';
  bool _isLoading = false;
  
  final List<String> _recipientTypes = [
    'All Users',
    'Patients Only',
    'Doctors Only',
  ];
  
  final List<Map<String, dynamic>> _sentNotifications = [
    {
      'title': 'Hospital Maintenance',
      'message': 'The hospital will undergo maintenance on Saturday from 10 PM to 6 AM. Emergency services will remain operational.',
      'recipientType': 'All Users',
      'sentAt': DateTime.now().subtract(const Duration(days: 2)),
    },
    {
      'title': 'New Doctor Onboarding',
      'message': 'We are pleased to welcome Dr. Emily Wilson, Neurologist, to our hospital staff.',
      'recipientType': 'Patients Only',
      'sentAt': DateTime.now().subtract(const Duration(days: 5)),
    },
    {
      'title': 'Staff Meeting',
      'message': 'Reminder: Monthly staff meeting tomorrow at 9 AM in Conference Room B.',
      'recipientType': 'Doctors Only',
      'sentAt': DateTime.now().subtract(const Duration(days: 1)),
    },
  ];

  @override
  void dispose() {
    _titleController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  void _sendNotification() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      // Simulate sending notification
      Future.delayed(const Duration(seconds: 1), () {
        // Add to sent notifications list
        _sentNotifications.insert(0, {
          'title': _titleController.text,
          'message': _messageController.text,
          'recipientType': _selectedRecipientType,
          'sentAt': DateTime.now(),
        });

        setState(() {
          _isLoading = false;
          _titleController.clear();
          _messageController.clear();
        });

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Notification sent successfully'),
            backgroundColor: Colors.green,
          ),
          );
        }
      });
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Send Notifications'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Notification form
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'New Notification',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const SizedBox(height: 16),
                      
                      // Recipient type dropdown
                      DropdownButtonFormField<String>(
                        initialValue: _selectedRecipientType,
                        decoration: InputDecoration(
                          labelText: 'Recipients',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          prefixIcon: const Icon(Icons.people),
                        ),
                        items: _recipientTypes.map((type) {
                          return DropdownMenuItem<String>(
                            value: type,
                            child: Text(type),
                          );
                        }).toList(),
                        onChanged: (value) {
                          setState(() {
                            _selectedRecipientType = value!;
                          });
                        },
                      ),
                      const SizedBox(height: 16),
                      
                      // Title field
                      CustomTextField(
                        controller: _titleController,
                        labelText: 'Notification Title',
                        hintText: 'Enter notification title',
                        prefixIcon: Icons.title,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter a title';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      
                      // Message field
                      CustomTextField(
                        controller: _messageController,
                        labelText: 'Notification Message',
                        hintText: 'Enter notification message',
                        prefixIcon: Icons.message,
                        maxLines: 4,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter a message';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      
                      // Send button
                      CustomButton(
                        onPressed: _sendNotification,
                        text: 'Send Notification',
                        isLoading: _isLoading,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Sent notifications
            Text(
              'Sent Notifications',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 12),
            
            // Notification list
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _sentNotifications.length,
              itemBuilder: (context, index) {
                final notification = _sentNotifications[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                notification['title'],
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.blue.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                notification['recipientType'],
                                style: const TextStyle(
                                  color: Colors.blue,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          notification['message'],
                          style: TextStyle(
                            color: Colors.grey[700],
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Sent: ${_formatDate(notification['sentAt'])}',
                          style: TextStyle(
                            color: Colors.grey[500],
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);
    
    if (difference.inDays == 0) {
      return 'Today';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} days ago';
    } else {
      return '${date.day}/${date.month}/${date.year}';
    }
  }
}