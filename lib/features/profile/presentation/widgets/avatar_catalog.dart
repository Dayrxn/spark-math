import 'package:flutter/material.dart';

import 'package:dayronxd/core/theme/app_colors.dart';

class AvatarOption {
  const AvatarOption({
    required this.id,
    required this.label,
    required this.icon,
    required this.colors,
  });

  /// Valor guardado en Firestore. Debe coincidir con firestore.rules.
  final String id;
  final String label;
  final IconData icon;
  final List<Color> colors;
}

/// Avatares provisionales hechos con gradiente e icono (sin imágenes externas).
/// Se pueden sustituir por ilustraciones finales cambiando solo `AvatarView`.
abstract final class AvatarCatalog {
  /// Avatar que se muestra cuando la persona aún no ha elegido ninguno.
  /// No se guarda en Firestore hasta que lo elija.
  static const defaultId = 'nova';

  static const all = <AvatarOption>[
    AvatarOption(
      id: 'nova',
      label: 'Nova',
      icon: Icons.auto_awesome,
      colors: [AppColors.primary, AppColors.secondary],
    ),
    AvatarOption(
      id: 'cometa',
      label: 'Cometa',
      icon: Icons.rocket_launch,
      colors: [AppColors.warning, AppColors.accent],
    ),
    AvatarOption(
      id: 'orbita',
      label: 'Órbita',
      icon: Icons.public,
      colors: [AppColors.secondary, AppColors.accent],
    ),
    AvatarOption(
      id: 'prisma',
      label: 'Prisma',
      icon: Icons.diamond_outlined,
      colors: [AppColors.accent, AppColors.primary],
    ),
    AvatarOption(
      id: 'vertice',
      label: 'Vértice',
      icon: Icons.change_history,
      colors: [AppColors.success, AppColors.primary],
    ),
    AvatarOption(
      id: 'sigma',
      label: 'Sigma',
      icon: Icons.functions,
      colors: [AppColors.primary, AppColors.success],
    ),
  ];

  static List<String> get ids => [for (final option in all) option.id];

  /// Devuelve el avatar pedido, o el predeterminado si el id es null o desconocido.
  static AvatarOption byId(String? id) {
    for (final option in all) {
      if (option.id == id) return option;
    }
    return all.first;
  }
}
