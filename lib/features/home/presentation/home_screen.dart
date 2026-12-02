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
import 'package:dayronxd/features/academy/presentation/widgets/unit_mascot_message.dart';
import 'package:dayronxd/features/auth/presentation/providers/auth_providers.dart';
import 'package:dayronxd/features/lab/domain/curve_spec.dart';
import 'package:dayronxd/features/lab/presentation/graph_view.dart';
import 'package:dayronxd/features/mascot/presentation/mascot_view.dart';
import 'package:dayronxd/features/progress/domain/progress_metrics.dart';
import 'package:dayronxd/features/progress/presentation/providers/progress_providers.dart';

/// Inicio: continúa donde lo dejaste, muestra tu progreso real y abre el explorador.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  String _greeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'BUENOS DÍAS';
    if (hour < 19) return 'BUENAS TARDES';
    return 'BUENAS NOCHES';
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
final user = ref.watch(authStateProvider).value;
    final fullName = user?.displayName.trim() ?? '';
    final firstName = fullName.isEmpty ? 'explorador' : fullName.split(' ').first;

    final summary = ref.watch(unitProgressProvider);
    final target = ref.watch(continueTargetProvider);
    final mascot = unitMascotMessage(summary);
    final wide = MediaQuery.sizeOf(context).width >= 900;

    final hero = _Hero(target: target, started: summary.hasStarted, wide: wide);
    final progressPanel = _ProgressPanel(summary: summary);

    return ResponsivePage(
      maxWidth: 1100,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(_greeting(), style: AppText.label),
          const SizedBox(height: 8),
          Semantics(
            header: true,
            child: Text('Hola, $firstName.', style: AppText.display(wide ? 60 : 42)),
          ),
          const SizedBox(height: 30),
          if (wide)
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(flex: 3, child: hero),
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 32),
                    width: 1,
                    color: Brand.hairline,
                  ),
                  Expanded(flex: 2, child: progressPanel),
                ],
              ),
            )
          else ...[
            hero,
            const SizedBox(height: 24),
            Container(height: 1, color: Brand.hairline),
            const SizedBox(height: 24),
            progressPanel,
          ],
          const SizedBox(height: 32),
          MascotBubble(message: mascot.message, mood: mascot.mood, size: 100),
          const SizedBox(height: 40),
          const _LabInvitation(),
          const SizedBox(height: 36),
          const Text('PRÓXIMAMENTE', style: AppText.label),
          const SizedBox(height: 8),
          const Text(
            'Spark Challenges (desafíos) y Spark AI (tutor socrático) están en desarrollo.',
            style: AppText.muted,
          ),
        ],
      ),
    );
  }
}

class _Hero extends StatelessWidget {
  const _Hero({required this.target, required this.started, required this.wide});

  final ContinueTarget? target;
  final bool started;
  final bool wide;

  @override
  Widget build(BuildContext context) {
    final target = this.target;

    if (target == null) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('UNIDAD COMPLETADA', style: AppText.label),
          const SizedBox(height: 10),
          Text('Dominas la Unidad 1', style: AppText.display(wide ? 40 : 32)),
          const SizedBox(height: 20),
          SparkButton(
            label: 'Repasar la unidad',
            icon: Icons.replay,
            expand: false,
            onPressed: () => context.go(AppRoutes.academy),
          ),
        ],
      );
    }

    final lesson = target.lesson;
    final isLesson = target.kind == ContinueKind.lesson;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(started ? 'CONTINÚA DONDE LO DEJASTE' : 'EMPIEZA AQUÍ', style: AppText.label),
        const SizedBox(height: 10),
        Text(
          'LECCIÓN ${lesson.number} · ${lesson.minutes} MIN',
          style: AppText.muted.copyWith(letterSpacing: 2.2, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 6),
        Text(lesson.title, style: AppText.display(wide ? 44 : 34)),
        const SizedBox(height: 8),
        Text(lesson.subtitle, style: AppText.math(20, color: AppColors.textSecondary)),
        const SizedBox(height: 22),
        SparkButton(
          label: isLesson ? (started ? 'Continuar la lección' : 'Empezar la lección') : 'Practicar esta lección',
          icon: Icons.play_arrow_rounded,
          expand: false,
          onPressed: () => context.go(
            isLesson ? AppRoutes.lessonPath(lesson.id) : AppRoutes.practicePath(lesson.id),
          ),
        ),
      ],
    );
  }
}

class _ProgressPanel extends StatelessWidget {
  const _ProgressPanel({required this.summary});

  final UnitProgress summary;

  @override
  Widget build(BuildContext context) {
    final accuracy = summary.accuracy;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'UNIDAD ${AcademyCatalog.unit.number} · ${AcademyCatalog.unit.title.toUpperCase()}',
          style: AppText.label,
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            ProgressRing(value: summary.fraction, size: 104),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _line('Lecciones', '${summary.lessonsCompleted}/${summary.lessonsTotal}'),
                  _line('Ejercicios', '${summary.exercisesSolved}/${summary.exercisesTotal}'),
                  _line('Aciertos', accuracy == null ? '—' : '${(accuracy * 100).round()} %'),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        const Text(
          'Progreso = 50 % lecciones completadas + 50 % ejercicios resueltos. Se guarda en este dispositivo.',
          style: TextStyle(color: AppColors.textSecondary, fontSize: 12, height: 1.4),
        ),
      ],
    );
  }

  Widget _line(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: AppText.muted),
          Text(value, style: AppText.display(20)),
        ],
      ),
    );
  }
}

class _LabInvitation extends StatelessWidget {
  const _LabInvitation();

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 900;

    final text = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('LABORATORIO', style: AppText.label),
        const SizedBox(height: 10),
        Text('Mueve los parámetros. Mira cómo cambia la gráfica.', style: AppText.display(wide ? 30 : 26)),
        const SizedBox(height: 12),
        const Text(
          'Explora rectas, parábolas y transformaciones con deslizadores y ecuaciones en tiempo real.',
          style: AppText.muted,
        ),
        const SizedBox(height: 18),
        SparkButton(
          label: 'Abrir el explorador',
          icon: Icons.science_outlined,
          variant: SparkButtonVariant.secondary,
          expand: false,
          onPressed: () => context.go(AppRoutes.lab),
        ),
      ],
    );

    final graph = ConstrainedBox(
      constraints: BoxConstraints(maxWidth: 380),
      child: GraphView(
        curves: [CurveSpec.vertex(0.5, 1, -2)],
        points: [GraphPoint(1, -2, label: 'V(1, −2)')],
        halfRange: 6,
        aspectRatio: 1.4,
      ),
    );

    if (wide) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(child: graph),
          const SizedBox(width: 40),
          Expanded(child: text),
        ],
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [graph, const SizedBox(height: 20), text],
    );
  }
}
