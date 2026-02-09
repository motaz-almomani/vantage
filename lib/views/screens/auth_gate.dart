import 'package:flutter/material.dart';
import 'home_screen.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    // Temporarily bypassing Firebase Auth for assignment demonstration
    // This ensures the app works even without a configured Firebase project
    return const HomeScreen();
  }
}
