import 'package:flutter/material.dart';
import '../../../controllers/auth_controller.dart';
import '../../../core/colors.dart';
import '../../../core/constants.dart';
import '../../../widgets/custom_button.dart';
import '../../../widgets/custom_textfield.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final fullNameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final barangayIdController = TextEditingController();

  final authController = AuthController();
  bool isLoading = false;

  void register() async {
    setState(() => isLoading = true);

    try {
      await authController.registerUser(
        fullName: fullNameController.text.trim(),
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
        role: AppConstants.resident,
        barangayId: barangayIdController.text.trim(),
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Account created successfully')),
      );

      Navigator.pushReplacementNamed(context, '/login');
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Registration failed: $e')),
      );
    } finally {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Resident Registration'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            CustomTextField(label: 'Full Name', controller: fullNameController),
            const SizedBox(height: 16),
            CustomTextField(label: 'Email', controller: emailController),
            const SizedBox(height: 16),
            CustomTextField(
              label: 'Password',
              controller: passwordController,
              obscureText: true,
            ),
            const SizedBox(height: 16),
            CustomTextField(
              label: 'Barangay ID',
              controller: barangayIdController,
            ),
            const SizedBox(height: 24),
            isLoading
                ? const Center(
                    child: CircularProgressIndicator(color: AppColors.gold),
                  )
                : CustomButton(text: 'Register', onPressed: register),
          ],
        ),
      ),
    );
  }
}