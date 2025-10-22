import 'package:flutter/material.dart';

/// AppColors contains all the color constants used in the app.
class AppColors {
  // Primary Colors
  static const Color primary = Color(0xFFEB5425);
  static const Color secondary = Color(0xFFF9A241);
  // static const Color tertiary = Color(0xFFF9A241);
  static const Color primaryLight = Color(0xFF6AB7FF);
  static const Color primaryDark = Color(0xFF005CB2);

  // Secondary / Accent Colors
  static const Color accent = Color(0xFFFFC107);
  static const Color accentLight = Color(0xFFFFF350);
  static const Color accentDark = Color(0xFFC79100);

  // Background Colors
  static const Color scaffoldBackground = Color(0xFFF5F5F5);
  static const Color cardBackground = Colors.white;

  // Text Colors
  static const Color textPrimary = Color(0xFF212121);
  static const Color textSecondary = Color(0xFF757575);
  static const Color textHint = Color(0xFF9E9E9E);

  // Error / Warning
  static const Color error = Color(0xFFD32F2F);
  static const Color warning = Color(0xFFFFA000);

  // Success
  static const Color success = Color(0xFF388E3C);

  // Example gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF1E88E5), Color(0xFF6AB7FF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
