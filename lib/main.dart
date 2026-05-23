import 'package:flutter/material.dart';
import 'theme/ios_theme.dart';
import 'screens/onboarding_screen.dart';
import 'screens/keyboard_screen.dart';

void main() {
  runApp(const LMKeyboardApp());
}

class LMKeyboardApp extends StatelessWidget {
  const LMKeyboardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LM Keyboard',
      debugShowCheckedModeBanner: false,
      theme: iOSTheme.darkTheme,
      initialRoute: '/',
      routes: {
        '/': (context) => const OnboardingScreen(),
        '/keyboard': (context) => const KeyboardScreen(),
      },
    );
  }
}
