import 'package:chat_app/src/pages/register/register_controller.dart';
import 'package:flutter/material.dart';
// import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:get/route_manager.dart';

class RegisterPage extends StatelessWidget {
  RegisterPage({super.key});

  final _formKey = GlobalKey<FormState>();

  final controller = RegisterController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   centerTitle: true,
      //   title: Text(
      //     'Register',
      //     style: TextStyle(
      //       color: Colors.black,
      //       fontWeight: FontWeight.bold,
      //       fontSize: 25,
      //     ),
      //   ),
      //   backgroundColor: Colors.transparent, // Set background to transparent
      //   elevation: 0, // Remove shadow
      //   flexibleSpace: Container(
      //     decoration: BoxDecoration(
      //       gradient: LinearGradient(
      //         colors: [
      //           Colors.lime.shade500,
      //           Colors.lime.shade50,
      //         ], // Define your gradient colors
      //         begin: Alignment.topCenter, // Start point of the gradient
      //         end: Alignment.bottomCenter, // End point of the gradient
      //       ),
      //     ),
      //   ),
      // ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.lime.shade500, Colors.lime.shade50],
            stops: [0.1, 1.0], // Optional: control color distribution
          ),
        ),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  children: [
                    SizedBox(height: constraints.maxHeight * 0.08),
                    Image.network(
                      "https://i.postimg.cc/nz0YBQcH/Logo-light.png",
                      height: 100,
                    ),
                    SizedBox(height: constraints.maxHeight * 0.08),
                    Text(
                      "Sign Up",
                      style: Theme.of(context).textTheme.headlineSmall!
                          .copyWith(fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: constraints.maxHeight * 0.05),
                    Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          TextFormField(
                            controller: controller.fullnameController,
                            decoration: const InputDecoration(
                              hintText: 'Full name',
                              filled: true,
                              fillColor: Color(0xFFF5FCF9),
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: 16.0 * 1.5,
                                vertical: 16.0,
                              ),
                              border: OutlineInputBorder(
                                borderSide: BorderSide.none,
                                borderRadius: BorderRadius.all(
                                  Radius.circular(50),
                                ),
                              ),
                            ),
                            textInputAction: TextInputAction.next,
                          ),
                          Gap(16.0),
                          TextFormField(
                            controller: controller.emailController,
                            decoration: const InputDecoration(
                              hintText: 'Email',
                              filled: true,
                              fillColor: Color(0xFFF5FCF9),
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: 16.0 * 1.5,
                                vertical: 16.0,
                              ),
                              border: OutlineInputBorder(
                                borderSide: BorderSide.none,
                                borderRadius: BorderRadius.all(
                                  Radius.circular(50),
                                ),
                              ),
                            ),
                            keyboardType: TextInputType.emailAddress,
                            textInputAction: TextInputAction.next,
                          ),
                          Gap(16.0),
                          TextFormField(
                            controller: controller.phoneController,
                            decoration: const InputDecoration(
                              hintText: 'Phone',
                              filled: true,
                              fillColor: Color(0xFFF5FCF9),
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: 16.0 * 1.5,
                                vertical: 16.0,
                              ),
                              border: OutlineInputBorder(
                                borderSide: BorderSide.none,
                                borderRadius: BorderRadius.all(
                                  Radius.circular(50),
                                ),
                              ),
                            ),
                            keyboardType: TextInputType.phone,
                            textInputAction: TextInputAction.next,
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 16.0),
                            child: Obx(
                              () => TextFormField(
                                controller: controller.passwordController,
                                decoration: InputDecoration(
                                  suffixIcon: controller.isPasswordVisible.value
                                      ? GestureDetector(
                                          onTap: controller.togglePassword,
                                          child: Icon(Icons.visibility),
                                        )
                                      : GestureDetector(
                                          onTap: controller.togglePassword,
                                          child: Icon(Icons.visibility_off),
                                        ),
                                  hintText: 'Password',
                                  filled: true,
                                  fillColor: Color(0xFFF5FCF9),
                                  contentPadding: EdgeInsets.symmetric(
                                    horizontal: 16.0 * 1.5,
                                    vertical: 16.0,
                                  ),
                                  border: OutlineInputBorder(
                                    borderSide: BorderSide.none,
                                    borderRadius: BorderRadius.all(
                                      Radius.circular(50),
                                    ),
                                  ),
                                ),
                                obscureText:
                                    !controller.isPasswordVisible.value,
                                textInputAction: TextInputAction.next,
                              ),
                            ),
                          ),
                          Obx(
                            () => TextFormField(
                              controller: controller.confirmPasswordController,
                              decoration: InputDecoration(
                                suffixIcon:
                                    controller.isConfirmPasswordVisible.value
                                    ? GestureDetector(
                                        onTap: controller.toggleConfirmPassword,
                                        child: Icon(Icons.visibility),
                                      )
                                    : GestureDetector(
                                        onTap: controller.toggleConfirmPassword,
                                        child: Icon(Icons.visibility_off),
                                      ),
                                hintText: 'Confirm Password',
                                filled: true,
                                fillColor: Color(0xFFF5FCF9),
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: 16.0 * 1.5,
                                  vertical: 16.0,
                                ),
                                border: OutlineInputBorder(
                                  borderSide: BorderSide.none,
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(50),
                                  ),
                                ),
                              ),
                              obscureText:
                                  !controller.isConfirmPasswordVisible.value,
                              textInputAction: TextInputAction.done,
                            ),
                          ),
                          Gap(25),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 16.0),
                            child: ElevatedButton(
                              onPressed: () {
                                if (_formKey.currentState!.validate()) {
                                  _formKey.currentState!.save();
                                  controller.register();
                                } else {
                                  Get.snackbar(
                                    "Invalid Input",
                                    "Please complete all fields.",
                                    colorText: Colors.red,
                                    backgroundColor: Colors.white,
                                    icon: const Icon(
                                      Icons.error,
                                      color: Colors.red,
                                    ),
                                  );
                                }
                              },
                              style: ElevatedButton.styleFrom(
                                elevation: 0,
                                backgroundColor: Colors.black,
                                foregroundColor: Colors.white,
                                minimumSize: const Size(double.infinity, 48),
                                shape: const StadiumBorder(),
                              ),
                              child: const Text(
                                "Sign Up",
                                style: TextStyle(fontSize: 20),
                              ),
                            ),
                          ),
                          TextButton(
                            onPressed: () => Get.back(),
                            child: Text.rich(
                              const TextSpan(
                                text: "Already have an account? ",
                                style: TextStyle(fontSize: 18),
                                children: [
                                  TextSpan(
                                    text: "Sign in",
                                    style: TextStyle(
                                      color: Color(0xFF00BF6D),
                                      fontSize: 18,
                                    ),
                                  ),
                                ],
                              ),
                              style: Theme.of(context).textTheme.bodyMedium!
                                  .copyWith(
                                    color: Theme.of(context)
                                        .textTheme
                                        .bodyLarge!
                                        .color!
                                        .withValues(alpha: 0.64),
                                  ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

List<DropdownMenuItem<String>>? countries =
    [
      "Bangladesh",
      "Switzerland",
      'Canada',
      'Japan',
      'Germany',
      'Australia',
      'Sweden',
    ].map<DropdownMenuItem<String>>((String value) {
      return DropdownMenuItem<String>(value: value, child: Text(value));
    }).toList();
