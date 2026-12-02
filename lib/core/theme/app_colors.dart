import 'package:material_ui/material_ui.dart';

/// Tokens de color de SPARK MATH. No uses colores sueltos en las pantallas.
abstract final class AppColors {
  static const background = Color(0xFF050B1A);
  static const surface = Color(0xFF0B1B34);
  static const surfaceAlt = Color(0xFF0E2A3F);
  static const surfaceHigh = Color(0xFF132B4D);
  static const border = Color(0xFF1C3A5E);

  static const primary = Color(0xFF38D6FF);
  static const secondary = Color(0xFF2F7BFF);
  static const accent = Color(0xFF8B7BFF);

  static const textPrimary = Color(0xFFFFFFFF);
  static const textSecondary = Color(0xFF9FB4CC);

  static const success = Color(0xFF2EE6B6);
  static const warning = Color(0xFFFFC857);
  static const error = Color(0xFFFF6B6B);

  static const primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, secondary],
  );
}