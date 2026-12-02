import 'package:flutter/material.dart';

import 'package:dayronxd/core/theme/app_colors.dart';
import 'package:dayronxd/features/profile/presentation/widgets/avatar_catalog.dart';

/// Muestra un avatar. Si [avatarId] es null o desconocido, usa el predeterminado.
class AvatarView extends StatelessWidget {
  const AvatarView({
    super.key,
    required this.avatarId,
    this.size = 84,
    this.selected = false,
  });

  final String? avatarId;
  final double size;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final option = AvatarCatalog.byId(avatarId);

    return Semantics(
      image: true,
      label: 'Avatar ${option.label}',
      child: ExcludeSemantics(
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: option.colors,
            ),
            border: Border.all(
              color: selected ? Colors.white : Colors.white.withValues(alpha: 0.25),
              width: selected ? 3 : 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: option.colors.first.withValues(alpha: 0.35),
                blurRadius: size * 0.25,
              ),
            ],
          ),
          child: Icon(option.icon, size: size * 0.5, color: AppColors.background),
        ),
      ),
    );
  }
}

/// Selector de avatar de selección única. Reutilizable en el Perfil,
/// el tutorial (3B) y los ajustes (3C).
class AvatarPicker extends StatelessWidget {
  const AvatarPicker({
    super.key,
    required this.selectedId,
    required this.onChanged,
    this.enabled = true,
  });

  final String selectedId;
  final ValueChanged<String> onChanged;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 16,
      runSpacing: 16,
      children: [
        for (final option in AvatarCatalog.all)
          _AvatarChoice(
            option: option,
            selected: option.id == selectedId,
            onTap: enabled ? () => onChanged(option.id) : null,
          ),
      ],
    );
  }
}

class _AvatarChoice extends StatelessWidget {
  const _AvatarChoice({
    required this.option,
    required this.selected,
    required this.onTap,
  });

  final AvatarOption option;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      inMutuallyExclusiveGroup: true,
      label: 'Avatar ${option.label}',
      onTap: onTap,
      child: ExcludeSemantics(
        child: InkResponse(
          onTap: onTap,
          radius: 48,
          child: SizedBox(
            width: 84,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AvatarView(avatarId: option.id, size: 64, selected: selected),
                const SizedBox(height: 6),
                Text(
                  option.label,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w400,
                    color: selected ? AppColors.primary : AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
