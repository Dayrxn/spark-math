import 'package:dayronxd/features/academy/data/functions_exercise_bank.dart';
import 'package:dayronxd/features/academy/data/functions_unit_content.dart';
import 'package:dayronxd/features/academy/domain/exercise.dart';
import 'package:dayronxd/features/academy/domain/lesson.dart';

/// Acceso al contenido de la academia. Hoy contiene la Unidad 1; añadir
/// unidades nuevas no requiere cambiar la lógica de las pantallas.
abstract final class AcademyCatalog {
  static const MathUnit unit = functionsUnit;
  static const List<Exercise> exercises = functionsExerciseBank;

  static Lesson? lessonById(String id) {
    for (final lesson in unit.lessons) {
      if (lesson.id == id) return lesson;
    }
    return null;
  }

  static Lesson? nextLesson(String id) {
    final index = unit.lessons.indexWhere((l) => l.id == id);
    if (index < 0 || index + 1 >= unit.lessons.length) return null;
    return unit.lessons[index + 1];
  }

  static Lesson? previousLesson(String id) {
    final index = unit.lessons.indexWhere((l) => l.id == id);
    if (index <= 0) return null;
    return unit.lessons[index - 1];
  }

  static List<Exercise> exercisesFor(String lessonId) =>
      [for (final e in exercises) if (e.lessonId == lessonId) e];

  static Exercise? exerciseById(String id) {
    for (final e in exercises) {
      if (e.id == id) return e;
    }
    return null;
  }
}
