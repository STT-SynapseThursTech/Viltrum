import 'package:flutter/material.dart';
import 'package:viltrum/features/calculator/calculator.dart';

void main() {
  runApp(const VitrumCoreApp());
}

class VitrumCoreApp extends StatelessWidget {
  const VitrumCoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Vitrum Core',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFD32F2F)),
        fontFamily: 'Roboto',
        useMaterial3: true,
      ),
      home: const CalculatorView(),
    );
  }
}
