import 'package:flutter/material.dart';
import '../../controllers/request_controller.dart';
import '../../models/request_model.dart';
import '../../core/colors.dart';

class ManageRequestsPage extends StatelessWidget {
  const ManageRequestsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = RequestController();

    return Scaffold(
      appBar: AppBar(title: const Text('Manage Requests')),
      body: StreamBuilder<List<RequestModel>>(
        stream: controller.getRequests(),
       builder: (context, snapshot) {
  if (snapshot.hasError) {
    return Center(
      child: Text(
        'Error: ${snapshot.error}',
        style: const TextStyle(color: Colors.red),
      ),
    );
  }

  if (snapshot.connectionState == ConnectionState.waiting) {
    return const Center(
      child: CircularProgressIndicator(color: AppColors.gold),
    );
  }

  final requests = snapshot.data ?? [];

  if (requests.isEmpty) {
    return const Center(
      child: Text(
        'No requests found',
        style: TextStyle(color: AppColors.white),
      ),
    );
  }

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
         trailing: Row(
  mainAxisSize: MainAxisSize.min,
  children: [
    IconButton(
      icon: const Icon(Icons.check_circle, color: Colors.green),
      onPressed: () => controller.updateRequestStatus(
        request.id,
        'Approved',
      ),
    ),
    IconButton(
      icon: const Icon(Icons.cancel, color: Colors.orange),
      onPressed: () => controller.updateRequestStatus(
        request.id,
        'Rejected',
      ),
    ),
    IconButton(
      icon: const Icon(Icons.delete, color: Colors.red),
      onPressed: () => controller.deleteRequest(request.id),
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