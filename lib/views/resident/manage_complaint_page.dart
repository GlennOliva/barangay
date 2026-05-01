import 'package:flutter/material.dart';
import '../../controllers/complaint_controller.dart';
import '../../models/complaint_model.dart';
import '../../core/colors.dart';
import '../../widgets/custom_textfield.dart';

class ManageComplaintPage extends StatefulWidget {
  const ManageComplaintPage({super.key});

  @override
  State<ManageComplaintPage> createState() => _ManageComplaintPageState();
}

class _ManageComplaintPageState extends State<ManageComplaintPage> {
  final controller = ComplaintController();

  final residentIdController = TextEditingController();
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();

  void showComplaintDialog() {
    residentIdController.clear();
    titleController.clear();
    descriptionController.clear();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppColors.darkGray,
        title: const Text(
          'File Complaint',
          style: TextStyle(color: AppColors.white),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomTextField(label: 'Resident ID', controller: residentIdController),
            const SizedBox(height: 12),
            CustomTextField(label: 'Complaint Title', controller: titleController),
            const SizedBox(height: 12),
            CustomTextField(label: 'Description', controller: descriptionController),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel', style: TextStyle(color: AppColors.white)),
          ),
          TextButton(
            onPressed: () async {
              await controller.addComplaint(
                residentId: residentIdController.text.trim(),
                title: titleController.text.trim(),
                description: descriptionController.text.trim(),
              );

              if (mounted) Navigator.pop(context);
            },
            child: const Text('Submit', style: TextStyle(color: AppColors.gold)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Complaint'),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.gold,
        onPressed: showComplaintDialog,
        child: const Icon(Icons.add),
      ),
      body: StreamBuilder<List<ComplaintModel>>(
        stream: controller.getComplaints(),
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

  final complaints = snapshot.data ?? [];

  if (complaints.isEmpty) {
    return const Center(
      child: Text(
        'No complaints found',
        style: TextStyle(color: AppColors.white),
      ),
    );
  }

  return ListView.builder(
    itemCount: complaints.length,
    itemBuilder: (context, index) {
      final complaint = complaints[index];

      return Card(
        color: AppColors.darkGray,
        child: ListTile(
          title: Text(
            complaint.title,
            style: const TextStyle(color: AppColors.white),
          ),
          subtitle: Text(
            '${complaint.description}\nStatus: ${complaint.status}\nValidation: ${complaint.validationStatus}',
            style: const TextStyle(color: AppColors.white),
          ),
          isThreeLine: true,
          trailing: IconButton(
            icon: const Icon(Icons.delete, color: Colors.red),
            onPressed: () => controller.deleteComplaint(complaint.id),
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