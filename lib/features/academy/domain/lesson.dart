import 'package:dayronxd/features/lab/domain/curve_spec.dart';

/// Bloques con los que se compone una lección.
sealed class LessonBlock {
  const LessonBlock();
}

class HeadingBlock extends LessonBlock {
  const HeadingBlock(this.text);
  final String text;
}

class ParagraphBlock extends LessonBlock {
  const ParagraphBlock(this.text);
  final String text;
}

class BulletsBlock extends LessonBlock {
  const BulletsBlock(this.items);
  final List<String> items;
}

/// Fórmula o definición destacada.
class FormulaBlock extends LessonBlock {
  const FormulaBlock(this.formula, {this.caption});
  final String formula;
  final String? caption;
}

/// Ejemplo desarrollado paso a paso.
class ExampleBlock extends LessonBlock {
  const ExampleBlock({
    required this.title,
    required this.problem,
    required this.steps,
    required this.result,
  });

  final String title;
  final String problem;
  final List<String> steps;
  final String result;
}

/// Error frecuente.
class PitfallBlock extends LessonBlock {
  const PitfallBlock(this.text);
  final String text;
}

/// Gráfica ilustrativa dentro de la lección.
class GraphBlock extends LessonBlock {
  const GraphBlock({
    required this.curves,
    required this.caption,
    this.halfRange = 6,
    this.points = const [],
  });

  final List<CurveSpec> curves;
  final String caption;
  final double halfRange;
  final List<GraphPoint> points;
}

class Lesson {
  const Lesson({
    required this.id,
    required this.number,
    required this.title,
    required this.subtitle,
    required this.minutes,
    required this.objectives,
    required this.blocks,
    required this.summary,
  });

  final String id;
  final int number;
  final String title;
  final String subtitle;

  /// Tiempo estimado de lectura.
  final int minutes;
  final List<String> objectives;
  final List<LessonBlock> blocks;
  final List<String> summary;
}

class MathUnit {
  const MathUnit({
    required this.id,
    required this.number,
    required this.title,
    required this.subtitle,
    required this.lessons,
  });

  final String id;
  final int number;
  final String title;
  final String subtitle;
  final List<Lesson> lessons;
}
