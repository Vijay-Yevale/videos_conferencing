import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final GoogleSignIn _googleSignIn = GoogleSignIn();

    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: ElevatedButton(
          onPressed: () async {
            try {
              await _googleSignIn.signOut(); // ✅ correct instance method
              Navigator.pushNamed(context, '/login');
            } catch (error) {
              print('Error signing out: $error');
            }
          },
          child: const Icon(Icons.exit_to_app),
        ),
      ),
    );
  }
}
