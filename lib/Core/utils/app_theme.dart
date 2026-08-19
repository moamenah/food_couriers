import 'package:flutter/material.dart';
import 'package:home/Core/utils/app_styles.dart';
import 'app_colors.dart'; // استبدل المسار ده بمسار ملف الـ AppColors عندك

class AppTheme {
  // إعدادات الـ Light Theme الأساسية للتطبيق
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.background, // لون الخلفية العامة للتطبيق

    // نظام الألوان (Color Scheme) المربوط بألوانك
    colorScheme: ColorScheme.light(
      primary: AppColors.primary,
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
        fontWeight: FontWeight.bold,
        color: AppColors.black,
      ),
      displaySmall:TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: AppColors.redColor,
      )

    ),

    // إعدادات الـ TextFormField الموحدة لكل التطبيق 🚀
    inputDecorationTheme: InputDecorationTheme(
      labelStyle: AppStyles.form1,
      // لون الأيقونات (prefixIcon & suffixIcon) تلقائياً لو استخدمت IconData
      prefixIconColor: AppColors.redColor,
      suffixIconColor: AppColors.primary,

      // الحدود الافتراضية لحقل الإدخال
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(
          color: AppColors.darkGray, // أو أي لون حدود افتراضي تحبه
        ),
      ),

      // الحدود عند التركيز على الحقل (Focus)
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(
          color: AppColors.darkGray,
          width: 2,
        ),
      ),

      // حدود الخطأ لو الـ Validator رجع رسالة خطأ
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(
          color: AppColors.redColor
        ),
      ),

      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(
          color: AppColors.redColor,
          width: 2,
        ),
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