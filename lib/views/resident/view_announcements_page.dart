import 'package:flutter/material.dart';
import '../../controllers/announcement_controller.dart';
import '../../models/announcement_model.dart';
import '../../core/colors.dart';

class ViewAnnouncementsPage extends StatelessWidget {
  const ViewAnnouncementsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = AnnouncementController();

    return Scaffold(
      appBar: AppBar(title: const Text('View Announcements')),
      body: StreamBuilder<List<AnnouncementModel>>(
        stream: controller.getAnnouncements(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator(color: AppColors.gold));
          }

          final announcements = snapshot.data!;

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: announcements.length,
            itemBuilder: (context, index) {
              final announcement = announcements[index];

              return Card(
                color: AppColors.darkGray,
                child: ListTile(
                  leading: const Icon(Icons.campaign, color: AppColors.gold),
                  title: Text(
                    announcement.title,
                    style: const TextStyle(color: AppColors.white),
                  ),
                  subtitle: Text(
                    announcement.content,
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