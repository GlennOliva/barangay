import 'package:flutter/material.dart';
import '../../../controllers/auth_controller.dart';
import '../../../core/colors.dart';
import '../../../core/constants.dart';
import '../../../widgets/custom_button.dart';
import '../../../widgets/custom_textfield.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final authController = AuthController();

  bool isLoading = false;

  void login() async {
    setState(() => isLoading = true);

    try {
      final user = await authController.loginUser(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      if (!mounted) return;

      if (user == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('User data not found')),
        );
        return;
      }

      if (user.role == AppConstants.superAdmin) {
        Navigator.pushReplacementNamed(context, '/super-admin-dashboard');
      } else if (user.role == AppConstants.barangayAdmin) {
        Navigator.pushReplacementNamed(context, '/barangay-admin-dashboard');
      } else if (user.role == AppConstants.resident) {
        Navigator.pushReplacementNamed(context, '/resident-dashboard');
      } else if (user.role == AppConstants.purokAdmin) {
        Navigator.pushReplacementNamed(context, '/purok-admin-dashboard');
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Login failed: $e')),
      );
    } finally {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              children: [
                const Icon(Icons.location_city, size: 80, color: AppColors.gold),
                const SizedBox(height: 20),
                const Text(
                  'Barangay Service Management',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppColors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 30),
                CustomTextField(label: 'Email', controller: emailController),
                const SizedBox(height: 16),
                CustomTextField(
                  label: 'Password',
                  controller: passwordController,
                  obscureText: true,
                ),
                const SizedBox(height: 24),
                isLoading
                    ? const CircularProgressIndicator(color: AppColors.gold)
                    : CustomButton(text: 'Login', onPressed: login),
                const SizedBox(height: 16),
                TextButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/register');
                  },
                  child: const Text(
                    'Create Resident Account',
                    style: TextStyle(color: AppColors.gold),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}