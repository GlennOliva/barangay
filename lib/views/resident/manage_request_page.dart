import 'package:flutter/material.dart';
import '../../controllers/request_controller.dart';
import '../../models/request_model.dart';
import '../../core/colors.dart';
import '../../widgets/custom_textfield.dart';

class ManageRequestPage extends StatefulWidget {
  const ManageRequestPage({super.key});

  @override
  State<ManageRequestPage> createState() => _ManageRequestPageState();
}

class _ManageRequestPageState extends State<ManageRequestPage> {
  final controller = RequestController();

  final residentIdController = TextEditingController();
  final documentTypeController = TextEditingController();
  final purposeController = TextEditingController();

  void showRequestDialog() {
    residentIdController.clear();
    documentTypeController.clear();
    purposeController.clear();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppColors.darkGray,
        title: const Text(
          'Request Document',
          style: TextStyle(color: AppColors.white),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomTextField(label: 'Resident ID', controller: residentIdController),
            const SizedBox(height: 12),
            CustomTextField(label: 'Document Type', controller: documentTypeController),
            const SizedBox(height: 12),
            CustomTextField(label: 'Purpose', controller: purposeController),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel', style: TextStyle(color: AppColors.white)),
          ),
          TextButton(
            onPressed: () async {
              await controller.addRequest(
                residentId: residentIdController.text.trim(),
                documentType: documentTypeController.text.trim(),
                purpose: purposeController.text.trim(),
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
        title: const Text('Manage Request'),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.gold,
        onPressed: showRequestDialog,
        child: const Icon(Icons.add),
      ),
      body: StreamBuilder<List<RequestModel>>(
        stream: controller.getRequests(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator(color: AppColors.gold));
          }

          final requests = snapshot.data!;

          return ListView.builder(
            itemCount: requests.length,
            itemBuilder: (context, index) {
              final request = requests[index];

              return Card(
                color: AppColors.darkGray,
                child: ListTile(
                  title: Text(
                    request.documentType,
                    style: const TextStyle(color: AppColors.white),
                  ),
                  subtitle: Text(
                    'Purpose: ${request.purpose}\nStatus: ${request.status}\nValidation: ${request.validationStatus}',
                    style: const TextStyle(color: AppColors.white),
                  ),
                  isThreeLine: true,
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => controller.deleteRequest(request.id),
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