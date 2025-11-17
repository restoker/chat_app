import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  late RxBool isPasswordVisible;

  LoginController() {
    isPasswordVisible = true.obs;
  }

  void togglePassword() {
    isPasswordVisible.value = !isPasswordVisible.value;
    // update();
  }

  void login() {
    String email = emailController.text.trim();
    String password = passwordController.text.trim();

    final bool emailValid = RegExp(
      r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
    ).hasMatch(email);

    final bool passwordValid = RegExp(
      r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{5,}$',
    ).hasMatch(password);

    if (!emailValid) {
      Get.snackbar(
        "Invalid Email",
        "Please enter a valid email address.",
        colorText: Colors.red,
        backgroundColor: Colors.white,
        icon: const Icon(Icons.error, color: Colors.red),
      );
      return;
    }

    if (password.isEmpty) {
      Get.snackbar(
        "Invalid Password",
        "Please enter a valid password.",
        colorText: Colors.red,
        backgroundColor: Colors.white,
        icon: const Icon(Icons.error, color: Colors.red),
      );
      return;
    }

    if (!passwordValid) {
      Get.snackbar(
        "Invalid Password",
        "Password must be at least 5 characters long and contain at least one uppercase letter, one lowercase letter, one number, and one special character.",
        colorText: Colors.red,
        backgroundColor: Colors.white,
        icon: const Icon(Icons.error, color: Colors.red),
        dismissDirection: DismissDirection.horizontal,
        duration: const Duration(seconds: 2),
      );
      return;
    }
  }
}
