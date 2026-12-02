import 'package:dayronxd/features/academy/domain/exercise.dart';
import 'package:dayronxd/features/academy/domain/lesson.dart';
import 'package:dayronxd/features/progress/domain/progress_state.dart';

/// Resumen del avance en una unidad.
class UnitProgress {
  const UnitProgress({
    required this.lessonsCompleted,
    required this.lessonsTotal,
    required this.exercisesSolved,
    required this.exercisesTotal,
    required this.answersCorrect,
    required this.answersTotal,
  });

  final int lessonsCompleted;
  final int lessonsTotal;
  final int exercisesSolved;
  final int exercisesTotal;
  final int answersCorrect;
  final int answersTotal;

  double get lessonsFraction => lessonsTotal == 0 ? 0 : lessonsCompleted / lessonsTotal;

  double get exercisesFraction => exercisesTotal == 0 ? 0 : exercisesSolved / exercisesTotal;

  /// Progreso de la unidad: 50 % lecciones completadas + 50 % ejercicios resueltos.
  double get fraction => (lessonsFraction + exercisesFraction) / 2;

  /// Aciertos entre respuestas enviadas (null si todavía no hay respuestas).
  double? get accuracy => answersTotal == 0 ? null : answersCorrect / answersTotal;

  bool get isComplete => lessonsCompleted == lessonsTotal && exercisesSolved == exercisesTotal;

  bool get hasStarted => lessonsCompleted > 0 || answersTotal > 0;
}

UnitProgress computeUnitProgress(
  ProgressState progress,
  MathUnit unit,
  List<Exercise> exercises,
) {
  final lessonIds = {for (final l in unit.lessons) l.id};
  final unitExercises = [for (final e in exercises) if (lessonIds.contains(e.lessonId)) e];

  var solved = 0;
  var correct = 0;
  var attempts = 0;
  for (final exercise in unitExercises) {
    final record = progress.exercises[exercise.id];
    if (record == null) continue;
    if (record.solved) solved++;
    correct += record.correctAnswers;
    attempts += record.attempts;
  }

  return UnitProgress(
    lessonsCompleted: unit.lessons.where((l) => progress.isLessonCompleted(l.id)).length,
    lessonsTotal: unit.lessons.length,
    exercisesSolved: solved,
    exercisesTotal: unitExercises.length,
    answersCorrect: correct,
    answersTotal: attempts,
  );
}

enum ContinueKind { lesson, practice }

/// Siguiente paso recomendado para continuar automáticamente.
class ContinueTarget {
  const ContinueTarget(this.kind, this.lesson);

  final ContinueKind kind;
  final Lesson lesson;
}

/// Reglas:
/// 1. Si la última lección visitada no está completada, se continúa en ella.
/// 2. Si no, la primera lección sin completar.
/// 3. Si todas están completas, la primera lección con ejercicios sin resolver (práctica).
/// 4. Si no queda nada pendiente, devuelve null.
ContinueTarget? computeContinueTarget(
  ProgressState progress,
  MathUnit unit,
  List<Exercise> exercises,
) {
  final lastId = progress.lastLessonId;
  if (lastId != null) {
    for (final lesson in unit.lessons) {
      if (lesson.id == lastId && !progress.isLessonCompleted(lesson.id)) {
        return ContinueTarget(ContinueKind.lesson, lesson);
      }
    }
  }
  for (final lesson in unit.lessons) {
    if (!progress.isLessonCompleted(lesson.id)) {
      return ContinueTarget(ContinueKind.lesson, lesson);
    }
  }
  for (final lesson in unit.lessons) {
    final pending = exercises.any((e) => e.lessonId == lesson.id && !progress.isSolved(e.id));
    if (pending) return ContinueTarget(ContinueKind.practice, lesson);
  }
  return null;
}
