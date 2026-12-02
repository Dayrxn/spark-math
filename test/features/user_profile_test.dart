import 'package:flutter_test/flutter_test.dart';

import 'package:dayronxd/features/profile/domain/user_profile.dart';

void main() {
  group('MathProgram / MathLevel', () {
    test('fromId reconoce los ids guardados', () {
      expect(MathProgram.fromId('aa'), MathProgram.aa);
      expect(MathProgram.fromId('ai'), MathProgram.ai);
      expect(MathLevel.fromId('sl'), MathLevel.sl);
      expect(MathLevel.fromId('hl'), MathLevel.hl);
    });

    test('fromId devuelve null con valores desconocidos', () {
      expect(MathProgram.fromId(null), isNull);
      expect(MathProgram.fromId('xx'), isNull);
      expect(MathLevel.fromId(''), isNull);
    });
  });

  group('DailyGoal', () {
    test('las opciones coinciden con las reglas de Firestore', () {
      expect(DailyGoal.options, [5, 10, 15, 20]);
    });

    test('cada opción tiene etiqueta', () {
      for (final minutes in DailyGoal.options) {
        expect(DailyGoal.label(minutes), isNot('Personalizado'));
      }
      expect(DailyGoal.label(7), 'Personalizado');
    });
  });
}