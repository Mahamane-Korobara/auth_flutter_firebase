import 'package:flutter/material.dart';

class RegisterController {
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  Map<String, String> register() {
    String firstName = firstNameController.text.trim();
    String lastName = lastNameController.text.trim();
    String email = emailController.text.trim();
    String password = passwordController.text.trim();
    String confirmPassword = confirmPasswordController.text.trim();

    Map<String, String> errors = {};

    if (firstName.isEmpty) {
      errors["firstName"] = "Prénom requis";
    }

    if (lastName.isEmpty) {
      errors["lastName"] = "Nom requis";
    }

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

    if (confirmPassword.isEmpty) {
      errors["confirmPassword"] = "Confirmation requise";
    } else if (password != confirmPassword) {
      errors["confirmPassword"] = "Les mots de passe ne correspondent pas";
    }

    if (errors.isNotEmpty) {
      return errors;
    }

    print("Register OK : $firstName $lastName / $email / $password");

    return {};
  }

  bool validateEmail(String email) {
    return email.contains("@");
  }

  bool validatePassword(String password) {
    return password.length >= 6;
  }

  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
  }
}
