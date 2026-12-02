import 'package:material_ui/material_ui.dart';

import 'package:dayronxd/core/layout/responsive_page.dart';
import 'package:dayronxd/core/theme/app_colors.dart';
import 'package:dayronxd/core/widgets/spark_panel.dart';
import 'package:dayronxd/features/nova/domain/nova_mood.dart';
import 'package:dayronxd/features/nova/presentation/nova_widget.dart';

/// Pantalla para módulos aún no construidos. Dice con claridad que están pendientes.
class ComingSoonScreen extends StatelessWidget {
  const ComingSoonScreen({
    super.key,
    required this.title,
    required this.description,
    required this.icon,
    required this.planned,
    this.mood = NovaMood.curiosity,
  });

  final String title;
  final String description;
  final IconData icon;
  final String planned;
  final NovaMood mood;

  @override
  Widget build(BuildContext context) {
    return ResponsivePage(
      maxWidth: 640,
      child: SparkPanel(
        accent: AppColors.accent,
        child: Column(
          children: [
            NovaWidget(mood: mood, size: 140),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, color: AppColors.primary),
                const SizedBox(width: 8),
                Text(title, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              description,
              textAlign: TextAlign.center,
              style: const TextStyle(color: AppColors.textSecondary, height: 1.5),
            ),
            const SizedBox(height: 16),
            Chip(
              avatar: const Icon(Icons.construction, size: 18, color: AppColors.warning),
              label: Text('En desarrollo · $planned'),
              backgroundColor: AppColors.surfaceHigh,
              side: const BorderSide(color: AppColors.border),
            ),
          ],
        ),
      ),
    );
  }
}