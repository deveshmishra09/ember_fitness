import 'package:ember_fitness/screens/activity_hub_screen.dart';
import 'package:ember_fitness/screens/login_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        // Firebase is checking the current authentication state.
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        // A Firebase user exists.
        if (snapshot.hasData) {
          return const ActivityHubScreen(
            title: 'Activity Hub',
          );
        }

        // No Firebase user exists.
        return const LoginScreen();
      },
    );
  }
}