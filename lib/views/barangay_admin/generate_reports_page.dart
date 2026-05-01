import 'package:flutter/material.dart';
import '../../core/colors.dart';
import '../../controllers/report_controller.dart';

class GenerateReportsPage extends StatelessWidget {
  GenerateReportsPage({super.key});

  final ReportController controller = ReportController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Generate Report'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Card(
          color: AppColors.darkGray,
          child: ListTile(
            leading: const Icon(
              Icons.picture_as_pdf,
              color: AppColors.gold,
            ),
            title: const Text(
              'System Barangay Report',
              style: TextStyle(color: AppColors.white),
            ),
            subtitle: const Text(
              'Includes barangays, residents, requests, and complaints summary',
              style: TextStyle(color: AppColors.white),
            ),
            trailing: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.gold,
              ),
              onPressed: () async {
                await controller.exportSystemReportPdf();

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('System report exported successfully'),
                  ),
                );
              },
              child: const Text('Export PDF'),
            ),
          ),
        ),
      ),
    );
  }
}