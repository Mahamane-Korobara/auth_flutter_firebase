import 'package:flutter/material.dart';

class LoginController {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  Map<String, String> login() {
    String email = emailController.text.trim();
    String password = passwordController.text.trim();

    Map<String, String> errors = {};

    if (email.isEmpty) {
      errors["email"] = "Email requis";
    } else if (!validateEmail(email)) {
      errors["email"] = "Format email invalide";
    }

    if (password.isEmpty) {
      errors["password"] = "Mot de passe requis";
    } else if (!validatePassword(password)) {
      errors["password"] = "Min 6 caractères";
    }

    if (errors.isNotEmpty) {
      return errors;
    }

    print("Login OK : $email / $password");

    return {};
  }

  bool validateEmail(String email) {
    return email.contains("@");
  }

  bool validatePassword(String password) {
    return password.length >= 6;
  }

  void dispose() {
    emailController.dispose();
    passwordController.dispose();
  }
}
