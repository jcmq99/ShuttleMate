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
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}