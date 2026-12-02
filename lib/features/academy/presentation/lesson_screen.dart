import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:dayronxd/core/layout/responsive_page.dart';
import 'package:dayronxd/core/router/app_router.dart';
import 'package:dayronxd/core/theme/app_colors.dart';
import 'package:dayronxd/core/theme/brand.dart';
import 'package:dayronxd/core/widgets/spark_button.dart';
import 'package:dayronxd/features/academy/data/academy_catalog.dart';
import 'package:dayronxd/features/academy/presentation/widgets/lesson_blocks.dart';
import 'package:dayronxd/features/mascot/domain/mascot_mood.dart';
import 'package:dayronxd/features/mascot/presentation/mascot_view.dart';
import 'package:dayronxd/features/progress/presentation/providers/progress_providers.dart';

class LessonScreen extends ConsumerStatefulWidget {
  const LessonScreen({super.key, required this.lessonId});

  final String lessonId;

  @override
  ConsumerState<LessonScreen> createState() => _LessonScreenState();
}

class _LessonScreenState extends ConsumerState<LessonScreen> {
  bool _justCompleted = false;

  @override
  void initState() {
    super.initState();
    // Recuerda la última lección abierta para "continuar automáticamente".
    if (AcademyCatalog.lessonById(widget.lessonId) != null) {
      Future.microtask(() {
        if (!mounted) return;
        ref.read(progressControllerProvider.notifier).visitLesson(widget.lessonId);
      });
    }
  }

  Future<void> _complete() async {
    await ref.read(progressControllerProvider.notifier).completeLesson(widget.lessonId);
    if (mounted) setState(() => _justCompleted = true);
  }

  @override
  Widget build(BuildContext context) {
    final lesson = AcademyCatalog.lessonById(widget.lessonId);
    if (lesson == null) {
      return ResponsivePage(
        maxWidth: 600,
        child: Column(
          children: [
            const Text('Esta lección no existe.', style: AppText.body),
            const SizedBox(height: 16),
            SparkButton(
              label: 'Volver a la unidad',
              expand: false,
              onPressed: () => context.go(AppRoutes.academy),
            ),
          ],
        ),
      );
    }

    final progress = ref.watch(progressStateProvider);
    final completed = progress.isLessonCompleted(lesson.id);
    final exercises = AcademyCatalog.exercisesFor(lesson.id);
    final solved = exercises.where((e) => progress.isSolved(e.id)).length;
    final next = AcademyCatalog.nextLesson(lesson.id);
    final previous = AcademyCatalog.previousLesson(lesson.id);

    return ResponsivePage(
      maxWidth: 780,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextButton.icon(
            onPressed: () => context.go(AppRoutes.academy),
            icon: const Icon(Icons.arrow_back_rounded, size: 18),
            label: Text('Unidad ${AcademyCatalog.unit.number} · ${AcademyCatalog.unit.title}'),
          ),
          const SizedBox(height: 12),
          Text(
            'LECCIÓN ${lesson.number.toString().padLeft(2, '0')} · ${lesson.minutes} MIN',
            style: AppText.label,
          ),
          const SizedBox(height: 8),
          Semantics(header: true, child: Text(lesson.title, style: AppText.display(42))),
          const SizedBox(height: 6),
          Text(lesson.subtitle, style: AppText.math(20, color: AppColors.textSecondary)),
          const SizedBox(height: 26),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 16),
            decoration: const BoxDecoration(
              border: Border.symmetric(horizontal: BorderSide(color: Brand.hairline)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('AL TERMINAR PODRÁS', style: AppText.label),
                const SizedBox(height: 10),
                for (final objective in lesson.objectives)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Padding(
                          padding: EdgeInsets.only(top: 3, right: 10),
                          child: Icon(Icons.arrow_right_alt, size: 18, color: AppColors.primary),
                        ),
                        Expanded(child: Text(objective, style: AppText.body.copyWith(fontSize: 15))),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          for (final block in lesson.blocks) LessonBlockView(block),
          const SizedBox(height: 28),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.surface.withValues(alpha: 0.7),
              border: Border.all(color: Brand.hairline),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('RESUMEN', style: AppText.label),
                const SizedBox(height: 10),
                for (final point in lesson.summary)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Padding(
                          padding: EdgeInsets.only(top: 3, right: 10),
                          child: Icon(Icons.check, size: 16, color: AppColors.success),
                        ),
                        Expanded(child: Text(point, style: AppText.body.copyWith(fontSize: 15))),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          if (_justCompleted) ...[
            MascotBubble(
              message: '¡Lección completada! Ahora fija lo aprendido con los ${exercises.length} ejercicios de práctica.',
              mood: MascotMood.happy,
              size: 88,
            ),
            const SizedBox(height: 16),
          ],
          if (!completed)
            SparkButton(
              label: 'Marcar como completada',
              icon: Icons.check_circle_outline,
              onPressed: _complete,
            )
          else
            const Row(
              children: [
                Icon(Icons.check_circle, color: AppColors.success, size: 20),
                SizedBox(width: 8),
                Text('Lección completada', style: TextStyle(fontWeight: FontWeight.w600)),
              ],
            ),
          const SizedBox(height: 12),
          SparkButton(
            label: 'Practicar esta lección · $solved/${exercises.length} resueltos',
            icon: Icons.fitness_center,
            variant: SparkButtonVariant.secondary,
            onPressed: () => context.go(AppRoutes.practicePath(lesson.id)),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (previous != null)
                TextButton.icon(
                  onPressed: () => context.go(AppRoutes.lessonPath(previous.id)),
                  icon: const Icon(Icons.arrow_back_rounded, size: 18),
                  label: Text('Lección ${previous.number}'),
                )
              else
                const SizedBox.shrink(),
              if (next != null)
                TextButton.icon(
                  onPressed: () => context.go(AppRoutes.lessonPath(next.id)),
                  icon: const Icon(Icons.arrow_forward_rounded, size: 18),
                  label: Text('Lección ${next.number}: ${next.title}'),
                )
              else
                const SizedBox.shrink(),
            ],
          ),
        ],
      ),
    );
  }
}
