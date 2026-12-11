import 'package:flutter/material.dart';

import 'app_colors_widget.dart';
import 'custom_text_field_widget.dart';
import 'my_button_widget.dart';

class LoginWidget extends StatelessWidget {
  const LoginWidget({
    super.key,
    required this.emailController,
    required this.passwordController,
    required this.rememberMe,
    required this.hidePassword,
    required this.onRememberMeChanged,
    required this.onTogglePassword,
    required this.onLogin,
    required this.onPasswordRecovery,
    required this.onGoogleSignIn,
    required this.onAppleSignIn,
    required this.onRegister,
  });

  final TextEditingController emailController;
  final TextEditingController passwordController;
  final bool rememberMe;
  final bool hidePassword;
  final ValueChanged<bool> onRememberMeChanged;
  final VoidCallback onTogglePassword;
  final VoidCallback onLogin;
  final VoidCallback onPasswordRecovery;
  final VoidCallback onGoogleSignIn;
  final VoidCallback onAppleSignIn;
  final VoidCallback onRegister;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.loginBackground,
      body: Stack(
        children: [
          Positioned(
            top: 0,
            right: 0,
            child: Image.asset(
              'assets/images/Leaves.png',
              width: 130,
              height: 165,
              fit: BoxFit.cover,
              alignment: Alignment.topRight,
              semanticLabel: 'Decorative leaves',
            ),
          ),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 48, 24, 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Image.asset(
                        'assets/icons/event_logo.png',
                        width: 42,
                        height: 42,
                        fit: BoxFit.contain,
                        color: Colors.black,
                        colorBlendMode: BlendMode.srcIn,
                        semanticLabel: 'Gatherly logo',
                      ),
                      const SizedBox(width: 14),
                      const Text(
                        'Gatherly',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 66),
                  const Text(
                    'Welcome Back!',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 36,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Log in to your account to continue\n'
                    'exploring amazing events.',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 18,
                      height: 1.25,
                    ),
                  ),
                  const SizedBox(height: 42),
                  SizedBox(
                    height: 68,
                    child: CustomTextFieldWidget(
                      controller: emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: _fieldDecoration(
                        'Email Address',
                        Image.asset(
                          'assets/icons/mail.png',
                          width: 34,
                          height: 34,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 28),
                  SizedBox(
                    height: 68,
                    child: CustomTextFieldWidget(
                      controller: passwordController,
                      obscureText: hidePassword,
                      decoration:
                          _fieldDecoration(
                            'Password',
                            Image.asset(
                              'assets/icons/padlock.png',
                              width: 34,
                              height: 34,
                            ),
                          ).copyWith(
                            suffixIcon: IconButton(
                              onPressed: onTogglePassword,
                              icon: Icon(
                                hidePassword
                                    ? Icons.visibility_outlined
                                    : Icons.visibility_off_outlined,
                                color: AppColors.primaryGreen,
                                size: 22,
                              ),
                            ),
                          ),
                    ),
                  ),
                  const SizedBox(height: 32),
                  Row(
                    children: [
                      Checkbox(
                        value: rememberMe,
                        activeColor: AppColors.primaryGreen,
                        visualDensity: VisualDensity.compact,
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        onChanged: (value) {
                          if (value != null) {
                            onRememberMeChanged(value);
                          }
                        },
                      ),
                      const Text('Remember me', style: TextStyle(fontSize: 14)),
                      const Spacer(),
                      TextButton(
                        onPressed: onPasswordRecovery,
                        style: TextButton.styleFrom(
                          foregroundColor: AppColors.primaryGreen,
                          padding: EdgeInsets.zero,
                          minimumSize: Size.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: const Text(
                          'Forgot password?',
                          style: TextStyle(fontSize: 14),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  MyButtonWidget(
                    onPressed: onLogin,
                    height: 68,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryGreen,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    child: const Text('Log In', style: TextStyle(fontSize: 20)),
                  ),
                  const SizedBox(height: 28),
                  const Row(
                    children: [
                      Expanded(child: Divider(color: Color(0xFFD9D4CE))),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 24),
                        child: Text('OR', style: TextStyle(fontSize: 18)),
                      ),
                      Expanded(child: Divider(color: Color(0xFFD9D4CE))),
                    ],
                  ),
                  const SizedBox(height: 20),
                  _socialButton(
                    icon: Image.asset(
                      'assets/icons/google (1).png',
                      width: 22,
                      height: 22,
                    ),
                    label: 'Continue with Google',
                    onPressed: onGoogleSignIn,
                  ),
                  const SizedBox(height: 24),
                  _socialButton(
                    icon: Image.asset(
                      'assets/icons/apple_logo.png',
                      width: 20,
                      height: 20,
                    ),
                    label: 'Continue with Apple',
                    onPressed: onAppleSignIn,
                  ),
                  const SizedBox(height: 28),
                  Center(
                    child: Wrap(
                      alignment: WrapAlignment.center,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        const Text(
                          "Don't have an account? ",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        TextButton(
                          onPressed: onRegister,
                          style: TextButton.styleFrom(
                            foregroundColor: AppColors.loginPink,
                            padding: EdgeInsets.zero,
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          child: const Text(
                            'Register',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  InputDecoration _fieldDecoration(String hint, Widget icon) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(fontSize: 18, color: Colors.black),
      prefixIcon: icon,
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(vertical: 20),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: const BorderSide(color: AppColors.primaryGreen, width: 1),
      ),
    );
  }

  Widget _socialButton({
    required Widget icon,
    required String label,
    required VoidCallback onPressed,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 68,
      child: OutlinedButton.icon(
        onPressed: onPressed,
        icon: icon,
        label: Text(
          label,
          style: const TextStyle(color: Colors.black87, fontSize: 18),
        ),
        style: OutlinedButton.styleFrom(
          backgroundColor: Colors.white,
          side: BorderSide.none,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      ),
    );
  }
}
