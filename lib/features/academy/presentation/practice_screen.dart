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
import 'package:dayronxd/features/academy/domain/exercise.dart';
import 'package:dayronxd/features/lab/presentation/graph_view.dart';
import 'package:dayronxd/features/mascot/domain/mascot_mood.dart';
import 'package:dayronxd/features/mascot/presentation/mascot_view.dart';
import 'package:dayronxd/features/progress/presentation/providers/progress_providers.dart';

enum _Phase { answering, correct, incorrect }

/// Sesión de práctica de una lección (o de toda la unidad con el id "all").
class PracticeScreen extends ConsumerStatefulWidget {
  const PracticeScreen({super.key, required this.lessonId});

  final String lessonId;

  @override
  ConsumerState<PracticeScreen> createState() => _PracticeScreenState();
}

class _PracticeScreenState extends ConsumerState<PracticeScreen> {
  late final List<Exercise> _exercises;
  final TextEditingController _input = TextEditingController();

  int _index = 0;
  int? _selected;
  _Phase _phase = _Phase.answering;
  int _attempts = 0;
  int _hintsShown = 0;
  bool _showSolution = false;
  bool _finished = false;
  final Set<String> _firstTry = {};

  @override
  void initState() {
    super.initState();
    _exercises = widget.lessonId == 'all'
        ? AcademyCatalog.exercises
        : AcademyCatalog.exercisesFor(widget.lessonId);

    // Empieza en el primer ejercicio sin resolver.
    final progress = ref.read(progressStateProvider);
    final firstPending = _exercises.indexWhere((e) => !progress.isSolved(e.id));
    _index = firstPending < 0 ? 0 : firstPending;
  }

  @override
  void dispose() {
    _input.dispose();
    super.dispose();
  }

  void _resetExerciseState() {
    _selected = null;
    _input.clear();
    _phase = _Phase.answering;
    _attempts = 0;
    _hintsShown = 0;
    _showSolution = false;
  }

  Future<void> _check() async {
    final exercise = _exercises[_index];
    final bool? ok = switch (exercise) {
      MultipleChoiceExercise e => _selected == null ? null : e.isCorrect(_selected),
      NumericExercise e => _input.text.trim().isEmpty ? null : e.isCorrect(_input.text),
    };
    if (ok == null || _phase == _Phase.correct) return;

    setState(() {
      _attempts++;
      if (ok) {
        _phase = _Phase.correct;
        if (_attempts == 1) _firstTry.add(exercise.id);
      } else {
        _phase = _Phase.incorrect;
      }
    });
    await ref.read(progressControllerProvider.notifier).recordAnswer(exercise.id, correct: ok);
  }

  void _next() {
    if (_index + 1 >= _exercises.length) {
      setState(() => _finished = true);
      return;
    }
    setState(() {
      _index++;
      _resetExerciseState();
    });
  }

