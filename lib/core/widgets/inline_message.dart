import 'package:material_ui/material_ui.dart';

import 'package:dayronxd/core/theme/app_colors.dart';

enum InlineMessageKind { error, success, info }

class InlineMessage extends StatelessWidget {
  const InlineMessage({
    super.key,
    required this.text,
    this.kind = InlineMessageKind.info,
  });

  final String text;
  final InlineMessageKind kind;

  @override
  Widget build(BuildContext context) {
    final (color, icon) = switch (kind) {
      InlineMessageKind.error => (AppColors.error, Icons.error_outline),
      InlineMessageKind.success => (AppColors.success, Icons.check_circle_outline),
      InlineMessageKind.info => (AppColors.primary, Icons.info_outline),
    };

    return Semantics(
      liveRegion: true,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withValues(alpha: 0.5)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                text,
                style: const TextStyle(color: AppColors.textPrimary, height: 1.35),
              ),
            ),
          ],
        ),
      ),
    );
  }
}