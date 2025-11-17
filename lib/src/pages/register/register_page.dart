import 'package:flutter/material.dart';
// import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:get/route_manager.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Register',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 25,
          ),
        ),
        backgroundColor: Colors.transparent, // Set background to transparent
        elevation: 0, // Remove shadow
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.lime.shade500,
                Colors.lime.shade50,
              ], // Define your gradient colors
              begin: Alignment.topCenter, // Start point of the gradient
              end: Alignment.bottomCenter, // End point of the gradient
            ),
          ),
        ),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.lime.shade50, Colors.lime.shade500],
            stops: [0.1, 1.0], // Optional: control color distribution
          ),
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Gap(25),
                const _WelcomeText(
                  title: "Create Account",
                  text: "Enter your Name, Email and Password \nfor sign up.",
                ),
                Gap(35),
                // Sign Up Form
                _SignUpForm(),
                Gap(25),
                // Already have account
                Center(
                  child: TextButton(
                    onPressed: () => Get.offAndToNamed('/'),
                    child: Text.rich(
                      const TextSpan(
                        text: "Already have an account? ",
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.w300,
                          fontSize: 18,
                        ),
                        children: [
                          TextSpan(
                            text: "Sign In",
                            style: TextStyle(
                              color: Color.fromARGB(255, 0, 64, 191),
                              fontWeight: FontWeight.w300,
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                // Center(
                //   child: Text(
                //     "By Signing up you agree to our Terms \nConditions & Privacy Policy.",
                //     textAlign: TextAlign.center,
                //     style: Theme.of(context).textTheme.bodyMedium,
                //   ),
                // ),
                // const SizedBox(height: 16),
                // Center(
                //   child: Text(
                //     "Or",
                //     style: TextStyle(
                //       color: Color(0xFF010F07).withValues(alpha: 0.7),
                //     ),
                //   ),
                // ),

                // Facebook
                // SocalButton(
                //   press: () {},
                //   text: "Connect with Facebook",
                //   color: const Color(0xFF395998),
                //   icon: SvgPicture.asset(
                //     'assets/icons/facebook.svg',
                //     colorFilter: const ColorFilter.mode(
                //       Color(0xFF395998),
                //       BlendMode.srcIn,
                //     ),
                //   ),
                // ),

                // Google
                // SocalButton(
                //   press: () {},
                //   text: "Connect with Google",
                //   color: const Color(0xFF4285F4),
                //   icon: SvgPicture.asset('assets/icons/google.svg'),
                // ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _WelcomeText extends StatelessWidget {
  final String title, text;

  const _WelcomeText({required this.title, required this.text});
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 16),
        Text(
          title,
          style: Theme.of(
            context,
          ).textTheme.titleLarge!.copyWith(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 16 / 2),
        Text(text, style: TextStyle(color: Color(0xFF868686))),
        const SizedBox(height: 24),
      ],
    );
  }
}

class SocalButton extends StatelessWidget {
  final Color color;
  final String text;
  final Widget icon;
  final GestureTapCallback press;

  const SocalButton({
    super.key,
    required this.color,
    required this.icon,
    required this.press,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    const padding = EdgeInsets.symmetric(horizontal: 16, vertical: 8);
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: padding,
          backgroundColor: color,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(8)),
          ),
        ),
        onPressed: press,
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              height: 28,
              width: 28,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.all(Radius.circular(4)),
              ),
              child: icon,
            ),
            const Spacer(flex: 2),
            Text(
              text.toUpperCase(),
              style: Theme.of(context).textTheme.bodySmall!.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
            const Spacer(flex: 3),
          ],
        ),
      ),
    );
  }
}

class _SignUpForm extends StatefulWidget {
  @override
  State<_SignUpForm> createState() => _SignUpFormState();
}

