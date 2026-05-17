import 'package:flutter/material.dart';

class AppColors {
  // Primary palette
  static const Color primary = Color(0xFF4A7C59);
  static const Color primaryLight = Color(0xFF6B9E78);
  static const Color primaryDark = Color(0xFF2E5C3E);

  // Accent
  static const Color accent = Color(0xFFD4A96A);
  static const Color accentLight = Color(0xFFE8C99A);

  // Text
  static const Color text = Color(0xFF1A1A2E);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color textLight = Color(0xFF9CA3AF);

  // Backgrounds
  static const Color background = Color(0xFFFAFAF8);
  static const Color backgroundSecondary = Color(0xFFF3F4F0);
  static const Color backgroundCard = Color(0xFFFFFFFF);
  static const Color inputBackground = Color(0xFFF5F6F2);

  // Borders
  static const Color border = Color(0xFFE5E7EB);
  static const Color borderLight = Color(0xFFF0F1EE);

  // Semantic
  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);

  // Gradient
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF4A7C59), Color(0xFF2E5C3E)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient splashGradient = LinearGradient(
    colors: [Color(0xFF4A7C59), Color(0xFF2E5C3E)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient lightGreen = LinearGradient(
    colors: [Color(0xFFEEF7F0), Color(0xFFFAFAF8)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const Color shadow = Color(0x264A7C59);

  static BoxDecoration cardDecoration = BoxDecoration(
    color: backgroundCard,
    borderRadius: BorderRadius.circular(20),
    boxShadow: const [
      BoxShadow(
        color: shadow,
        blurRadius: 12,
        offset: Offset(0, 4),
      ),
    ],
  );
}
