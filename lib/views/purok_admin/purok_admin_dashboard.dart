import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../widgets/dashboard_card.dart';

class PurokAdminDashboard extends StatelessWidget {
  const PurokAdminDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    final items = [
      ['Validate Requests', Icons.verified, '/validate-requests'],
      ['Validate Complaints', Icons.fact_check, '/validate-complaints'],
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Purok Admin Dashboard'),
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
          // 👇 Welcome Message from Firestore
          StreamBuilder<DocumentSnapshot>(
            stream: FirebaseFirestore.instance
                .collection('users')
                .doc(user!.uid)
                .snapshots(),
            builder: (context, snapshot) {
              final name = snapshot.data?.get('fullName') ?? 'Purok Admin';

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