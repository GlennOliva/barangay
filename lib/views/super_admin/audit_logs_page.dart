import 'package:flutter/material.dart';
import '../../core/colors.dart';
import '../../controllers/audit_log_controller.dart';
import '../../models/audit_log_model.dart';

class AuditLogsPage extends StatelessWidget {
  AuditLogsPage({super.key});

  final AuditLogController controller = AuditLogController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Audit Logs')),
      body: StreamBuilder<List<AuditLogModel>>(
        stream: controller.getLogs(),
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

          final logs = snapshot.data ?? [];

          if (logs.isEmpty) {
            return const Center(
              child: Text(
                'No audit logs found',
                style: TextStyle(color: AppColors.white),
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: logs.length,
            itemBuilder: (context, index) {
              final log = logs[index];

              return Card(
                color: AppColors.darkGray,
                child: ListTile(
                  leading: const Icon(Icons.history, color: AppColors.gold),
                  title: Text(
                    log.action,
                    style: const TextStyle(color: AppColors.white),
                  ),
                  subtitle: Text(
                    'Role: ${log.userRole}\nCollection: ${log.collectionName}\nRecord ID: ${log.recordId}',
                    style: const TextStyle(color: AppColors.white),
                  ),
                  isThreeLine: true,
                ),
              );
            },
          );
        },
      ),
    );
  }
}