import 'package:flutter/material.dart';
import '../../controllers/resident_controller.dart';
import '../../models/resident_model.dart';
import '../../core/colors.dart';
import '../../widgets/custom_textfield.dart';

class ManageResidentsPage extends StatefulWidget {
  const ManageResidentsPage({super.key});

  @override
  State<ManageResidentsPage> createState() => _ManageResidentsPageState();
}

class _ManageResidentsPageState extends State<ManageResidentsPage> {
  final controller = ResidentController();

  final nameController = TextEditingController();
  final addressController = TextEditingController();
  final contactController = TextEditingController();
  final barangayIdController = TextEditingController();

  void showResidentDialog({ResidentModel? resident}) {
    if (resident != null) {
      nameController.text = resident.fullName;
      addressController.text = resident.address;
      contactController.text = resident.contactNumber;
      barangayIdController.text = resident.barangayId;
    } else {
      nameController.clear();
      addressController.clear();
      contactController.clear();
      barangayIdController.clear();
    }

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppColors.darkGray,
        title: Text(
          resident == null ? 'Add Resident' : 'Update Resident',
          style: const TextStyle(color: AppColors.white),
        ),
        content: SingleChildScrollView(
          child: Column(
            children: [
              CustomTextField(label: 'Full Name', controller: nameController),
              const SizedBox(height: 12),
              CustomTextField(label: 'Address', controller: addressController),
              const SizedBox(height: 12),
              CustomTextField(label: 'Contact Number', controller: contactController),
              const SizedBox(height: 12),
              CustomTextField(label: 'Barangay ID', controller: barangayIdController),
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
              if (resident == null) {
                await controller.addResident(
                  fullName: nameController.text.trim(),
                  address: addressController.text.trim(),
                  contactNumber: contactController.text.trim(),
                  barangayId: barangayIdController.text.trim(),
                );
              } else {
                await controller.updateResident(
                  id: resident.id,
                  fullName: nameController.text.trim(),
                  address: addressController.text.trim(),
                  contactNumber: contactController.text.trim(),
                );
              }

              if (mounted) Navigator.pop(context);
            },
            child: const Text('Save', style: TextStyle(color: AppColors.gold)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Residents'),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.gold,
        onPressed: () => showResidentDialog(),
        child: const Icon(Icons.add),
      ),
      body: StreamBuilder<List<ResidentModel>>(
        stream: controller.getResidents(),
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

  final residents = snapshot.data ?? [];

  if (residents.isEmpty) {
    return const Center(
      child: Text(
        'No residents found',
        style: TextStyle(color: AppColors.white),
      ),
    );
  }

  return ListView.builder(
    itemCount: residents.length,
    itemBuilder: (context, index) {
      final resident = residents[index];

      return Card(
        color: AppColors.darkGray,
        child: ListTile(
          title: Text(
            resident.fullName,
            style: const TextStyle(color: AppColors.white),
          ),
          subtitle: Text(
            'Address: ${resident.address}\nContact: ${resident.contactNumber}\nBarangay ID: ${resident.barangayId}',
            style: const TextStyle(color: AppColors.white),
          ),
          isThreeLine: true,
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                color: AppColors.gold,
                icon: const Icon(Icons.edit),
                onPressed: () => showResidentDialog(resident: resident),
              ),
              IconButton(
                color: Colors.red,
                icon: const Icon(Icons.delete),
                onPressed: () => controller.deleteResident(resident.id),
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