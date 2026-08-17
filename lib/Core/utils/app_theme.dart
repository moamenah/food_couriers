import 'package:flutter/material.dart';
import 'app_colors.dart'; // استبدل المسار ده بمسار ملف الـ AppColors عندك

class AppTheme {
  // إعدادات الـ Light Theme الأساسية للتطبيق
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.background, // لون الخلفية العامة للتطبيق من الكلاس بتاعك

    // نظام الألوان (Color Scheme) المربوط بألوانك
    colorScheme: ColorScheme.light(
      primary: AppColors.primary,
      // surface: AppColors.yellowColor,
      // onPrimary: AppColors.white,
      // onSurface: AppColors.black,
    ),

    // إعدادات الخطوط والنصوص العامة
    textTheme: const TextTheme(
      labelLarge: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: AppColors.white,
      ),
      bodyLarge: TextStyle(
        fontSize: 16,
        color: AppColors.darkGray,
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        color: AppColors.darkGray,
      ),
    ),

    // إعدادات الـ AppBar لو حابب تخليه متناسق مع التطبيق
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.white,
      elevation: 0,
      centerTitle: true,
      iconTheme: IconThemeData(color: AppColors.black),
      titleTextStyle: TextStyle(
        color: AppColors.black,
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    ),
  );
}