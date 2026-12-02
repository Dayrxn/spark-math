import 'package:flutter_test/flutter_test.dart';

import 'package:dayronxd/features/academy/data/academy_catalog.dart';
import 'package:dayronxd/features/progress/domain/progress_metrics.dart';
import 'package:dayronxd/features/progress/domain/progress_state.dart';

UnitProgress _compute(ProgressState state) =>
    computeUnitProgress(state, AcademyCatalog.unit, AcademyCatalog.exercises);

ContinueTarget? _target(ProgressState state) =>
    computeContinueTarget(state, AcademyCatalog.unit, AcademyCatalog.exercises);

ProgressState _allLessonsDone() {
  var state = const ProgressState();
  for (final lesson in AcademyCatalog.unit.lessons) {
    state = state.withLessonCompleted(lesson.id);
  }
  return state;
}

ProgressState _allExercisesSolved(ProgressState base) {
  var state = base;
  for (final exercise in AcademyCatalog.exercises) {
    state = state.withAnswer(exercise.id, correct: true);
  }
  return state;
}

void main() {
  group('ExerciseRecord', () {
    test('resuelto solo con al menos una respuesta correcta', () {
      expect(const ExerciseRecord().solved, isFalse);
      expect(const ExerciseRecord().withAnswer(correct: false).solved, isFalse);
      final record = const ExerciseRecord().withAnswer(correct: false).withAnswer(correct: true);
      expect(record.solved, isTrue);
      expect(record.attempts, 2);
      expect(record.correctAnswers, 1);
    });
  });

  group('ProgressState', () {
    test('es inmutable: cada cambio devuelve un estado nuevo', () {
      const base = ProgressState();
      final changed = base.withLessonCompleted('u1-l1').withAnswer('e1', correct: true);
      expect(base.completedLessons, isEmpty);
      expect(base.exercises, isEmpty);
      expect(changed.isLessonCompleted('u1-l1'), isTrue);
      expect(changed.isSolved('e1'), isTrue);
    });

    test('acumula intentos y aciertos', () {
      final state = const ProgressState()
          .withAnswer('e1', correct: false)
          .withAnswer('e1', correct: true)
          .withAnswer('e2', correct: false);
      expect(state.totalAttempts, 3);
      expect(state.totalCorrect, 1);
      expect(state.isSolved('e1'), isTrue);
      expect(state.isSolved('e2'), isFalse);
    });

    test('completar dos veces una lección no la duplica', () {
      final state = const ProgressState().withLessonCompleted('a').withLessonCompleted('a');
      expect(state.completedLessons.length, 1);
    });
  });

  group('persistencia (JSON)', () {
    test('ida y vuelta conserva todo', () {
      final original = const ProgressState()
          .withLessonCompleted('u1-l1')
          .withLessonCompleted('u1-l2')
          .withAnswer('u1-l1-e1', correct: false)
          .withAnswer('u1-l1-e1', correct: true)
          .withLastLesson('u1-l3');

      final restored = ProgressState.fromJsonString(original.toJsonString());

      expect(restored.completedLessons, {'u1-l1', 'u1-l2'});
      expect(restored.exercises['u1-l1-e1']?.attempts, 2);
      expect(restored.exercises['u1-l1-e1']?.correctAnswers, 1);
      expect(restored.lastLessonId, 'u1-l3');
    });

    test('datos ausentes o dañados devuelven un progreso vacío', () {
      for (final raw in [null, '', 'no es json', '[]', '42', '{"lessons": "x", "exercises": 5}']) {
        final state = ProgressState.fromJsonString(raw);
        expect(state.completedLessons, isEmpty, reason: '$raw');
        expect(state.exercises, isEmpty, reason: '$raw');
        expect(state.lastLessonId, isNull, reason: '$raw');
      }
    });

    test('ignora entradas inválidas y corrige conteos imposibles', () {
      final state = ProgressState.fromJsonString(
        '{"lessons": ["a", 5, null], "exercises": {"e1": {"a": 2, "c": 9}, "e2": "mal", "e3": {"a": -1, "c": -4}}}',
      );
      expect(state.completedLessons, {'a'});
      expect(state.exercises['e1']?.attempts, 2);
      expect(state.exercises['e1']?.correctAnswers, 2);
      expect(state.exercises['e2']?.attempts, 0);
      expect(state.exercises['e3']?.attempts, 0);
    });
  });

  group('métricas de la unidad', () {
    test('progreso vacío', () {
      final p = _compute(const ProgressState());
      expect(p.lessonsTotal, 6);
      expect(p.exercisesTotal, AcademyCatalog.exercises.length);
      expect(p.fraction, 0);
      expect(p.accuracy, isNull);
      expect(p.hasStarted, isFalse);
      expect(p.isComplete, isFalse);
    });

    test('la mitad de las lecciones aporta un 25 % de la unidad', () {
      var state = const ProgressState();
      for (final lesson in AcademyCatalog.unit.lessons.take(3)) {
        state = state.withLessonCompleted(lesson.id);
      }
      final p = _compute(state);
      expect(p.lessonsCompleted, 3);
      expect(p.fraction, closeTo(0.25, 1e-9));
      expect(p.hasStarted, isTrue);
    });

    test('aciertos = respuestas correctas entre respuestas enviadas', () {
      final state = const ProgressState()
          .withAnswer('u1-l1-e1', correct: true)
          .withAnswer('u1-l1-e2', correct: false);
      final p = _compute(state);
      expect(p.answersTotal, 2);
      expect(p.answersCorrect, 1);
      expect(p.accuracy, 0.5);
      expect(p.exercisesSolved, 1);
    });

    test('unidad completa', () {
      final p = _compute(_allExercisesSolved(_allLessonsDone()));
      expect(p.fraction, 1);
      expect(p.isComplete, isTrue);
    });

    test('ignora ejercicios que no son de la unidad', () {
      final p = _compute(const ProgressState().withAnswer('otra-unidad-e1', correct: true));
      expect(p.exercisesSolved, 0);
      expect(p.answersTotal, 0);
    });
  });

  group('continuación automática', () {
    test('sin progreso empieza en la lección 1', () {
      final t = _target(const ProgressState());
      expect(t?.kind, ContinueKind.lesson);
      expect(t?.lesson.id, 'u1-l1');
    });

    test('retoma la última lección abierta si no está completada', () {
      final t = _target(const ProgressState().withLastLesson('u1-l3'));
      expect(t?.lesson.id, 'u1-l3');
    });

    test('si la última abierta ya está completada, va a la primera pendiente', () {
      final state = const ProgressState().withLessonCompleted('u1-l1').withLastLesson('u1-l1');
      expect(_target(state)?.lesson.id, 'u1-l2');
    });

    test('con todas las lecciones completas recomienda practicar', () {
      final t = _target(_allLessonsDone());
      expect(t?.kind, ContinueKind.practice);
      expect(t?.lesson.id, 'u1-l1');
    });

    test('la práctica pendiente apunta a la primera lección con ejercicios sin resolver', () {
      var state = _allLessonsDone();
      for (final exercise in AcademyCatalog.exercisesFor('u1-l1')) {
        state = state.withAnswer(exercise.id, correct: true);
      }
      final t = _target(state);
      expect(t?.kind, ContinueKind.practice);
      expect(t?.lesson.id, 'u1-l2');
    });

    test('sin nada pendiente devuelve null', () {
      expect(_target(_allExercisesSolved(_allLessonsDone())), isNull);
    });
  });
}
