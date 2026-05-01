import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../widgets/dashboard_card.dart';

class ResidentDashboard extends StatelessWidget {
  const ResidentDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    // You can replace this with Firestore name if you store it there
    final residentName = user?.displayName ?? user?.email ?? 'Resident';

    final items = [
      ['Request Documents', Icons.description, '/resident-request'],
      ['Complaints', Icons.report_problem, '/resident-complaint'],
      ['View Announcements', Icons.campaign, '/view-announcements'],
      ['Track Status', Icons.track_changes, '/track-request-status'],
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Resident Dashboard'),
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
          // 👇 Greeting
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'Hi, $residentName 👋',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          // 👇 Grid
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