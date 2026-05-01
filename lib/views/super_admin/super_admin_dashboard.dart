import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../widgets/dashboard_card.dart';

class SuperAdminDashboard extends StatelessWidget {
  const SuperAdminDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    final items = [
      ['Manage Barangay', Icons.location_city, '/manage-barangay'],
      ['Manage Barangay Admin', Icons.admin_panel_settings, '/manage-barangay-admin'],
      ['View Reports', Icons.bar_chart, '/reports'],
      ['Audit Logs', Icons.history, '/audit-logs'],
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Super Admin Dashboard'),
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
          // 👇 Firestore name
          StreamBuilder<DocumentSnapshot>(
            stream: FirebaseFirestore.instance
                .collection('users')
                .doc(user!.uid)
                .snapshots(),
            builder: (context, snapshot) {
              final name = snapshot.data?.get('fullName') ?? 'Super Admin';

              return Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  'Hi, $name 👋',
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              );
            },
          ),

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