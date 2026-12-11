import 'package:flutter/material.dart';

import '../models/login_model.dart';
import '../widgets/login_widget.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool rememberMe = true;
  bool hidePassword = true;

  void login() {
    final credentials = LoginModel(
      email: emailController.text,
      password: passwordController.text,
    );

    if (!credentials.hasRequiredFields) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter your email and password')),
      );
      return;
    }

    Navigator.pushReplacementNamed(context, '/dashboard');
  }

  void showUnavailableMessage(String feature) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('$feature is not available yet.')));
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LoginWidget(
      emailController: emailController,
      passwordController: passwordController,
      rememberMe: rememberMe,
      hidePassword: hidePassword,
      onRememberMeChanged: (value) {
        setState(() {
          rememberMe = value;
        });
      },
      onTogglePassword: () {
        setState(() {
          hidePassword = !hidePassword;
        });
      },
      onLogin: login,
      onPasswordRecovery: () => showUnavailableMessage('Password recovery'),
      onGoogleSignIn: () => showUnavailableMessage('Google sign-in'),
      onAppleSignIn: () => showUnavailableMessage('Apple sign-in'),
      onRegister: () => Navigator.pushNamed(context, '/signup'),
    );
  }
}
