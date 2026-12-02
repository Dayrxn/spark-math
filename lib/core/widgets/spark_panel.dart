import 'package:material_ui/material_ui.dart';

import 'package:dayronxd/core/theme/app_colors.dart';
import 'package:dayronxd/core/theme/app_spacing.dart';

/// Superficie base. `accent` añade un borde luminoso suave para destacar.
class SparkPanel extends StatelessWidget {
  const SparkPanel({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(AppSpacing.lg),
    this.accent,
    this.radius = AppRadius.lg,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color? accent;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: AppColors.surface.withValues(alpha: 0.88),
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(
          color: accent?.withValues(alpha: 0.55) ?? AppColors.border,
        ),
        boxShadow: accent == null
            ? null
            : [
                BoxShadow(
                  color: accent!.withValues(alpha: 0.14),
                  blurRadius: 28,
                  spreadRadius: -4,
                ),
              ],
      ),
      child: child,
    );
  }
}