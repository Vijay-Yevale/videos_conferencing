import 'package:flutter/material.dart';
import '../resources/auth_method.dart';
import '../widgets/custom_button.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final authMethods = AuthMethods();

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Start or join a meeting',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 25),
              Image.asset(
                'assets/images/sign-page.png',
                width: screenWidth * 0.6,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 30),
              // Wrap button in SizedBox + Center
              Center(
                child: SizedBox(
                  width: screenWidth * 0.8, // 80% of screen width
                  child: CustomButton(
                    text: 'Sign in with Google',
                    onpressed: () async {
                      bool res = await authMethods.signInWithGoogle(context);
                      if (res) {
                        Navigator.pushNamed(context, '/home');
                      }
                    },
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
