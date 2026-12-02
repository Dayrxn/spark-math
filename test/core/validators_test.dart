import 'package:flutter_test/flutter_test.dart';

import 'package:dayronxd/core/utils/validators.dart';

void main() {
  group('Validators.email', () {
    test('rechaza vacío y formatos inválidos', () {
      expect(Validators.email(''), isNotNull);
      expect(Validators.email(null), isNotNull);
      expect(Validators.email('sin-arroba'), isNotNull);
      expect(Validators.email('a@b'), isNotNull);
    });

    test('acepta correos válidos', () {
      expect(Validators.email('estudiante@colegio.edu'), isNull);
      expect(Validators.email('  a@b.co  '), isNull);
    });
  });

  group('Validators.password', () {
    test('exige longitud, letra y número', () {
      expect(Validators.password('corta1'), isNotNull);
      expect(Validators.password('12345678'), isNotNull);
      expect(Validators.password('soloLetras'), isNotNull);
      expect(Validators.password('Segura123'), isNull);
    });
  });

  group('Validators.confirmPassword', () {
    test('detecta diferencias', () {
      expect(Validators.confirmPassword('abc12345', 'abc12346'), isNotNull);
      expect(Validators.confirmPassword('abc12345', 'abc12345'), isNull);
    });
  });

  group('Validators.displayName', () {
    test('valida longitud', () {
      expect(Validators.displayName(''), isNotNull);
      expect(Validators.displayName('A'), isNotNull);
      expect(Validators.displayName('Dayron'), isNull);
      expect(Validators.displayName('x' * 41), isNotNull);
    });
  });
}