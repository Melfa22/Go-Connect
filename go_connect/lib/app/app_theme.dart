import 'package:flutter/material.dart';
import 'package:go_connect/core/constants/app_colors.dart';

class AppTheme {
  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.backgroundDark,
    primaryColor: AppColors.limePrimary,
    colorScheme: ColorScheme.dark(
      primary: AppColors.limePrimary,
      secondary: AppColors.limeAccent,
    ),
  );
}
