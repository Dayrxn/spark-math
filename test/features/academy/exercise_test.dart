import 'package:flutter_test/flutter_test.dart';

import 'package:dayronxd/features/academy/data/academy_catalog.dart';
import 'package:dayronxd/features/academy/domain/exercise.dart';
import 'package:dayronxd/features/academy/domain/lesson.dart';

void main() {
  group('parseNumericInput', () {
    test('acepta enteros, decimales con punto o coma y signo menos tipográfico', () {
      expect(parseNumericInput('7'), 7);
      expect(parseNumericInput(' 7 '), 7);
      expect(parseNumericInput('2.5'), 2.5);
      expect(parseNumericInput('3,5'), 3.5);
      expect(parseNumericInput('-2'), -2);
      expect(parseNumericInput('−2'), -2);
    });

    test('acepta fracciones', () {
      expect(parseNumericInput('1/2'), 0.5);
      expect(parseNumericInput('1 / 4'), 0.25);
      expect(parseNumericInput('-3/4'), -0.75);
    });

    test('rechaza lo que no es un número', () {
      expect(parseNumericInput(''), isNull);
      expect(parseNumericInput('   '), isNull);
      expect(parseNumericInput('abc'), isNull);
      expect(parseNumericInput('1/0'), isNull);
      expect(parseNumericInput('1/2/3'), isNull);
      expect(parseNumericInput('Infinity'), isNull);
      expect(parseNumericInput('NaN'), isNull);
    });
  });

  group('validación', () {
    const numeric = NumericExercise(
      id: 'n',
      lessonId: 'l',
      prompt: 'p',
      explanation: 'e',
      hints: ['a', 'b'],
      answer: 10,
    );
    const choice = MultipleChoiceExercise(
      id: 'm',
      lessonId: 'l',
      prompt: 'p',
      explanation: 'e',
      hints: ['a', 'b'],
      options: ['x', 'y', 'z'],
      correctIndex: 1,
    );

    test('numérico: acepta formatos equivalentes y respeta la tolerancia', () {
      expect(numeric.isCorrect('10'), isTrue);
      expect(numeric.isCorrect('10,005'), isTrue);
      expect(numeric.isCorrect('20/2'), isTrue);
      expect(numeric.isCorrect('10.5'), isFalse);
      expect(numeric.isCorrect('diez'), isFalse);
      expect(numeric.isCorrect(''), isFalse);
    });

    test('selección múltiple', () {
      expect(choice.isCorrect(1), isTrue);
      expect(choice.isCorrect(0), isFalse);
      expect(choice.isCorrect(null), isFalse);
    });
  });

  group('banco de ejercicios', () {
    final bank = AcademyCatalog.exercises;
    final lessonIds = {for (final l in AcademyCatalog.unit.lessons) l.id};

    test('tiene al menos 30 ejercicios', () {
      expect(bank.length, greaterThanOrEqualTo(30));
    });

    test('los ids son únicos', () {
      expect({for (final e in bank) e.id}.length, bank.length);
    });

    test('cada ejercicio pertenece a una lección existente', () {
      for (final e in bank) {
        expect(lessonIds, contains(e.lessonId), reason: e.id);
      }
    });

    test('cada lección tiene al menos 5 ejercicios', () {
      for (final id in lessonIds) {
        expect(AcademyCatalog.exercisesFor(id).length, greaterThanOrEqualTo(5), reason: id);
      }
    });

    test('hay selección múltiple y respuestas numéricas', () {
      expect(bank.whereType<MultipleChoiceExercise>(), isNotEmpty);
      expect(bank.whereType<NumericExercise>(), isNotEmpty);
    });

    test('todos tienen enunciado, explicación y de 2 a 3 pistas progresivas', () {
      for (final e in bank) {
        expect(e.prompt.trim(), isNotEmpty, reason: e.id);
        expect(e.explanation.trim(), isNotEmpty, reason: e.id);
        expect(e.hints.length, inInclusiveRange(2, 3), reason: e.id);
        expect(e.difficulty, inInclusiveRange(1, 3), reason: e.id);
      }
    });

    test('selección múltiple: índice válido y opciones distintas', () {
      for (final e in bank.whereType<MultipleChoiceExercise>()) {
        expect(e.options.length, greaterThanOrEqualTo(3), reason: e.id);
        expect(e.correctIndex, inInclusiveRange(0, e.options.length - 1), reason: e.id);
        expect(e.options.toSet().length, e.options.length, reason: e.id);
      }
    });

    test('numéricos: la respuesta es finita y la propia respuesta se acepta', () {
      for (final e in bank.whereType<NumericExercise>()) {
        expect(e.answer.isFinite, isTrue, reason: e.id);
        expect(e.isCorrect(e.answer.toString()), isTrue, reason: e.id);
      }
    });
  });

  group('contenido de las lecciones', () {
    final lessons = AcademyCatalog.unit.lessons;

    test('hay 6 lecciones numeradas de 1 a 6 con ids únicos', () {
      expect(lessons.length, 6);
      expect([for (final l in lessons) l.number], [1, 2, 3, 4, 5, 6]);
      expect({for (final l in lessons) l.id}.length, 6);
    });

    test('cada lección tiene objetivos, ejemplos, errores frecuentes y resumen', () {
      for (final l in lessons) {
        expect(l.objectives.length, greaterThanOrEqualTo(2), reason: l.id);
        expect(l.blocks.whereType<ExampleBlock>(), isNotEmpty, reason: l.id);
        expect(l.blocks.whereType<PitfallBlock>(), isNotEmpty, reason: l.id);
        expect(l.summary, isNotEmpty, reason: l.id);
        expect(l.minutes, greaterThan(0), reason: l.id);
      }
    });

    test('las lecciones 1 a 5 incluyen fórmulas o definiciones destacadas', () {
      for (final l in lessons.take(5)) {
        expect(l.blocks.whereType<FormulaBlock>(), isNotEmpty, reason: l.id);
      }
    });

    test('las gráficas de las lecciones tienen curvas y pie de figura', () {
      for (final l in lessons) {
        for (final g in l.blocks.whereType<GraphBlock>()) {
          expect(g.curves, isNotEmpty, reason: l.id);
          expect(g.caption.trim(), isNotEmpty, reason: l.id);
        }
      }
    });

    test('navegación entre lecciones', () {
      expect(AcademyCatalog.nextLesson('u1-l1')?.id, 'u1-l2');
      expect(AcademyCatalog.nextLesson('u1-l6'), isNull);
      expect(AcademyCatalog.previousLesson('u1-l3')?.id, 'u1-l2');
      expect(AcademyCatalog.previousLesson('u1-l1'), isNull);
      expect(AcademyCatalog.lessonById('no-existe'), isNull);
    });
  });
}
