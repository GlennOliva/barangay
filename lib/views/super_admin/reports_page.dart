import 'package:flutter/material.dart';
import '../../core/colors.dart';
import '../../controllers/report_controller.dart';

class ReportsPage extends StatelessWidget {
  ReportsPage({super.key});

  final ReportController controller = ReportController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('System Reports')),
      body: StreamBuilder<Map<String, int>>(
        stream: controller.getSystemReportCounts(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(
              child: Text(
                'Error: ${snapshot.error}',
                style: const TextStyle(color: Colors.red),
              ),
            );
          }

          if (!snapshot.hasData) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.gold),
            );
          }

          final reports = snapshot.data!;

          return ListView(
            padding: const EdgeInsets.all(16),
            children: reports.entries.map((entry) {
              return Card(
                color: AppColors.darkGray,
                child: ListTile(
                  leading: const Icon(Icons.bar_chart, color: AppColors.gold),
                  title: Text(
                    entry.key,
                    style: const TextStyle(color: AppColors.white),
                  ),
                  subtitle: Text(
                    entry.value.toString(),
                    style: const TextStyle(
                      color: AppColors.gold,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              );
            }).toList(),
          );
        },
      ),
    );
  }
}