  void _restart() {
    setState(() {
      _index = 0;
      _finished = false;
      _firstTry.clear();
      _resetExerciseState();
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_exercises.isEmpty) {
      return ResponsivePage(
        maxWidth: 600,
        child: Column(
          children: [
            const Text('No hay ejercicios para esta lección.', style: AppText.body),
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
    if (_finished) return _buildSummary();
    return _buildExercise(_exercises[_index]);
  }

  // ---------------------------------------------------------------- ejercicio

  Widget _buildExercise(Exercise exercise) {
    final lessonTitle = AcademyCatalog.lessonById(exercise.lessonId)?.title ?? '';
    final isLast = _index + 1 >= _exercises.length;

    return ResponsivePage(
      maxWidth: 760,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              IconButton(
                tooltip: 'Salir de la práctica',
                onPressed: () => context.go(AppRoutes.academy),
                icon: const Icon(Icons.close_rounded),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('PRÁCTICA · ${lessonTitle.toUpperCase()}', style: AppText.label),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: (_index + (_phase == _Phase.correct ? 1 : 0)) / _exercises.length,
                        minHeight: 5,
                        color: AppColors.primary,
                        backgroundColor: Brand.hairline,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Text('${_index + 1}/${_exercises.length}', style: AppText.muted),
            ],
          ),
          const SizedBox(height: 26),
          Semantics(
            header: true,
            child: Text(
              exercise.prompt,
              style: AppText.display(24).copyWith(fontWeight: FontWeight.w600, letterSpacing: 0, height: 1.35),
            ),
          ),
          if (exercise.graph.isNotEmpty) ...[
            const SizedBox(height: 18),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: GraphView(curves: exercise.graph, halfRange: 6, aspectRatio: 1.5),
            ),
          ],
          const SizedBox(height: 22),
          _buildAnswerArea(exercise),
          const SizedBox(height: 16),
          for (var i = 0; i < _hintsShown; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.lightbulb_outline, size: 18, color: AppColors.primary),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text('Pista ${i + 1}: ${exercise.hints[i]}', style: AppText.body.copyWith(fontSize: 15)),
                  ),
                ],
              ),
            ),
          _buildFeedback(exercise),
          const SizedBox(height: 12),
          _buildActions(exercise, isLast),
        ],
      ),
    );
  }

  Widget _buildAnswerArea(Exercise exercise) {
    final locked = _phase == _Phase.correct;

    switch (exercise) {
      case MultipleChoiceExercise e:
        return Column(
          children: [
            for (var i = 0; i < e.options.length; i++)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: _ChoiceTile(
                  letter: String.fromCharCode(65 + i),
                  text: e.options[i],
                  state: _choiceState(e, i),
                  onTap: locked
                      ? null
                      : () => setState(() {
                            _selected = i;
                            if (_phase == _Phase.incorrect) _phase = _Phase.answering;
                          }),
                ),
              ),
          ],
        );
      case NumericExercise _:
        return TextField(
          controller: _input,
          enabled: !locked,
          keyboardType: TextInputType.text,
          textInputAction: TextInputAction.done,
          style: AppText.math(22),
          decoration: const InputDecoration(
            labelText: 'Tu respuesta',
            hintText: 'Número, decimal (3,5) o fracción (1/2)',
          ),
          onChanged: (_) {
            if (_phase == _Phase.incorrect) setState(() => _phase = _Phase.answering);
          },
          onSubmitted: (_) => _check(),
        );
    }
  }

  _ChoiceState _choiceState(MultipleChoiceExercise e, int i) {
    if ((_phase == _Phase.correct || _showSolution) && i == e.correctIndex) return _ChoiceState.correct;
    if (_phase == _Phase.incorrect && _selected == i) return _ChoiceState.wrong;
    if (_selected == i) return _ChoiceState.selected;
    return _ChoiceState.idle;
  }

  Widget _buildFeedback(Exercise exercise) {
    if (_phase == _Phase.correct) {
      final firstTry = _attempts == 1;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MascotBubble(
            message: firstTry ? '¡Exacto, a la primera!' : '¡Muy bien! Lo lograste con perseverancia.',
            mood: firstTry ? MascotMood.celebration : MascotMood.happy,
            size: 84,
          ),
          const SizedBox(height: 10),
          _ExplanationBox(text: exercise.explanation, color: AppColors.success),
        ],
      );
    }
    if (_phase == _Phase.incorrect) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MascotBubble(
            message: _attempts == 1
                ? 'Todavía no. Mira una pista o inténtalo otra vez.'
                : 'Casi lo tienes. Puedes pedir otra pista o ver la solución.',
            mood: _attempts == 1 ? MascotMood.encouragement : MascotMood.thinking,
            size: 84,
          ),
          if (_showSolution) ...[
            const SizedBox(height: 10),
            _ExplanationBox(text: exercise.explanation, color: AppColors.primary),
          ],
        ],
      );
    }
    if (_showSolution) {
      return _ExplanationBox(text: exercise.explanation, color: AppColors.primary);
    }
    return const SizedBox.shrink();
  }

  Widget _buildActions(Exercise exercise, bool isLast) {
    if (_phase == _Phase.correct) {
      return SparkButton(
        label: isLast ? 'Ver resultados' : 'Siguiente ejercicio',
        icon: isLast ? Icons.flag_outlined : Icons.arrow_forward_rounded,
        onPressed: _next,
      );
    }

    final hasAnswer = switch (exercise) {
      MultipleChoiceExercise _ => _selected != null,
      NumericExercise _ => _input.text.trim().isNotEmpty,
    };
    final moreHints = _hintsShown < exercise.hints.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SparkButton(
          label: _phase == _Phase.incorrect ? 'Comprobar de nuevo' : 'Comprobar',
          icon: Icons.fact_check_outlined,
          onPressed: hasAnswer ? _check : null,
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 4,
          children: [
            if (moreHints)
              TextButton.icon(
                onPressed: () => setState(() => _hintsShown++),
                icon: const Icon(Icons.lightbulb_outline, size: 18),
                label: Text('Pista ($_hintsShown/${exercise.hints.length})'),
              ),
            if (_attempts >= 2 && !_showSolution)
              TextButton.icon(
                onPressed: () => setState(() => _showSolution = true),
                icon: const Icon(Icons.visibility_outlined, size: 18),
                label: const Text('Ver la solución'),
              ),
            if (_showSolution)
              TextButton.icon(
                onPressed: _next,
                icon: const Icon(Icons.skip_next_rounded, size: 18),
                label: Text(isLast ? 'Ver resultados' : 'Pasar al siguiente'),
              ),
          ],
        ),
      ],
    );
  }

  // ---------------------------------------------------------------- resumen

  Widget _buildSummary() {
    final total = _exercises.length;
    final firstTry = _firstTry.length;
    final fraction = firstTry / total;
    final great = fraction >= 0.8;

    return ResponsivePage(
      maxWidth: 640,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('RESULTADO DE LA PRÁCTICA', style: AppText.label),
          const SizedBox(height: 12),
          Row(
            children: [
              ProgressRing(value: fraction, size: 110),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('$firstTry de $total', style: AppText.display(38)),
                    const Text('resueltos a la primera', style: AppText.muted),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          MascotBubble(
            message: great
                ? '¡Gran trabajo! Dominas este tema. Puedes pasar a la siguiente lección.'
                : 'Buen esfuerzo. Los ejercicios que costaron son los que más enseñan: repasa la lección y vuelve a intentarlo.',
            mood: great ? MascotMood.celebration : MascotMood.encouragement,
            size: 96,
          ),
          const SizedBox(height: 24),
          SparkButton(
            label: 'Volver a practicar',
            icon: Icons.replay,
            variant: SparkButtonVariant.secondary,
            onPressed: _restart,
          ),
          const SizedBox(height: 12),
          SparkButton(
            label: 'Volver a la unidad',
            icon: Icons.arrow_back_rounded,
            onPressed: () => context.go(AppRoutes.academy),
          ),
        ],
      ),
    );
  }
}

