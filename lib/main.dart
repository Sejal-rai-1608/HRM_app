import 'package:flutter/material.dart';
import 'view/home.dart';

void main() {
  runApp(const HRMApp());
}

class HRMApp extends StatelessWidget {
  const HRMApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SafeArea(child: const HRMHomePage()),
    );
  }
}
