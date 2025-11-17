import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RegisterController extends GetxController {
  final fullnameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final isPasswordVisible = false.obs;
  final isConfirmPasswordVisible = false.obs;

  void togglePassword() {
    isPasswordVisible.value = !isPasswordVisible.value;
    update();
  }

  void toggleConfirmPassword() {
    isConfirmPasswordVisible.value = !isConfirmPasswordVisible.value;
    update();
  }

  void register() {
    String phone = phoneController.text.trim();
    String fullname = fullnameController.text.trim();
    String email = emailController.text.trim();
    String password = passwordController.text.trim();
    String confirmPassword = confirmPasswordController.text.trim();

    final phoneValid = GetUtils.isNum(phone);
    final isEmail = GetUtils.isEmail(email);
    final fullNameValid = GetUtils.isLengthBetween(fullname, 3, 50);
    final phoneValidLength = GetUtils.isLengthEqualTo(phone, 9);
    final passwordValid = GetUtils.isLengthBetween(password, 5, 50);
    final confirmPasswordValid = GetUtils.isLengthBetween(
      confirmPassword,
      5,
      50,
    );
    final passwordHasCapitalLetters = GetUtils.hasCapitalletter(password);
    final passwordHasNumbersAndSpecialCharacters = GetUtils.hasMatch(
      password,
      r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{5,}$',
    );

    if (!phoneValid) {
      Get.snackbar(
        "Invalid Phone",
        "Phone must be a number.",
        colorText: Colors.red,
        backgroundColor: Colors.white,
        icon: const Icon(Icons.error, color: Colors.red),
      );
      return;
    }

    if (!fullNameValid) {
      Get.snackbar(
        "Invalid Full Name",
        "Full name must be at least 3 characters long and less than 50 characters.",
        colorText: Colors.red,
        backgroundColor: Colors.white,
        icon: const Icon(Icons.error, color: Colors.red),
      );
      return;
    }

    if (!isEmail) {
      Get.snackbar(
        "Invalid Email",
        "Please enter a valid email address.",
        colorText: Colors.red,
        backgroundColor: Colors.white,
        icon: const Icon(Icons.error, color: Colors.red),
      );
      return;
    }

    if (!phoneValidLength) {
      Get.snackbar(
        "Invalid Phone",
        "Phone number must be 9 digits long.",
        colorText: Colors.red,
        backgroundColor: Colors.white,
        icon: const Icon(Icons.error, color: Colors.red),
      );
      return;
    }

    if (!passwordValid) {
      Get.snackbar(
        "Invalid Password",
        "Password must be at least 5 characters long and less than 50 characters.",
        colorText: Colors.red,
        backgroundColor: Colors.white,
        icon: const Icon(Icons.error, color: Colors.red),
        dismissDirection: DismissDirection.horizontal,
        duration: const Duration(seconds: 2),
      );
      return;
    }

    if (!confirmPasswordValid) {
      Get.snackbar(
        "Invalid Password",
        "Password must be at least 5 characters long and less than 50 characters.",
        colorText: Colors.red,
        backgroundColor: Colors.white,
        icon: const Icon(Icons.error, color: Colors.red),
        dismissDirection: DismissDirection.horizontal,
        duration: const Duration(seconds: 2),
      );
      return;
    }

    if (password != confirmPassword) {
      Get.snackbar(
        "Password Mismatch",
        "Passwords do not match.",
        colorText: Colors.red,
        backgroundColor: Colors.white,
        icon: const Icon(Icons.error, color: Colors.red),
      );
      return;
    }

    if (!passwordHasCapitalLetters) {
      Get.snackbar(
        "Invalid Password",
        "Password must contain at least one capital letter.",
        colorText: Colors.red,
        backgroundColor: Colors.white,
        icon: const Icon(Icons.error, color: Colors.red),
        dismissDirection: DismissDirection.horizontal,
        duration: const Duration(seconds: 2),
      );
      return;
    }

    if (!passwordHasNumbersAndSpecialCharacters) {
      Get.snackbar(
        "Invalid Password",
        "Password must contain at least one number and one special character.",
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