class _SignUpFormState extends State<_SignUpForm> {
  final _formKey = GlobalKey<FormState>();

  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          // Full Name Field
          TextFormField(
            onTapOutside: (event) => FocusScope.of(context).unfocus(),
            textInputAction: TextInputAction.next,
            decoration: const InputDecoration(
              hintText: 'Name',
              filled: true,
              fillColor: Color.fromARGB(211, 245, 252, 249),
              contentPadding: EdgeInsets.symmetric(
                horizontal: 16.0 * 1.5,
                vertical: 16.0,
              ),
              border: OutlineInputBorder(
                borderSide: BorderSide(color: Color(0xFFF3F2F2)),
                borderRadius: BorderRadius.all(Radius.circular(50)),
              ),
            ),
            keyboardType: TextInputType.name,
            onSaved: (value) {
              // Save it
            },
          ),
          Gap(16),
          // Email Field
          TextFormField(
            onTapOutside: (event) => FocusScope.of(context).unfocus(),
            textInputAction: TextInputAction.next,
            decoration: const InputDecoration(
              hintText: 'Email',
              filled: true,
              fillColor: Color(0xFFF5FCF9),
              contentPadding: EdgeInsets.symmetric(
                horizontal: 16.0 * 1.5,
                vertical: 16.0,
              ),
              border: OutlineInputBorder(
                borderSide: BorderSide(color: Color(0xFFF3F2F2)),
                borderRadius: BorderRadius.all(Radius.circular(50)),
              ),
            ),
            keyboardType: TextInputType.emailAddress,
            onSaved: (value) {
              // Save it
            },
          ),
          const SizedBox(height: 16),
          TextFormField(
            onTapOutside: (event) => FocusScope.of(context).unfocus(),
            textInputAction: TextInputAction.next,
            decoration: const InputDecoration(
              hintText: 'Phone',
              filled: true,
              fillColor: Color(0xFFF5FCF9),
              contentPadding: EdgeInsets.symmetric(
                horizontal: 16.0 * 1.5,
                vertical: 16.0,
              ),
              border: OutlineInputBorder(
                borderSide: BorderSide(color: Color(0xFFF3F2F2)),
                borderRadius: BorderRadius.all(Radius.circular(50)),
              ),
            ),
            keyboardType: TextInputType.phone,
            onChanged: (value) {},
          ),
          const SizedBox(height: 16),

          // Password Field
          TextFormField(
            onTapOutside: (event) => FocusScope.of(context).unfocus(),
            obscureText: _obscureText,
            textInputAction: TextInputAction.next,
            onChanged: (value) {},
            onSaved: (value) {},
            decoration: InputDecoration(
              hintText: "Password",
              filled: true,
              fillColor: Color(0xFFF5FCF9),
              contentPadding: EdgeInsets.symmetric(
                horizontal: 16.0 * 1.5,
                vertical: 16.0,
              ),
              border: OutlineInputBorder(
                borderSide: BorderSide(color: Color.fromARGB(1, 25, 21, 21)),
                borderRadius: BorderRadius.all(Radius.circular(50)),
              ),
              suffixIcon: GestureDetector(
                onTap: () {
                  setState(() {
                    _obscureText = !_obscureText;
                  });
                },
                child: _obscureText
                    ? const Icon(Icons.visibility_off, color: Color(0xFF868686))
                    : const Icon(Icons.visibility, color: Color(0xFF868686)),
              ),
            ),
          ),
          Gap(16),
          // Confirm Password Field
          TextFormField(
            onTapOutside: (event) => FocusScope.of(context).unfocus(),
            obscureText: _obscureText,
            decoration: InputDecoration(
              hintText: "Confirm Password",
              filled: true,
              fillColor: Color(0xFFF5FCF9),
              contentPadding: EdgeInsets.symmetric(
                horizontal: 16.0 * 1.5,
                vertical: 16.0,
              ),
              border: OutlineInputBorder(
                borderSide: BorderSide(color: Color(0xFFF3F2F2)),
                borderRadius: BorderRadius.all(Radius.circular(50)),
              ),
              suffixIcon: GestureDetector(
                onTap: () {
                  setState(() {
                    _obscureText = !_obscureText;
                  });
                },
                child: _obscureText
                    ? const Icon(Icons.visibility_off, color: Color(0xFF868686))
                    : const Icon(Icons.visibility, color: Color(0xFF868686)),
              ),
            ),
          ),
          Gap(55),
          // Sign Up Button
          ElevatedButton(
            onPressed: () {
              if (_formKey.currentState!.validate()) {
                _formKey.currentState!.save();
                // Navigate to the main screen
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
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
          ),
        ],
      ),
    );
  }
}
