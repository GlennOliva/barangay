import 'package:barangay_services_app/views/barangay_admin/barangay_admin_dashboard.dart';
import 'package:barangay_services_app/views/resident/resident_dashboard.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

import 'firebase_options.dart';
import 'core/colors.dart';
import 'core/routes.dart';
import 'core/constants.dart';
import 'views/auth/login_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const BarangayApp());
}

class BarangayApp extends StatelessWidget {
  const BarangayApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.black,
        primaryColor: AppColors.gold,
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.darkGray,
          foregroundColor: AppColors.white,
        ),
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.gold,
          brightness: Brightness.dark,
        ),
      ),
      routes: AppRoutes.routes,
      home: const LoginPage(),
    );
  }
}