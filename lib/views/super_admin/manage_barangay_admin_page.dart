import 'package:flutter/material.dart';
import '../../controllers/auth_controller.dart';
import '../../core/colors.dart';
import '../../core/constants.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_textfield.dart';

class ManageBarangayAdminPage extends StatefulWidget {
  const ManageBarangayAdminPage({super.key});

  @override
  State<ManageBarangayAdminPage> createState() => _ManageBarangayAdminPageState();
}

class _ManageBarangayAdminPageState extends State<ManageBarangayAdminPage> {
  final authController = AuthController();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final barangayIdController = TextEditingController();

  void createAdmin() async {
    try {
      await authController.registerUser(
        fullName: nameController.text.trim(),
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
        role: AppConstants.barangayAdmin,
        barangayId: barangayIdController.text.trim(),
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Barangay Admin created')),
      );

      nameController.clear();
      emailController.clear();
      passwordController.clear();
      barangayIdController.clear();
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Barangay Admin'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            CustomTextField(label: 'Full Name', controller: nameController),
            const SizedBox(height: 12),
            CustomTextField(label: 'Email', controller: emailController),
            const SizedBox(height: 12),
            CustomTextField(
              label: 'Password',
              controller: passwordController,
              obscureText: true,
            ),
            const SizedBox(height: 12),
            CustomTextField(label: 'Barangay ID', controller: barangayIdController),
            const SizedBox(height: 24),
            CustomButton(text: 'Create Barangay Admin', onPressed: createAdmin),
          ],
        ),
      ),
    );
  }
}