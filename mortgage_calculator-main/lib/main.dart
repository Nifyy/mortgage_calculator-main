import 'package:flutter/material.dart';
import 'package:mortgage_calculator/screens/home.dart'; // ✅ update name to match your pubspec.yaml

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mortgage Calculator',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xffddbd8a)),
      ),
      home: const HomeScreen(),
    );
  }
}
