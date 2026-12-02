import 'dart:convert';

/// Registro de un ejercicio: cuántas veces se respondió y cuántas fueron correctas.
class ExerciseRecord {
  const ExerciseRecord({this.attempts = 0, this.correctAnswers = 0});

  final int attempts;
  final int correctAnswers;

  /// Resuelto = al menos una respuesta correcta.
  bool get solved => correctAnswers > 0;

  ExerciseRecord withAnswer({required bool correct}) => ExerciseRecord(
        attempts: attempts + 1,
        correctAnswers: correctAnswers + (correct ? 1 : 0),
      );

  Map<String, Object> toJson() => {'a': attempts, 'c': correctAnswers};

  static ExerciseRecord fromJson(Object? json) {
    if (json is! Map) return const ExerciseRecord();
    final a = json['a'];
    final c = json['c'];
    final attempts = a is int && a >= 0 ? a : 0;
    var correct = c is int && c >= 0 ? c : 0;
    if (correct > attempts) correct = attempts;
    return ExerciseRecord(attempts: attempts, correctAnswers: correct);
  }
}

/// Progreso de una persona. Es inmutable: cada cambio devuelve un estado nuevo.
class ProgressState {
  const ProgressState({
    this.completedLessons = const {},
    this.exercises = const {},
    this.lastLessonId,
  });

  final Set<String> completedLessons;
  final Map<String, ExerciseRecord> exercises;
  final String? lastLessonId;

  bool isLessonCompleted(String lessonId) => completedLessons.contains(lessonId);

  bool isSolved(String exerciseId) => exercises[exerciseId]?.solved ?? false;

  int get totalAttempts => exercises.values.fold(0, (sum, r) => sum + r.attempts);

  int get totalCorrect => exercises.values.fold(0, (sum, r) => sum + r.correctAnswers);

  ProgressState withLessonCompleted(String lessonId) => ProgressState(
        completedLessons: {...completedLessons, lessonId},
        exercises: exercises,
        lastLessonId: lastLessonId,
      );

  ProgressState withAnswer(String exerciseId, {required bool correct}) {
    final record = (exercises[exerciseId] ?? const ExerciseRecord()).withAnswer(correct: correct);
    return ProgressState(
      completedLessons: completedLessons,
      exercises: {...exercises, exerciseId: record},
      lastLessonId: lastLessonId,
    );
  }

  ProgressState withLastLesson(String lessonId) => ProgressState(
        completedLessons: completedLessons,
        exercises: exercises,
        lastLessonId: lessonId,
      );

  String toJsonString() => jsonEncode({
        'v': 1,
        'lessons': completedLessons.toList()..sort(),
        'exercises': {for (final e in exercises.entries) e.key: e.value.toJson()},
        'last': lastLessonId,
      });

  /// Lee el progreso guardado. Es tolerante: ante datos ausentes o dañados
  /// devuelve un progreso vacío en lugar de lanzar un error.
  static ProgressState fromJsonString(String? raw) {
    if (raw == null || raw.isEmpty) return const ProgressState();
    try {
      final data = jsonDecode(raw);
      if (data is! Map) return const ProgressState();

      final lessons = data['lessons'];
      final exercises = data['exercises'];
      final last = data['last'];

      return ProgressState(
        completedLessons: lessons is List ? {for (final l in lessons) if (l is String) l} : const {},
        exercises: exercises is Map
            ? {
                for (final e in exercises.entries)
                  if (e.key is String) e.key as String: ExerciseRecord.fromJson(e.value),
              }
            : const {},
        lastLessonId: last is String ? last : null,
      );
    } catch (_) {
      return const ProgressState();
    }
  }
}
