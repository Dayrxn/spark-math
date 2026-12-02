import 'package:flutter/widgets.dart';

abstract final class Breakpoints {
  /// Desde este ancho se usa riel lateral en lugar de barra inferior.
  static const double medium = 700;

  /// Desde este ancho el riel lateral se muestra extendido (con texto).
  static const double expanded = 1100;

  static bool isCompact(BuildContext context) =>
      MediaQuery.sizeOf(context).width < medium;

  static bool isExpanded(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= expanded;
}