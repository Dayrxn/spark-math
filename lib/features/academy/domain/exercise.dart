import 'package:dayronxd/features/lab/domain/curve_spec.dart';

/// Ejercicio del banco de práctica. Cada tipo tiene su propia validación.
sealed class Exercise {
  const Exercise({
    required this.id,
    required this.lessonId,
    required this.prompt,
    required this.explanation,
    required this.hints,
    this.graph = const [],
    this.difficulty = 1,
  });

  final String id;
  final String lessonId;
  final String prompt;

  /// Explicación de la solución, que se muestra tras acertar o al pedir la solución.
  final String explanation;

  /// Pistas progresivas: de la más sutil a la más directa.
  final List<String> hints;

  /// Curvas que se dibujan sobre el enunciado (puede estar vacío).
  final List<CurveSpec> graph;

  /// De 1 (básico) a 3 (reto).
  final int difficulty;
}

/// Selección múltiple con una única opción correcta.
class MultipleChoiceExercise extends Exercise {
  const MultipleChoiceExercise({
    required super.id,
    required super.lessonId,
    required super.prompt,
    required super.explanation,
    required super.hints,
    required this.options,
    required this.correctIndex,
    super.graph,
    super.difficulty,
  });

  final List<String> options;
  final int correctIndex;

  bool isCorrect(int? selected) => selected == correctIndex;
}

/// Respuesta numérica. Acepta coma o punto decimal y fracciones como 1/2.
class NumericExercise extends Exercise {
  const NumericExercise({
    required super.id,
    required super.lessonId,
    required super.prompt,
    required super.explanation,
    required super.hints,
    required this.answer,
    this.tolerance = 0.01,
    super.graph,
    super.difficulty,
  });

  final double answer;
  final double tolerance;

  bool isCorrect(String input) {
    final value = parseNumericInput(input);
    return value != null && (value - answer).abs() <= tolerance;
  }
}

/// Interpreta lo que escribe el estudiante: "3,5", "−2", "1/2", " 7 ".
/// Devuelve null si no es un número válido.
double? parseNumericInput(String raw) {
  final text = raw
      .replaceAll('−', '-')
      .replaceAll(',', '.')
      .replaceAll(RegExp(r'\s+'), '');
  if (text.isEmpty) return null;

  double? parse(String part) {
    final value = double.tryParse(part);
    return (value != null && value.isFinite) ? value : null;
  }

  if (text.contains('/')) {
    final parts = text.split('/');
    if (parts.length != 2) return null;
    final numerator = parse(parts[0]);
    final denominator = parse(parts[1]);
    if (numerator == null || denominator == null || denominator == 0) return null;
    return numerator / denominator;
  }
  return parse(text);
}
