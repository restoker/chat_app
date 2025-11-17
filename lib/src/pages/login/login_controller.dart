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

    // final bool emailValid = RegExp(
    //   r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
    // ).hasMatch(email);

    final isEmail = GetUtils.isEmail(email);

    final isPasswordValid = GetUtils.isLengthBetween(password, 5, 50);
    final passwordHasCapitalLetters = GetUtils.hasCapitalletter(password);
    final passwordHasNumbersAndSpecialCharacters = GetUtils.hasMatch(
      password,
      r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{5,}$',
    );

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

    if (!isPasswordValid) {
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
