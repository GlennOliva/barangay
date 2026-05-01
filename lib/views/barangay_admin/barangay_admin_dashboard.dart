import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../widgets/dashboard_card.dart';

class BarangayAdminDashboard extends StatelessWidget {
  const BarangayAdminDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    final name = user?.displayName ?? user?.email ?? 'Admin';

    final items = [
      ['Manage Residents', Icons.people, '/manage-residents'],
      ['Manage Requests', Icons.description, '/manage-requests'],
      ['Manage Complaints', Icons.report_problem, '/manage-complaints'],
      ['Announcements', Icons.campaign, '/manage-announcements'],
      ['Generate Reports', Icons.picture_as_pdf, '/generate-reports'],
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Barangay Admin Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await FirebaseAuth.instance.signOut();

              if (context.mounted) {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/login',
                  (route) => false,
                );
              }
            },
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 👇 Welcome Message
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'Hi, $name 👋',
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          // 👇 Dashboard Grid
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: items.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 14,
                crossAxisSpacing: 14,
              ),
              itemBuilder: (context, index) {
                return DashboardCard(
                  title: items[index][0] as String,
                  icon: items[index][1] as IconData,
                  onTap: () => Navigator.pushNamed(
                    context,
                    items[index][2] as String,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}