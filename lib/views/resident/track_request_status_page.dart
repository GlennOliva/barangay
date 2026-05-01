import 'package:flutter/material.dart';
import '../../controllers/request_controller.dart';
import '../../models/request_model.dart';
import '../../core/colors.dart';

class TrackRequestStatusPage extends StatelessWidget {
  const TrackRequestStatusPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = RequestController();

    return Scaffold(
      appBar: AppBar(title: const Text('Track Request Status')),
      body: StreamBuilder<List<RequestModel>>(
        stream: controller.getRequests(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.gold),
            );
          }

          final requests = snapshot.data!;

          if (requests.isEmpty) {
            return const Center(
              child: Text(
                'No requests found',
                style: TextStyle(color: AppColors.white),
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: requests.length,
            itemBuilder: (context, index) {
              final request = requests[index];

              Color statusColor;
              IconData icon;

              if (request.status == 'Approved') {
                statusColor = Colors.green;
                icon = Icons.check_circle;
              } else if (request.status == 'Rejected') {
                statusColor = Colors.red;
                icon = Icons.cancel;
              } else {
                statusColor = AppColors.gold;
                icon = Icons.pending;
              }

              return Card(
                color: AppColors.darkGray,
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  leading: Icon(icon, color: statusColor),
                  title: Text(
                    request.documentType,
                    style: const TextStyle(color: AppColors.white),
                  ),
                  subtitle: Text(
                    'Status: ${request.status}\nValidation: ${request.validationStatus}',
                    style: const TextStyle(color: AppColors.white),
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