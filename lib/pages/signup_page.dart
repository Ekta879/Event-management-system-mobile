import 'package:flutter/material.dart';

import '../models/register_model.dart';
import '../widgets/register_widget.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  bool hidePassword = true;
  bool hideConfirmPassword = true;

  void signup() {
    final registration = RegisterModel(
      name: nameController.text,
      email: emailController.text,
      password: passwordController.text,
      confirmPassword: confirmPasswordController.text,
    );

    if (!registration.hasRequiredFields) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in all fields')),
      );
      return;
    }

    if (!registration.passwordsMatch) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Passwords do not match')));
      return;
    }

    Navigator.pushReplacementNamed(context, '/dashboard');
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RegisterWidget(
      nameController: nameController,
      emailController: emailController,
      passwordController: passwordController,
      confirmPasswordController: confirmPasswordController,
      hidePassword: hidePassword,
      hideConfirmPassword: hideConfirmPassword,
      onTogglePassword: () {
        setState(() {
          hidePassword = !hidePassword;
        });
      },
      onToggleConfirmPassword: () {
        setState(() {
          hideConfirmPassword = !hideConfirmPassword;
        });
      },
      onSignup: signup,
      onLogin: () => Navigator.pushReplacementNamed(context, '/login'),
    );
  }
}