enum _ChoiceState { idle, selected, correct, wrong }

class _ChoiceTile extends StatelessWidget {
  const _ChoiceTile({
    required this.letter,
    required this.text,
    required this.state,
    required this.onTap,
  });

  final String letter;
  final String text;
  final _ChoiceState state;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final Color border;
    final Color fill;
    switch (state) {
      case _ChoiceState.idle:
        border = Brand.hairline;
        fill = Colors.transparent;
      case _ChoiceState.selected:
        border = AppColors.primary;
        fill = AppColors.primary.withValues(alpha: 0.08);
      case _ChoiceState.correct:
        border = AppColors.success;
        fill = AppColors.success.withValues(alpha: 0.10);
      case _ChoiceState.wrong:
        border = AppColors.error.withValues(alpha: 0.8);
        fill = AppColors.error.withValues(alpha: 0.06);
    }

    return Semantics(
      button: true,
      selected: state == _ChoiceState.selected || state == _ChoiceState.correct,
      label: 'Opción $letter: $text',
      onTap: onTap,
      child: ExcludeSemantics(
        child: Material(
          color: Colors.transparent,
          child: Ink(
            decoration: BoxDecoration(
              color: fill,
              border: Border.all(color: border, width: state == _ChoiceState.idle ? 1 : 1.6),
              borderRadius: BorderRadius.circular(6),
            ),
            child: InkWell(
              borderRadius: BorderRadius.circular(6),
              onTap: onTap,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                child: Row(
                  children: [
                    Text(letter, style: AppText.display(20, color: border == Brand.hairline ? Brand.silverDim : border)),
                    const SizedBox(width: 16),
                    Expanded(child: Text(text, style: AppText.math(19).copyWith(fontStyle: FontStyle.normal))),
                    if (state == _ChoiceState.correct)
                      const Icon(Icons.check_circle, color: AppColors.success, size: 20),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ExplanationBox extends StatelessWidget {
  const _ExplanationBox({required this.text, required this.color});

  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.07),
        border: Border(left: BorderSide(color: color, width: 3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('SOLUCIÓN', style: AppText.label.copyWith(color: color)),
          const SizedBox(height: 4),
          Text(text, style: AppText.body.copyWith(fontSize: 15)),
        ],
      ),
    );
  }
}
