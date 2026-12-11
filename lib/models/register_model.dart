class RegisterModel {
  const RegisterModel({
    required this.name,
    required this.email,
    required this.password,
    required this.confirmPassword,
  });

  final String name;
  final String email;
  final String password;
  final String confirmPassword;

  bool get hasRequiredFields =>
      name.trim().isNotEmpty &&
      email.trim().isNotEmpty &&
      password.isNotEmpty &&
      confirmPassword.isNotEmpty;

  bool get passwordsMatch => password == confirmPassword;
}
