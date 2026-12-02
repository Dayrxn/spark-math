import 'package:flutter_test/flutter_test.dart';

import 'package:dayronxd/features/lab/domain/curve_spec.dart';

void main() {
  group('formatNumber', () {
    test('quita ceros sobrantes y usa el menos tipográfico', () {
      expect(formatNumber(2), '2');
      expect(formatNumber(10), '10');
      expect(formatNumber(100), '100');
      expect(formatNumber(0.5), '0.5');
      expect(formatNumber(-3.5), '−3.5');
      expect(formatNumber(1.25), '1.25');
    });

    test('nunca muestra -0', () {
      expect(formatNumber(0), '0');
      expect(formatNumber(-0.001), '0');
    });
  });

  group('BaseFunction', () {
    test('evalúa cada función base', () {
      expect(BaseFunction.linear.eval(3), 3);
      expect(BaseFunction.quadratic.eval(-3), 9);
      expect(BaseFunction.absolute.eval(-4), 4);
      expect(BaseFunction.cubic.eval(-2), -8);
      expect(BaseFunction.squareRoot.eval(9), 3);
      expect(BaseFunction.reciprocal.eval(4), 0.25);
    });

    test('devuelve NaN fuera del dominio', () {
      expect(BaseFunction.squareRoot.eval(-1).isNaN, isTrue);
      expect(BaseFunction.reciprocal.eval(0).isNaN, isTrue);
    });
  });

  group('CurveSpec.eval', () {
    test('rectas y parábolas', () {
      expect(const CurveSpec.linear(2, -3).eval(5), 7);
      expect(const CurveSpec.vertex(2, 3, 1).eval(4), 3);
      expect(const CurveSpec.vertex(1, 0, -4).eval(0), -4);
    });

    test('transformación general a·f(b(x − c)) + d', () {
      const spec = CurveSpec(base: BaseFunction.quadratic, a: 3, b: 2, c: 1, d: -1);
      // b(x − c) = 2 · (2 − 1) = 2; f = 4; a · 4 + d = 11
      expect(spec.eval(2), 11);
    });

    test('un punto (x, y) pasa a (x/b + c, a·y + d)', () {
      // f(x) = x³ con (2, 8); en y = 3 f(2(x − 1)) + 1 el punto pasa a (2/2 + 1, 3·8 + 1) = (2, 25)
      const spec = CurveSpec(base: BaseFunction.cubic, a: 3, b: 2, c: 1, d: 1);
      expect(spec.eval(2), 25);
    });
  });

  group('CurveSpec.equation', () {
    test('rectas', () {
      expect(const CurveSpec.linear(2, -3).equation, 'y = 2x − 3');
      expect(const CurveSpec.linear(-1, 0).equation, 'y = −x');
      expect(const CurveSpec.linear(0.5, 1).equation, 'y = 0.5x + 1');
      expect(const CurveSpec.linear(1, 0).equation, 'y = x');
      expect(const CurveSpec.linear(0, 4).equation, 'y = 4');
    });

    test('parábolas en forma vértice', () {
      expect(const CurveSpec.vertex(2, 3, 1).equation, 'y = 2(x − 3)² + 1');
      expect(const CurveSpec.vertex(-1, -1, 5).equation, 'y = −(x + 1)² + 5');
      expect(const CurveSpec.vertex(1, 0, 0).equation, 'y = x²');
    });

    test('otras funciones base', () {
      expect(const CurveSpec(base: BaseFunction.absolute, c: 3).equation, 'y = |x − 3|');
      expect(
        const CurveSpec(base: BaseFunction.squareRoot, a: 2, c: 1, d: -4).equation,
        'y = 2√(x − 1) − 4',
      );
      expect(const CurveSpec(base: BaseFunction.reciprocal, c: 2).equation, 'y = 1/(x − 2)');
      expect(const CurveSpec(base: BaseFunction.cubic, a: -2, d: 3).equation, 'y = −2x³ + 3');
    });

    test('con estiramiento horizontal', () {
      expect(const CurveSpec(base: BaseFunction.quadratic, b: 2).equation, 'y = (2x)²');
    });
  });

  group('análisis', () {
    test('cortes con el eje x de rectas', () {
      expect(const CurveSpec.linear(2, -6).realRoots, [3]);
      expect(const CurveSpec.linear(0, 1).realRoots, isEmpty);
    });

    test('cortes con el eje x de parábolas', () {
      expect(const CurveSpec.vertex(1, 0, -4).realRoots, [-2, 2]);
      expect(const CurveSpec.vertex(2, 1, -8).realRoots, [-1, 3]);
      expect(const CurveSpec.vertex(1, 2, 0).realRoots, [2]);
      expect(const CurveSpec.vertex(1, 0, 4).realRoots, isEmpty);
    });

    test('corte con el eje y', () {
      expect(const CurveSpec.linear(2, -3).yIntercept, -3);
      expect(const CurveSpec(base: BaseFunction.reciprocal).yIntercept, isNull);
    });
  });

  group('standardForm', () {
    test('desarrolla la forma vértice', () {
      expect(standardForm(1, 2, -1), 'y = x² − 4x + 3');
      expect(standardForm(2, 1, -8), 'y = 2x² − 4x − 6');
      expect(standardForm(-1, 0, 4), 'y = −x² + 4');
      expect(standardForm(0.5, 2, 1), 'y = 0.5x² − 2x + 3');
      expect(standardForm(1, 0, 0), 'y = x²');
    });

    test('con a = 0 es una recta horizontal', () {
      expect(standardForm(0, 3, 5), 'y = 5');
    });
  });
}
