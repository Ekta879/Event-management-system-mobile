import 'package:flutter/material.dart';

import 'app_colors_widget.dart';
import 'custom_text_field_widget.dart';
import 'my_button_widget.dart';

class RegisterWidget extends StatelessWidget {
  const RegisterWidget({
    super.key,
    required this.nameController,
    required this.emailController,
    required this.passwordController,
    required this.confirmPasswordController,
    required this.hidePassword,
    required this.hideConfirmPassword,
    required this.onTogglePassword,
    required this.onToggleConfirmPassword,
    required this.onSignup,
    required this.onLogin,
  });

  final TextEditingController nameController;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final TextEditingController confirmPasswordController;
  final bool hidePassword;
  final bool hideConfirmPassword;
  final VoidCallback onTogglePassword;
  final VoidCallback onToggleConfirmPassword;
  final VoidCallback onSignup;
  final VoidCallback onLogin;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.registerBackground,
      body: Stack(
        fit: StackFit.expand,
        children: [
          Positioned(
            top: 0,
            right: 0,
            child: Image.asset(
              'assets/images/Leaves.png',
              width: 140,
              height: 165,
              fit: BoxFit.cover,
              alignment: Alignment.topRight,
              semanticLabel: 'Decorative leaves',
            ),
          ),
          Positioned(
            left: 0,
            bottom: 0,
            child: Transform.rotate(
              angle: 3.1416,
              child: Image.asset(
                'assets/images/Leaves.png',
                width: 140,
                height: 165,
                fit: BoxFit.cover,
                alignment: Alignment.topRight,
                semanticLabel: 'Decorative leaves',
              ),
            ),
          ),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 40, 20, 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        constraints: const BoxConstraints.tightFor(
                          width: 36,
                          height: 42,
                        ),
                        padding: EdgeInsets.zero,
                        icon: const Icon(
                          Icons.arrow_back_ios_new,
                          color: Colors.black87,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Image.asset(
                        'assets/icons/event_logo.png',
                        width: 42,
                        height: 42,
                        fit: BoxFit.contain,
                        color: Colors.black,
                        colorBlendMode: BlendMode.srcIn,
                        semanticLabel: 'Gatherly logo',
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        'Gatherly',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 42),
                  const Text(
                    'Create Your Account',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 32,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Join Gatherly and never miss\nyour favorite events',
                    style: TextStyle(
                      color: Colors.black87,
                      fontSize: 20,
                      height: 1.35,
                    ),
                  ),
                  const SizedBox(height: 48),
                  _buildField(
                    controller: nameController,
                    hint: 'Full Name',
                    icon: const Icon(
                      Icons.person_outline,
                      color: AppColors.registerPink,
                      size: 26,
                    ),
                    textInputAction: TextInputAction.next,
                  ),
                  const SizedBox(height: 20),
                  _buildField(
                    controller: emailController,
                    hint: 'Email Address',
                    icon: Image.asset(
                      'assets/icons/mail.png',
                      width: 32,
                      height: 32,
                    ),
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                  ),
                  const SizedBox(height: 20),
                  _buildField(
                    controller: passwordController,
                    hint: 'Password',
                    icon: Image.asset(
                      'assets/icons/padlock.png',
                      width: 32,
                      height: 32,
                    ),
                    obscureText: hidePassword,
                    textInputAction: TextInputAction.next,
                    suffix: IconButton(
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
                  const SizedBox(height: 20),
                  _buildField(
                    controller: confirmPasswordController,
                    hint: 'Confirm Password',
                    icon: Image.asset(
                      'assets/icons/padlock.png',
                      width: 32,
                      height: 32,
                    ),
                    obscureText: hideConfirmPassword,
                    textInputAction: TextInputAction.done,
                    suffix: IconButton(
                      onPressed: onToggleConfirmPassword,
                      icon: Icon(
                        hideConfirmPassword
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                        color: AppColors.primaryGreen,
                        size: 22,
                      ),
                    ),
                  ),
                  const SizedBox(height: 36),
                  MyButtonWidget(
                    onPressed: onSignup,
                    height: 68,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.registerPink,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    child: const Text(
                      'Sign Up',
                      style: TextStyle(fontSize: 18),
                    ),
                  ),
                  const SizedBox(height: 32),
                  Center(
                    child: Wrap(
                      alignment: WrapAlignment.center,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        const Text(
                          'Already have an account? ',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        TextButton(
                          onPressed: onLogin,
                          style: TextButton.styleFrom(
                            foregroundColor: AppColors.registerPink,
                            padding: EdgeInsets.zero,
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          child: const Text(
                            'Log In',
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

  Widget _buildField({
    required TextEditingController controller,
    required String hint,
    required Widget icon,
    bool obscureText = false,
    Widget? suffix,
    TextInputType keyboardType = TextInputType.text,
    TextInputAction textInputAction = TextInputAction.next,
  }) {
    return SizedBox(
      height: 76,
      child: CustomTextFieldWidget(
        controller: controller,
        obscureText: obscureText,
        keyboardType: keyboardType,
        textInputAction: textInputAction,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: Colors.black87, fontSize: 18),
          prefixIcon: icon,
          suffixIcon: suffix,
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(vertical: 20),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(22),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(22),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(22),
            borderSide: const BorderSide(
              color: AppColors.registerPink,
              width: 1,
            ),
          ),
        ),
      ),
    );
  }
}
