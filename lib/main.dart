
import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const ShuttleTimesApp());
}

class ShuttleTimesApp extends StatelessWidget {
  const ShuttleTimesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ShuttleMate',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: const Color(0xFFF5F6FA),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2563EB),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}
