import 'package:flutter/material.dart';
import '../../controllers/complaint_controller.dart';
import '../../models/complaint_model.dart';
import '../../core/colors.dart';

class ManageComplaintsPage extends StatelessWidget {
  const ManageComplaintsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = ComplaintController();

    return Scaffold(
      appBar: AppBar(title: const Text('Manage Complaints')),
      body: StreamBuilder<List<ComplaintModel>>(
        stream: controller.getComplaints(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator(color: AppColors.gold));
          }

          final complaints = snapshot.data!;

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
                  trailing: Wrap(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.check_circle, color: Colors.green),
                        onPressed: () => controller.updateComplaintStatus(complaint.id, 'Approved'),
                      ),
                      IconButton(
                        icon: const Icon(Icons.cancel, color: Colors.orange),
                        onPressed: () => controller.updateComplaintStatus(complaint.id, 'Rejected'),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.redAccent),
                        onPressed: () => controller.deleteComplaint(complaint.id),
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