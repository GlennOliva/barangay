import 'package:flutter/material.dart';
import '../../controllers/request_controller.dart';
import '../../models/request_model.dart';
import '../../core/colors.dart';

class ValidateRequestsPage extends StatelessWidget {
  const ValidateRequestsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = RequestController();

    return Scaffold(
      appBar: AppBar(title: const Text('Validate Requests')),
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
                    'Purpose: ${request.purpose}\nValidation: ${request.validationStatus}',
                    style: const TextStyle(color: AppColors.white),
                  ),
                  isThreeLine: true,
                  trailing: Wrap(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.verified, color: Colors.green),
                        onPressed: () => controller.updateValidationStatus(
                          request.id,
                          'Validated',
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close, color: Colors.red),
                        onPressed: () => controller.updateValidationStatus(
                          request.id,
                          'Rejected',
                        ),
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