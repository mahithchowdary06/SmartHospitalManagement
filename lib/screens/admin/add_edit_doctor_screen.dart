import 'package:flutter/material.dart';
import 'package:smart_hospital_management/models/doctor_model.dart';
import 'package:smart_hospital_management/widgets/custom_button.dart';
import 'package:smart_hospital_management/widgets/custom_text_field.dart';

class AddEditDoctorScreen extends StatefulWidget {
  final DoctorModel? doctor;

  const AddEditDoctorScreen({Key? key, this.doctor}) : super(key: key);

  @override
  State<AddEditDoctorScreen> createState() => _AddEditDoctorScreenState();
}

class _AddEditDoctorScreenState extends State<AddEditDoctorScreen> {
  // Build method is implemented below after state and helpers.
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _specializationController = TextEditingController();
  final _experienceController = TextEditingController();
  final _feeController = TextEditingController();
  final _aboutController = TextEditingController();
  final _imageUrlController = TextEditingController();

  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    if (widget.doctor != null) {
      _nameController.text = widget.doctor!.name;
      _specializationController.text = widget.doctor!.specialization;
      _experienceController.text = widget.doctor!.experience.toString();
      _feeController.text = widget.doctor!.consultationFee.toString();
      _aboutController.text = widget.doctor!.about;
      _imageUrlController.text = widget.doctor!.imageUrl;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _specializationController.dispose();
    _experienceController.dispose();
    _feeController.dispose();
    _aboutController.dispose();
    _imageUrlController.dispose();
    super.dispose();
  }

  void _saveDoctor() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      // Simulate saving to Firestore
      Future.delayed(const Duration(seconds: 1), () {
        setState(() {
          _isLoading = false;
        });

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                widget.doctor == null
                    ? 'Doctor added successfully'
                    : 'Doctor updated successfully',
              ),
              backgroundColor: Colors.green,
            ),
          );
          Navigator.pop(context);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.doctor == null ? 'Add Doctor' : 'Edit Doctor'),

        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Doctor image preview
              Center(
                child: CircleAvatar(
                  radius: 50,
                  backgroundImage: _imageUrlController.text.isNotEmpty
                      ? NetworkImage(_imageUrlController.text)
                      : null,
                  child: _imageUrlController.text.isEmpty
                      ? const Icon(Icons.person, size: 50)
                      : null,
                ),
              ),
              const SizedBox(height: 24),

              // Form fields
              CustomTextField(
                controller: _nameController,
                labelText: 'Doctor Name',
                hintText: 'Enter doctor name',
                prefixIcon: Icons.person,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter doctor name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              CustomTextField(
                controller: _specializationController,
                labelText: 'Specialization',
                hintText: 'Enter medical specialization',
                prefixIcon: Icons.medical_services,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter specialization';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              CustomTextField(
                controller: _experienceController,
                labelText: 'Experience (years)',
                hintText: 'Enter years of experience',
                prefixIcon: Icons.work,
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter experience';
                  }
                  if (int.tryParse(value) == null) {
                    return 'Please enter a valid number';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              CustomTextField(
                controller: _feeController,
                labelText: 'Consultation Fee (\$)',
                hintText: 'Enter consultation fee',
                prefixIcon: Icons.attach_money,
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter consultation fee';
                  }
                  if (double.tryParse(value) == null) {
                    return 'Please enter a valid number';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              CustomTextField(
                controller: _imageUrlController,
                labelText: 'Profile Image URL',
                hintText: 'Enter profile image URL',
                prefixIcon: Icons.image,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter image URL';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              CustomTextField(
                controller: _aboutController,
                labelText: 'About',
                hintText: 'Enter doctor bio information',
                prefixIcon: Icons.info,
                maxLines: 3,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter about information';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),

              // Save button
              CustomButton(
                onPressed: _saveDoctor,
                text: widget.doctor == null ? 'Add Doctor' : 'Update Doctor',
                isLoading: _isLoading,
              ),
            ],
          ),
        ),
      ),
    );
  }
}