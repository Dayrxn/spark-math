import 'package:material_ui/material_ui.dart';

import 'package:dayronxd/core/theme/app_colors.dart';
import 'package:dayronxd/core/theme/app_spacing.dart';

enum SparkButtonVariant { primary, secondary, ghost }

class SparkButton extends StatelessWidget {
  const SparkButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.loading = false,
    this.icon,
    this.variant = SparkButtonVariant.primary,
    this.expand = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool loading;
  final IconData? icon;
  final SparkButtonVariant variant;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final enabled = onPressed != null && !loading;
    final isPrimary = variant == SparkButtonVariant.primary;
    final radius = BorderRadius.circular(AppRadius.md);

    final Color textColor;
    if (!enabled && !loading) {
      textColor = AppColors.textSecondary;
    } else if (isPrimary) {
      textColor = AppColors.background;
    } else {
      textColor = AppColors.textPrimary;
    }

    final decoration = BoxDecoration(
      borderRadius: radius,
      gradient: isPrimary && enabled ? AppColors.primaryGradient : null,
      color: isPrimary
          ? (enabled ? null : AppColors.surfaceHigh)
          : variant == SparkButtonVariant.secondary
              ? AppColors.surface
              : Colors.transparent,
      border: variant == SparkButtonVariant.secondary
          ? Border.all(color: AppColors.border)
          : null,
      boxShadow: isPrimary && enabled
          ? [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.28),
                blurRadius: 18,
                offset: const Offset(0, 6),
              ),
            ]
          : null,
    );

    final content = Row(
      mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (loading)
          SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(strokeWidth: 2.4, color: textColor),
          )
        else if (icon != null) ...[
          Icon(icon, size: 20, color: textColor),
          const SizedBox(width: 8),
        ],
        if (!loading)
          Flexible(
            child: Text(
              label,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: textColor,
                fontWeight: FontWeight.w700,
                fontSize: 16,
              ),
            ),
          ),
      ],
    );

    return Semantics(
      button: true,
      enabled: enabled,
      label: loading ? '$label, cargando' : label,
      child: ExcludeSemantics(
        child: Material(
          color: Colors.transparent,
          child: Ink(
            decoration: decoration,
            child: InkWell(
              borderRadius: radius,
              onTap: enabled ? onPressed : null,
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 52),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Center(widthFactor: expand ? null : 1, child: content),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}