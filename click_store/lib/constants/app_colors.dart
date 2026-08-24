import 'package:flutter/material.dart';

/// لوحة الألوان المعتمدة لتطبيق Click Store
class AppColors {
  // الألوان الأساسية
  static const Color orange = Color(0xFFFF6F00);      // للأزرار والعناصر المهمة (25%)
  static const Color navyBlue = Color(0xFF0D1B2A);    // للخلفيات الغامقة، الهيدر والفوتر، النصوص (35%)
  static const Color offWhite = Color(0xFFF8F9FA);    // للخلفية العامة للشاشات (30%)
  static const Color turquoise = Color(0xFF00BFA6);   // للأيقونات والعناصر الثانوية (10%)
  
  // ألوان إضافية
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color grey = Color(0xFF9E9E9E);
  static const Color lightGrey = Color(0xFFE0E0E0);
  static const Color darkGrey = Color(0xFF424242);
  
  // ألوان الحالة
  static const Color success = Color(0xFF4CAF50);
  static const Color error = Color(0xFFF44336);
  static const Color warning = Color(0xFFFF9800);
  static const Color info = Color(0xFF2196F3);
}

/// ثيم التطبيق
class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      primarySwatch: Colors.orange,
      primaryColor: AppColors.navyBlue,
      scaffoldBackgroundColor: AppColors.offWhite,
      fontFamily: 'Roboto',
      
      // ثيم شريط التطبيق
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.navyBlue,
        foregroundColor: AppColors.white,
        elevation: 0,
        centerTitle: true,
      ),
      
      // ثيم الأزرار المرفوعة
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.orange,
          foregroundColor: AppColors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        ),
      ),
      
      // ثيم حقول النص
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.lightGrey),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.orange, width: 2),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.lightGrey),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.error),
        ),
        filled: true,
        fillColor: AppColors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
      
      // ثيم النصوص
      textTheme: const TextTheme(
        headlineLarge: TextStyle(
          color: AppColors.navyBlue,
          fontSize: 32,
          fontWeight: FontWeight.bold,
        ),
        headlineMedium: TextStyle(
          color: AppColors.navyBlue,
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
        bodyLarge: TextStyle(
          color: AppColors.navyBlue,
          fontSize: 16,
        ),
        bodyMedium: TextStyle(
          color: AppColors.navyBlue,
          fontSize: 14,
        ),
      ),
    );
  }
}

