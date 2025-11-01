import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:smart_hospital_management/screens/appointments/appointment_details_screen.dart';

class AppointmentsScreen extends StatefulWidget {
  const AppointmentsScreen({Key? key}) : super(key: key);

  @override
  State<AppointmentsScreen> createState() => _AppointmentsScreenState();
}

class _AppointmentsScreenState extends State<AppointmentsScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool _isLoading = false;
  
  // Mock data for appointments
  final List<Map<String, dynamic>> _upcomingAppointments = [
    {
      'id': '1',
      'doctorName': 'Dr. Sarah Johnson',
      'specialty': 'Cardiology',
      'date': DateTime.now().add(const Duration(days: 2)),
      'timeSlot': '10:00 AM',
      'status': 'confirmed',
    },
    {
      'id': '2',
      'doctorName': 'Dr. Michael Chen',
      'specialty': 'Neurology',
      'date': DateTime.now().add(const Duration(days: 5)),
      'timeSlot': '02:30 PM',
      'status': 'pending',
    },
  ];
  
  final List<Map<String, dynamic>> _pastAppointments = [
    {
      'id': '3',
      'doctorName': 'Dr. Emily Rodriguez',
      'specialty': 'Pediatrics',
      'date': DateTime.now().subtract(const Duration(days: 7)),
      'timeSlot': '09:30 AM',
      'status': 'completed',
    },
    {
      'id': '4',
      'doctorName': 'Dr. David Kim',
      'specialty': 'Orthopedics',
      'date': DateTime.now().subtract(const Duration(days: 14)),
      'timeSlot': '11:00 AM',
      'status': 'completed',
    },
    {
      'id': '5',
      'doctorName': 'Dr. Sarah Johnson',
      'specialty': 'Cardiology',
      'date': DateTime.now().subtract(const Duration(days: 30)),
      'timeSlot': '03:00 PM',
      'status': 'cancelled',
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'confirmed':
        return Colors.green;
      case 'pending':
        return Colors.orange;
      case 'completed':
        return Colors.blue;
      case 'cancelled':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  void _viewAppointmentDetails(Map<String, dynamic> appointment) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AppointmentDetailsScreen(appointment: appointment),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Appointments'),
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Upcoming'),
            Tab(text: 'Past'),
          ],
          labelColor: Theme.of(context).primaryColor,
          unselectedLabelColor: Colors.grey,
          indicatorColor: Theme.of(context).primaryColor,
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Upcoming Appointments Tab
          _isLoading
              ? const Center(child: CircularProgressIndicator())
              : _upcomingAppointments.isEmpty
                  ? _buildEmptyState('No upcoming appointments')
                  : _buildAppointmentsList(_upcomingAppointments),

          // Past Appointments Tab
          _isLoading
              ? const Center(child: CircularProgressIndicator())
              : _pastAppointments.isEmpty
                  ? _buildEmptyState('No past appointments')
                  : _buildAppointmentsList(_pastAppointments),
        ],
      ),
    );
  }

  Widget _buildEmptyState(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.calendar_today,
            size: 64,
            color: Colors.grey.shade400,
          ),
          const SizedBox(height: 16),
          Text(
            message,
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAppointmentsList(List<Map<String, dynamic>> appointments) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: appointments.length,
      itemBuilder: (context, index) {
        final appointment = appointments[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: InkWell(
            onTap: () => _viewAppointmentDetails(appointment),
            borderRadius: BorderRadius.circular(12),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        appointment['doctorName'],
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: _getStatusColor(appointment['status']).withAlpha(26),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          appointment['status'].toUpperCase(),
                          style: TextStyle(
                            color: _getStatusColor(appointment['status']),
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    appointment['specialty'],
                    style: TextStyle(
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Icon(
                        Icons.calendar_today,
                        size: 16,
                        color: Theme.of(context).primaryColor,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        DateFormat('EEEE, MMM d, yyyy').format(appointment['date']),
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(
                        Icons.access_time,
                        size: 16,
                        color: Theme.of(context).primaryColor,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        appointment['timeSlot'],
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}