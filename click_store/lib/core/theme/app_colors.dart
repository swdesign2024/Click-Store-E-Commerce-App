import 'package:flutter/material.dart';

/// لوحة الألوان المعتمدة لتطبيق Click Store
class AppColors {
  AppColors._();

  // الألوان الأساسية
  static const Color primary = Color(0xFF0D1B2A);       // Navy Blue
  static const Color secondary = Color(0xFFFF6F00);      // Orange
  static const Color background = Color(0xFFF8F9FA);     // Off-white
  static const Color accent = Color(0xFF00BFA6);         // Turquoise

  // الألوان المشتقة
  static const Color primaryLight = Color(0xFF1B2D44);
  static const Color primaryDark = Color(0xFF060F1A);
  static const Color secondaryLight = Color(0xFFFF9033);
  static const Color secondaryDark = Color(0xFFE56300);

  // الألوان المحايدة
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color grey = Color(0xFF9E9E9E);
  static const Color greyLight = Color(0xFFE0E0E0);
  static const Color greyDark = Color(0xFF424242);
  static const Color greyBackground = Color(0xFFF5F5F5);

  // ألوان السطوح
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFF0F2F5);
  static const Color cardBackground = Color(0xFFFFFFFF);

  // ألوان الحالة
  static const Color success = Color(0xFF4CAF50);
  static const Color error = Color(0xFFF44336);
  static const Color warning = Color(0xFFFF9800);
  static const Color info = Color(0xFF2196F3);

  // ألوان النصوص
  static const Color textPrimary = Color(0xFF0D1B2A);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color textHint = Color(0xFF9CA3AF);
  static const Color textOnPrimary = Color(0xFFFFFFFF);
  static const Color textOnSecondary = Color(0xFFFFFFFF);

  // ظلال
  static const Color shadow = Color(0x1A000000);
  static const Color shadowLight = Color(0x0D000000);

  // تدرجات
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, primaryLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient secondaryGradient = LinearGradient(
    colors: [secondary, secondaryLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient headerGradient = LinearGradient(
    colors: [Color(0xFF0D1B2A), Color(0xFF1B3A5C)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}
