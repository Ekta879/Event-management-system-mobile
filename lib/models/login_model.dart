class LoginModel {
  const LoginModel({required this.email, required this.password});

  final String email;
  final String password;

  bool get hasRequiredFields =>
      email.trim().isNotEmpty && password.isNotEmpty;
}
