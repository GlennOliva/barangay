import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../../controllers/barangay_controller.dart';
import '../../models/barangay_model.dart';
import '../../core/colors.dart';
import '../../widgets/custom_textfield.dart';

class ManageBarangayPage extends StatefulWidget {
  const ManageBarangayPage({super.key});

  @override
  State<ManageBarangayPage> createState() => _ManageBarangayPageState();
}

class _ManageBarangayPageState extends State<ManageBarangayPage> {
  final controller = BarangayController();

  final nameController = TextEditingController();
  final locationController = TextEditingController();
  final captainNameController = TextEditingController();
  final contactNumberController = TextEditingController();
  final emailController = TextEditingController();
  final populationController = TextEditingController();

  String selectedStatus = 'Active';
  DateTime? selectedDateEstablished;

  void showBarangayDialog({BarangayModel? barangay}) {
    if (barangay != null) {
      nameController.text = barangay.barangayName;
      locationController.text = barangay.location;
      captainNameController.text = barangay.captainName;
      contactNumberController.text = barangay.contactNumber;
      emailController.text = barangay.email;
      populationController.text = barangay.population.toString();
      selectedStatus = barangay.status;
      selectedDateEstablished = barangay.dateEstablished?.toDate();
    } else {
      nameController.clear();
      locationController.clear();
      captainNameController.clear();
      contactNumberController.clear();
      emailController.clear();
      populationController.clear();
      selectedStatus = 'Active';
      selectedDateEstablished = null;
    }

    showDialog(
      context: context,
      builder: (_) => StatefulBuilder(
        builder: (context, setDialogState) {
          return AlertDialog(
            backgroundColor: AppColors.darkGray,
            title: Text(
              barangay == null ? 'Add Barangay' : 'Update Barangay',
              style: const TextStyle(color: AppColors.white),
            ),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CustomTextField(label: 'Barangay Name', controller: nameController),
                  const SizedBox(height: 12),
                  CustomTextField(label: 'Location', controller: locationController),
                  const SizedBox(height: 12),
                  CustomTextField(label: 'Barangay Captain Name', controller: captainNameController),
                  const SizedBox(height: 12),
                  CustomTextField(label: 'Contact Number', controller: contactNumberController),
                  const SizedBox(height: 12),
                  CustomTextField(label: 'Email Address', controller: emailController),
                  const SizedBox(height: 12),
                  CustomTextField(label: 'Population', controller: populationController),
                  const SizedBox(height: 12),

                  DropdownButtonFormField<String>(
                    value: selectedStatus,
                    dropdownColor: AppColors.darkGray,
                    style: const TextStyle(color: AppColors.white),
                    decoration: const InputDecoration(
                      labelText: 'Status',
                      labelStyle: TextStyle(color: AppColors.white),
                    ),
                    items: ['Active', 'Inactive'].map((status) {
                      return DropdownMenuItem(
                        value: status,
                        child: Text(status),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setDialogState(() {
                        selectedStatus = value!;
                      });
                    },
                  ),

                  const SizedBox(height: 12),

                  TextButton(
                    onPressed: () async {
                      final pickedDate = await showDatePicker(
                        context: context,
                        initialDate: selectedDateEstablished ?? DateTime.now(),
                        firstDate: DateTime(1900),
                        lastDate: DateTime.now(),
                      );

                      if (pickedDate != null) {
                        setDialogState(() {
                          selectedDateEstablished = pickedDate;
                        });
                      }
                    },
                    child: Text(
                      selectedDateEstablished == null
                          ? 'Select Date Established'
                          : 'Date Established: ${selectedDateEstablished!.toLocal().toString().split(' ')[0]}',
                      style: const TextStyle(color: AppColors.gold),
                    ),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancel', style: TextStyle(color: AppColors.white)),
              ),
              TextButton(
                onPressed: () async {
                  final population = int.tryParse(populationController.text.trim()) ?? 0;

                  final timestamp = selectedDateEstablished == null
                      ? null
                      : Timestamp.fromDate(selectedDateEstablished!);

                  if (barangay == null) {
                    await controller.addBarangay(
                      nameController.text.trim(),
                      locationController.text.trim(),
                      captainNameController.text.trim(),
                      contactNumberController.text.trim(),
                      emailController.text.trim(),
                      population,
                      selectedStatus,
                      timestamp,
                    );
                  } else {
                    await controller.updateBarangay(
                      barangay.id,
                      nameController.text.trim(),
                      locationController.text.trim(),
                      captainNameController.text.trim(),
                      contactNumberController.text.trim(),
                      emailController.text.trim(),
                      population,
                      selectedStatus,
                      timestamp,
                    );
                  }

                  if (mounted) Navigator.pop(context);
                },
                child: const Text('Save', style: TextStyle(color: AppColors.gold)),
              ),
            ],
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Barangay'),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.gold,
        onPressed: () => showBarangayDialog(),
        child: const Icon(Icons.add),
      ),
      body: StreamBuilder<List<BarangayModel>>(
        stream: controller.getBarangays(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(
              child: Text(
                'Error: ${snapshot.error}',
                style: const TextStyle(color: Colors.red),
                textAlign: TextAlign.center,
              ),
            );
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.gold),
            );
          }

          final barangays = snapshot.data ?? [];

          if (barangays.isEmpty) {
            return const Center(
              child: Text(
                'No barangays found',
                style: TextStyle(color: AppColors.white),
              ),
            );
          }

          return ListView.builder(
            itemCount: barangays.length,
            itemBuilder: (context, index) {
              final barangay = barangays[index];

              return Card(
                color: AppColors.darkGray,
                child: ListTile(
                  title: Text(
                    barangay.barangayName,
                    style: const TextStyle(color: AppColors.white),
                  ),
                  subtitle: Text(
                    '${barangay.location}\nCaptain: ${barangay.captainName}\nStatus: ${barangay.status}\nPopulation: ${barangay.population}\nEstablished: ${barangay.dateEstablished != null ? barangay.dateEstablished!.toDate().toLocal().toString().split(' ')[0] : 'N/A'}',
                    style: const TextStyle(color: AppColors.white),
                  ),
                  
                  isThreeLine: true,
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        color: AppColors.gold,
                        icon: const Icon(Icons.edit),
                        onPressed: () => showBarangayDialog(barangay: barangay),
                      ),
                      IconButton(
                        color: Colors.red,
                        icon: const Icon(Icons.delete),
                        onPressed: () => controller.deleteBarangay(barangay.id),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}