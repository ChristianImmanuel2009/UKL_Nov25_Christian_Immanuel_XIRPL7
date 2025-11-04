import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const TukangApp());
}

class TukangApp extends StatelessWidget {
  const TukangApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tukang.com',
      theme: ThemeData(
        fontFamily: 'Poppins',
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFFFD400)),
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}
