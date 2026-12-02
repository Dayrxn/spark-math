
import 'package:flutter_test/flutter_test.dart';

import 'package:dayronxd/features/academy/presentation/widgets/unit_mascot_message.dart';
import 'package:dayronxd/features/mascot/domain/mascot_mood.dart';
import 'package:dayronxd/features/mascot/presentation/mascot_model.dart';
import 'package:dayronxd/features/mascot/presentation/mascot_shapes.dart';
import 'package:dayronxd/features/nova/domain/nova_mood.dart';
import 'package:dayronxd/features/nova/presentation/nova_widget.dart';
import 'package:dayronxd/features/progress/domain/progress_metrics.dart';

void main() {
  group('parseSvgPath', () {
    test('interpreta líneas y cierre', () {
      final bounds = parseSvgPath('M 0 0 L 10 0 L 10 5 Z').getBounds();
      expect(bounds.width, 10);
      expect(bounds.height, 5);
    });

    test('interpreta curvas cúbicas y cuadráticas', () {
      final cubic = parseSvgPath('M 0 0 C 0 10 10 10 10 0').getBounds();
      expect(cubic.width, 10);
      final quad = parseSvgPath('M 0 0 Q 5 10 10 0').getBounds();
      expect(quad.width, 10);
    });

    test('números negativos y decimales', () {
      final bounds = parseSvgPath('M -2.5 1.25 L 3 4').getBounds();
      expect(bounds.left, -2.5);
      expect(bounds.top, 1.25);
      expect(bounds.right, 3);
    });
  });

  group('formas de la mascota', () {
    test('hay una definición para cada estado de ánimo', () {
      for (final mood in MascotMood.values) {
        final spec = MascotShapes.moods[mood];
        expect(spec, isNotNull, reason: mood.name);
        expect(spec!.left, isNotEmpty, reason: mood.name);
        expect(spec.right, isNotEmpty, reason: mood.name);
        expect(spec.face, isNotEmpty, reason: mood.name);
      }
      expect(MascotShapes.moods.length, MascotMood.values.length);
    });

    test('son los 12 estados pedidos', () {
      expect(
        MascotMood.values.map((m) => m.name).toSet(),
        {
          'idle', 'curiosity', 'thinking', 'happy', 'celebration', 'encouragement',
          'hint', 'confused', 'focus', 'sleep', 'surprise', 'achievement',
        },
      );
    });

    test('todas las formas caben en el lienzo de 0 a 100', () {
      final layers = [
        ...MascotShapes.base,
        for (final spec in MascotShapes.moods.values) ...[
          ...spec.face,
          ...spec.left,
          ...spec.right,
          ...spec.overlay,
        ],
      ];
      for (final layer in layers) {
        final b = layer.path.getBounds();
        expect(b.left, greaterThanOrEqualTo(-1));
        expect(b.top, greaterThanOrEqualTo(-1));
        expect(b.right, lessThanOrEqualTo(101));
        expect(b.bottom, lessThanOrEqualTo(101));
      }
    });

    test('todas las tintas usadas tienen color', () {
      final layers = [
        ...MascotShapes.base,
        for (final spec in MascotShapes.moods.values) ...[...spec.face, ...spec.left, ...spec.right, ...spec.overlay],
      ];
      for (final layer in layers) {
        expect(MascotShapes.inkColors[layer.ink], isNotNull, reason: layer.ink.name);
      }
    });

    test('la silueta tiene recorte y regiones definidas', () {
      expect(MascotShapes.silhouettes, isNotEmpty);
      expect(MascotShapes.furRegion, isNotEmpty);
      expect(MascotShapes.metalRegion, isNotEmpty);
    });
  });

  group('compatibilidad con NOVA', () {
    test('cada estado antiguo se traduce a un estado de la nueva mascota', () {
      for (final old in NovaMood.values) {
        expect(MascotMood.values, contains(mascotMoodFor(old)), reason: old.name);
      }
    });

    test('traducciones clave', () {
      expect(mascotMoodFor(NovaMood.welcome), MascotMood.idle);
      expect(mascotMoodFor(NovaMood.joy), MascotMood.happy);
      expect(mascotMoodFor(NovaMood.rest), MascotMood.sleep);
      expect(mascotMoodFor(NovaMood.confusion), MascotMood.confused);
      expect(mascotMoodFor(NovaMood.encouragement), MascotMood.encouragement);
    });
  });

  group('mensaje de la mascota según el progreso', () {
    UnitProgress progress({
      int lessons = 0,
      int solved = 0,
      int correct = 0,
      int answers = 0,
      int lessonsTotal = 6,
      int exercisesTotal = 36,
    }) =>
        UnitProgress(
          lessonsCompleted: lessons,
          lessonsTotal: lessonsTotal,
          exercisesSolved: solved,
          exercisesTotal: exercisesTotal,
          answersCorrect: correct,
          answersTotal: answers,
        );

    test('al empezar invita con curiosidad', () {
      expect(unitMascotMessage(progress()).mood, MascotMood.curiosity);
    });

    test('con buenos aciertos celebra', () {
      final r = unitMascotMessage(progress(lessons: 2, solved: 8, correct: 8, answers: 10));
      expect(r.mood, MascotMood.happy);
      expect(r.message, contains('80 %'));
    });

    test('con pocos aciertos anima sin criticar', () {
      final r = unitMascotMessage(progress(lessons: 1, solved: 2, correct: 3, answers: 10));
      expect(r.mood, MascotMood.encouragement);
    });

    test('al completar la unidad celebra el logro', () {
      final r = unitMascotMessage(
        progress(lessons: 6, solved: 36, correct: 40, answers: 50),
      );
      expect(r.mood, MascotMood.achievement);
    });
  });
}
