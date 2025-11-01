import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:smart_hospital_management/models/appointment_model.dart';

class ManageAppointmentsScreen extends StatefulWidget {
  const ManageAppointmentsScreen({Key? key}) : super(key: key);

  @override
  State<ManageAppointmentsScreen> createState() => _ManageAppointmentsScreenState();
}

class _ManageAppointmentsScreenState extends State<ManageAppointmentsScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  
  // Mock appointment data
  final List<AppointmentModel> _appointments = [
    AppointmentModel(
      id: '1',
      patientId: 'p1',
      patientName: 'John Doe',
      doctorId: 'd1',
      doctorName: 'Dr. Sarah Johnson',
      appointmentDate: DateTime.now().add(const Duration(days: 2)),
      timeSlot: '10:00 AM',
      status: 'pending',
      paymentStatus: 'pending',
      reason: 'Regular checkup',
      fee: 120,
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
      isPaid: false,
    ),
    AppointmentModel(
      id: '2',
      patientId: 'p2',
      patientName: 'Emily Wilson',
      doctorId: 'd2',
      doctorName: 'Dr. Michael Brown',
      appointmentDate: DateTime.now().add(const Duration(days: 1)),
      timeSlot: '2:30 PM',
      status: 'confirmed',
      paymentStatus: 'paid',
      reason: 'Headache and fever',
      fee: 180,
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
      isPaid: true,
    ),
    AppointmentModel(
      id: '3',
      patientId: 'p3',
      patientName: 'Robert Johnson',
      doctorId: 'd3',
      doctorName: 'Dr. John Smith',
      appointmentDate: DateTime.now().subtract(const Duration(days: 2)),
      timeSlot: '11:00 AM',
      status: 'completed',
      paymentStatus: 'paid',
      reason: 'Heart palpitations',
      fee: 150,
      createdAt: DateTime.now().subtract(const Duration(days: 5)),
      isPaid: true,
      notes: 'Patient needs follow-up in 2 weeks',
    ),
    AppointmentModel(
      id: '4',
      patientId: 'p1',
      patientName: 'John Doe',
      doctorId: 'd1',
      doctorName: 'Dr. Sarah Johnson',
      appointmentDate: DateTime.now().subtract(const Duration(days: 10)),
      timeSlot: '9:00 AM',
      status: 'cancelled',
      paymentStatus: 'refunded',
      reason: 'Skin rash',
      fee: 120,
      createdAt: DateTime.now().subtract(const Duration(days: 12)),
      isPaid: false,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Appointments'),
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'All'),
            Tab(text: 'Upcoming'),
            Tab(text: 'Past'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // All appointments
          _buildAppointmentList(_appointments),
          
          // Upcoming appointments
          _buildAppointmentList(_appointments.where((appointment) => 
            appointment.appointmentDate.isAfter(DateTime.now()) && 
            appointment.status != 'cancelled'
          ).toList()),
          
          // Past appointments
          _buildAppointmentList(_appointments.where((appointment) => 
            appointment.appointmentDate.isBefore(DateTime.now()) || 
            appointment.status == 'cancelled' || 
            appointment.status == 'completed'
          ).toList()),
        ],
      ),
    );
  }

  Widget _buildAppointmentList(List<AppointmentModel> appointments) {
    return appointments.isEmpty
        ? const Center(
            child: Text('No appointments found'),
          )
        : ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: appointments.length,
            itemBuilder: (context, index) {
              final appointment = appointments[index];
              return _buildAppointmentCard(context, appointment);
            },
          );
  }

  Widget _buildAppointmentCard(BuildContext context, AppointmentModel appointment) {
    // Define status colors
    final Map<String, Color> statusColors = {
      'pending': Colors.orange,
      'confirmed': Colors.blue,
      'completed': Colors.green,
      'cancelled': Colors.red,
    };

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Status and date
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: statusColors[appointment.status]?.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    appointment.status.toUpperCase(),
                    style: TextStyle(
                      color: statusColors[appointment.status],
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
                Text(
                  DateFormat('MMM dd, yyyy').format(appointment.appointmentDate),
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            
            // Patient and doctor info
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Patient',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        appointment.patientName ?? 'Unknown Patient',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Doctor',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        appointment.doctorName ?? 'Unknown Doctor',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            
            // Time and reason
            Row(
              children: [
                Icon(
                  Icons.access_time,
                  size: 16,
                  color: Colors.grey[600],
                ),
                const SizedBox(width: 4),
                Text(
                  appointment.timeSlot,
                  style: TextStyle(
                    color: Colors.grey[600],
                  ),
                ),
                const SizedBox(width: 16),
                Icon(
                  Icons.medical_services,
                  size: 16,
                  color: Colors.grey[600],
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    appointment.reason,
                    style: TextStyle(
                      color: Colors.grey[600],
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            
            // Payment status
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.attach_money,
                      size: 16,
                      color: appointment.isPaid ? Colors.green : Colors.red,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '\$${appointment.fee} - ${appointment.isPaid ? 'Paid' : 'Unpaid'}',
                      style: TextStyle(
                        color: appointment.isPaid ? Colors.green : Colors.red,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                
                // Action buttons
                Row(
                  children: [
                    if (appointment.status == 'pending' || appointment.status == 'confirmed')
                      TextButton(
                        onPressed: () {
                          _updateAppointmentStatus(appointment, 'completed');
                        },
                        child: const Text('Complete'),
                      ),
                    if (appointment.status == 'pending')
                      TextButton(
                        onPressed: () {
                          _updateAppointmentStatus(appointment, 'cancelled');
                        },
                        style: TextButton.styleFrom(
                          foregroundColor: Colors.red,
                        ),
                        child: const Text('Cancel'),
                      ),
                  ],
                ),
              ],
            ),
            
            // Notes (if any)
            if (appointment.notes != null && appointment.notes!.isNotEmpty)
              Container(
                margin: const EdgeInsets.only(top: 8),
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.note,
                      size: 16,
                      color: Colors.grey,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        appointment.notes!,
                        style: const TextStyle(
                          fontSize: 12,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  void _updateAppointmentStatus(AppointmentModel appointment, String newStatus) {
    setState(() {
      final index = _appointments.indexWhere((a) => a.id == appointment.id);
      if (index != -1) {
        _appointments[index] = AppointmentModel(
          id: appointment.id,
          patientId: appointment.patientId,
          patientName: appointment.patientName,
          doctorId: appointment.doctorId,
          doctorName: appointment.doctorName,
          appointmentDate: appointment.appointmentDate,
          timeSlot: appointment.timeSlot,
          status: newStatus,
          reason: appointment.reason,
          fee: appointment.fee,
          createdAt: appointment.createdAt,
          isPaid: appointment.isPaid,
          paymentStatus: appointment.paymentStatus,
          notes: appointment.notes,
        );
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Appointment ${newStatus.toUpperCase()}'),
        backgroundColor: newStatus == 'completed' ? Colors.green : Colors.red,
      ),
    );
  }
}