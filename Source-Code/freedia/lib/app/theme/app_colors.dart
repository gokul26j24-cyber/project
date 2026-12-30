import 'package:material_ui/material_ui.dart';

abstract final class AppColors {
  // Primary blues
  static const Color primary = Color(0xFF1D4ED8);
  static const Color primaryDark = Color(0xFF1E3A8A);
  static const Color primaryLight = Color(0xFF3B82F6);
  static const Color primarySurface = Color(0xFFEFF6FF);

  // Neutrals (white & light grey)
  static const Color background = Color(0xFFF5F7FA);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceMuted = Color(0xFFF0F2F5);
  static const Color border = Color(0xFFE5E7EB);

  // Typography
  static const Color textPrimary = Color(0xFF111827);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color textMuted = Color(0xFF9CA3AF);

  // Status accents (subtle, harmonious with blue)
  static const Color info = Color(0xFF2563EB);
  static const Color success = Color(0xFF059669);
  static const Color successSurface = Color(0xFFECFDF5);
}
