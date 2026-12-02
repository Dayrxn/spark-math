import 'package:material_ui/material_ui.dart';

import 'package:dayronxd/core/theme/app_colors.dart';

/// Tokens de identidad añadidos al sistema de diseño (plata y líneas finas).
abstract final class Brand {
  static const silver = Color(0xFFC3CDDA);
  static const silverDim = Color(0xFF7C8AA1);
  static const hairline = Color(0xFF16304F);
}

/// Estilos tipográficos editoriales. El serif se usa para títulos y fórmulas;
/// las etiquetas en versalitas dan estructura sin añadir cajas.
abstract final class AppText {
  static const _serif = 'Georgia';
  static const _serifFallback = ['Cambria', 'Times New Roman', 'serif'];

  static TextStyle display(double size, {Color color = AppColors.textPrimary}) {
    return TextStyle(
      fontFamily: _serif,
      fontFamilyFallback: _serifFallback,
      fontSize: size,
      fontWeight: FontWeight.w700,
      height: 1.08,
      letterSpacing: -0.6,
      color: color,
    );
  }

  /// Fórmulas y expresiones matemáticas.
  static TextStyle math(double size, {Color color = AppColors.textPrimary}) {
    return TextStyle(
      fontFamily: _serif,
      fontFamilyFallback: _serifFallback,
      fontSize: size,
      fontStyle: FontStyle.italic,
      height: 1.3,
      color: color,
    );
  }

  /// Etiqueta de sección en versalitas.
  static const label = TextStyle(
    fontSize: 11,
    letterSpacing: 2.4,
    fontWeight: FontWeight.w700,
    color: AppColors.primary,
  );

  static const body = TextStyle(fontSize: 16, height: 1.6, color: AppColors.textPrimary);
  static const muted = TextStyle(fontSize: 14, height: 1.5, color: AppColors.textSecondary);
}
