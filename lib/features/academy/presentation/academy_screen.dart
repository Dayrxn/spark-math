import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:dayronxd/core/layout/responsive_page.dart';
import 'package:dayronxd/core/router/app_router.dart';
import 'package:dayronxd/core/theme/app_colors.dart';
import 'package:dayronxd/core/theme/brand.dart';
import 'package:dayronxd/core/widgets/progress_ring.dart';
import 'package:dayronxd/core/widgets/spark_button.dart';
import 'package:dayronxd/features/academy/data/academy_catalog.dart';
import 'package:dayronxd/features/academy/domain/lesson.dart';
import 'package:dayronxd/features/academy/presentation/widgets/unit_mascot_message.dart';
import 'package:dayronxd/features/mascot/presentation/mascot_view.dart';
import 'package:dayronxd/features/progress/domain/progress_metrics.dart';
import 'package:dayronxd/features/progress/presentation/providers/progress_providers.dart';

/// Unidad 1: Funciones. Resumen del avance y lista de lecciones.
class AcademyScreen extends ConsumerWidget {
  const AcademyScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final unit = AcademyCatalog.unit;
    final progress = ref.watch(progressStateProvider);
    final summary = ref.watch(unitProgressProvider);
    final target = ref.watch(continueTargetProvider);
    final mascot = unitMascotMessage(summary);
    final wide = MediaQuery.sizeOf(context).width >= 900;

    return ResponsivePage(
      maxWidth: 1000,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('IB MATEMÁTICAS · ANÁLISIS Y ENFOQUES', style: AppText.label),
          const SizedBox(height: 14),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'UNIDAD ${unit.number}',
                      style: AppText.muted.copyWith(letterSpacing: 3, fontWeight: FontWeight.w600),
                    ),
                    Semantics(
                      header: true,
                      child: Text(unit.title, style: AppText.display(wide ? 68 : 46)),
                    ),
                  ],
                ),
              ),
              ProgressRing(value: summary.fraction, size: wide ? 124 : 92),
            ],
          ),
          const SizedBox(height: 24),
          _StatsRow(summary: summary),
          const SizedBox(height: 24),
          if (target != null)
            SparkButton(
              label: target.kind == ContinueKind.lesson
                  ? 'Continuar · Lección ${target.lesson.number}: ${target.lesson.title}'
                  : 'Practicar · Lección ${target.lesson.number}: ${target.lesson.title}',
              icon: Icons.play_arrow_rounded,
              onPressed: () => context.go(
                target.kind == ContinueKind.lesson
                    ? AppRoutes.lessonPath(target.lesson.id)
                    : AppRoutes.practicePath(target.lesson.id),
              ),
            )
          else
            const Text('Unidad completada. Puedes repasar cuando quieras.', style: AppText.muted),
          if (!summary.hasStarted || summary.isComplete) ...[
            const SizedBox(height: 24),
            MascotBubble(message: mascot.message, mood: mascot.mood, size: 92),
          ],
          const SizedBox(height: 32),
          const Text('LECCIONES', style: AppText.label),
          const SizedBox(height: 6),
          for (final lesson in unit.lessons)
            _LessonRow(
              lesson: lesson,
              wide: wide,
              completed: progress.isLessonCompleted(lesson.id),
              solved: AcademyCatalog.exercisesFor(lesson.id).where((e) => progress.isSolved(e.id)).length,
              total: AcademyCatalog.exercisesFor(lesson.id).length,
            ),
          const SizedBox(height: 28),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              SparkButton(
                label: 'Practicar toda la unidad',
                icon: Icons.fitness_center,
                variant: SparkButtonVariant.secondary,
                expand: false,
                onPressed: () => context.go(AppRoutes.practicePath('all')),
              ),
              SparkButton(
                label: 'Abrir el explorador',
                icon: Icons.science_outlined,
                variant: SparkButtonVariant.secondary,
                expand: false,
                onPressed: () => context.go(AppRoutes.lab),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatsRow extends StatelessWidget {
  const _StatsRow({required this.summary});

  final UnitProgress summary;

  @override
  Widget build(BuildContext context) {
    final accuracy = summary.accuracy;
    return Container(
      decoration: const BoxDecoration(
        border: Border.symmetric(horizontal: BorderSide(color: Brand.hairline)),
      ),
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        children: [
          _Stat(value: '${summary.lessonsCompleted}/${summary.lessonsTotal}', label: 'Lecciones'),
          _Stat(value: '${summary.exercisesSolved}/${summary.exercisesTotal}', label: 'Ejercicios resueltos', divider: true),
          _Stat(
            value: accuracy == null ? '—' : '${(accuracy * 100).round()} %',
            label: 'Aciertos',
            divider: true,
          ),
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.value, required this.label, this.divider = false});

  final String value;
  final String label;
  final bool divider;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.only(left: divider ? 16 : 0),
        decoration: divider
            ? const BoxDecoration(border: Border(left: BorderSide(color: Brand.hairline)))
            : null,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(value, style: AppText.display(28)),
            const SizedBox(height: 2),
            Text(label, style: AppText.muted.copyWith(fontSize: 12)),
          ],
        ),
      ),
    );
  }
}

class _LessonRow extends StatelessWidget {
  const _LessonRow({
    required this.lesson,
    required this.wide,
    required this.completed,
    required this.solved,
    required this.total,
  });

  final Lesson lesson;
  final bool wide;
  final bool completed;
  final int solved;
  final int total;

  @override
  Widget build(BuildContext context) {
    final number = lesson.number.toString().padLeft(2, '0');

    return Semantics(
      button: true,
      label: 'Lección ${lesson.number}: ${lesson.title}. '
          '${completed ? 'Completada' : 'Pendiente'}. $solved de $total ejercicios resueltos.',
      child: ExcludeSemantics(
        child: InkWell(
          onTap: () => context.go(AppRoutes.lessonPath(lesson.id)),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 20),
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: Brand.hairline)),
            ),
            child: Row(
              children: [
                SizedBox(
                  width: wide ? 96 : 64,
                  child: Text(
                    number,
                    style: AppText.display(
                      wide ? 46 : 34,
                      color: completed ? AppColors.primary : Brand.silverDim,
                    ),
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(lesson.title, style: AppText.display(21)),
                      const SizedBox(height: 3),
                      Text(lesson.subtitle, style: AppText.muted),
                      const SizedBox(height: 8),
                      Text(
                        '${lesson.minutes} min · $solved/$total ejercicios resueltos',
                        style: AppText.muted.copyWith(fontSize: 12),
                      ),
                    ],
                  ),
                ),
                Icon(
                  completed ? Icons.check_circle : Icons.chevron_right,
                  color: completed ? AppColors.success : AppColors.textSecondary,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
