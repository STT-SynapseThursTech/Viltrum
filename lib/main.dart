import 'package:flutter/material.dart';
import 'package:viltrum/core/theme/app_theme.dart';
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
      theme: AppTheme.light,
      home: const CalculatorView(),
    );
  }
}
