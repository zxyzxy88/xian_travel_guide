import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const XianTravelGuideApp());
}

class XianTravelGuideApp extends StatelessWidget {
  const XianTravelGuideApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '西安旅游攻略',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF8B2252),
          background: const Color(0xFFFFF8F0),
        ),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}
