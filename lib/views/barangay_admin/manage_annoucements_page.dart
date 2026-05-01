import 'package:flutter/material.dart';
import '../../controllers/announcement_controller.dart';
import '../../models/announcement_model.dart';
import '../../core/colors.dart';
import '../../widgets/custom_textfield.dart';

class ManageAnnouncementsPage extends StatefulWidget {
  const ManageAnnouncementsPage({super.key});

  @override
  State<ManageAnnouncementsPage> createState() => _ManageAnnouncementsPageState();
}

class _ManageAnnouncementsPageState extends State<ManageAnnouncementsPage> {
  final controller = AnnouncementController();

  final titleController = TextEditingController();
  final contentController = TextEditingController();
  final barangayIdController = TextEditingController();

  void showAnnouncementDialog({AnnouncementModel? announcement}) {
  if (announcement != null) {
    titleController.text = announcement.title;
    contentController.text = announcement.content;
    barangayIdController.text = announcement.barangayId;
  } else {
    titleController.clear();
    contentController.clear();
    barangayIdController.clear();
  }

  showDialog(
    context: context,
    builder: (_) => AlertDialog(
      backgroundColor: AppColors.darkGray,
      title: Text(
        announcement == null ? 'Add Announcement' : 'Update Announcement',
        style: const TextStyle(color: AppColors.white),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomTextField(label: 'Title', controller: titleController),
          const SizedBox(height: 12),
          CustomTextField(label: 'Content', controller: contentController),
          const SizedBox(height: 12),
          CustomTextField(label: 'Barangay ID', controller: barangayIdController),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel', style: TextStyle(color: AppColors.white)),
        ),
        TextButton(
          onPressed: () async {
            if (announcement == null) {
              await controller.addAnnouncement(
                title: titleController.text.trim(),
                content: contentController.text.trim(),
                barangayId: barangayIdController.text.trim(),
              );
            } else {
              await controller.updateAnnouncement(
                id: announcement.id,
                title: titleController.text.trim(),
                content: contentController.text.trim(),
                barangayId: barangayIdController.text.trim(),
              );
            }

            if (mounted) Navigator.pop(context);
          },
          child: const Text('Save', style: TextStyle(color: AppColors.gold)),
        ),
      ],
    ),
  );
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Announcements'),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.gold,
        onPressed: showAnnouncementDialog,
        child: const Icon(Icons.add),
      ),
      body: StreamBuilder<List<AnnouncementModel>>(
        stream: controller.getAnnouncements(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator(color: AppColors.gold));
          }

          final announcements = snapshot.data!;

          return ListView.builder(
            itemCount: announcements.length,
            itemBuilder: (context, index) {
              final announcement = announcements[index];

              return Card(
                color: AppColors.darkGray,
                child: ListTile(
                  title: Text(
                    announcement.title,
                    style: const TextStyle(color: AppColors.white),
                  ),
                  subtitle: Text(
                    announcement.content,
                    style: const TextStyle(color: AppColors.white),
                  ),
                  trailing: Row(
  mainAxisSize: MainAxisSize.min,
  children: [
    IconButton(
      icon: const Icon(Icons.edit, color: Colors.orange),
      onPressed: () => showAnnouncementDialog(
        announcement: announcement,
      ),
    ),
    IconButton(
      icon: const Icon(Icons.delete, color: Colors.red),
      onPressed: () => controller.deleteAnnouncement(announcement.id),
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