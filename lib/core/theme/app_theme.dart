import 'package:flutter/material.dart';
import 'package:viltrum/core/constants/app_colors.dart';

class AppTheme {
  const AppTheme._();

  static ThemeData get light {
    return ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primaryRed),
      fontFamily: 'Roboto',
      useMaterial3: true,
    );
  }
}
