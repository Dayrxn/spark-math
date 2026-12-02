import 'dart:math' as math;

/// Formatea un número para mostrarlo: máximo 2 decimales, sin ceros sobrantes
/// y con el signo menos tipográfico (−).
String formatNumber(double value) {
  var rounded = (value * 100).round() / 100;
  if (rounded == 0) rounded = 0; // evita "-0"
  var text = rounded.toStringAsFixed(2).replaceFirst(RegExp(r'\.?0+$'), '');
  if (text.isEmpty) text = '0';
  return text.startsWith('-') ? '−${text.substring(1)}' : text;
}

/// Un punto destacado en el plano (coordenadas matemáticas).
class GraphPoint {
  const GraphPoint(this.x, this.y, {this.label});

  final double x;
  final double y;
  final String? label;
}

/// Funciones base f(x) sobre las que se aplican transformaciones.
enum BaseFunction {
  linear('x', 'Lineal'),
  quadratic('x²', 'Cuadrática'),
  absolute('|x|', 'Valor absoluto'),
  cubic('x³', 'Cúbica'),
  squareRoot('√x', 'Raíz cuadrada'),
  reciprocal('1/x', 'Recíproca');

  const BaseFunction(this.symbol, this.label);

  final String symbol;
  final String label;

  /// Evalúa f(x). Devuelve NaN donde f no está definida.
  double eval(double x) => switch (this) {
        BaseFunction.linear => x,
        BaseFunction.quadratic => x * x,
        BaseFunction.absolute => x.abs(),
        BaseFunction.cubic => x * x * x,
        BaseFunction.squareRoot => x < 0 ? double.nan : math.sqrt(x),
        BaseFunction.reciprocal => x == 0 ? double.nan : 1 / x,
      };
}

/// La curva  y = a · f( b (x − c) ) + d.
/// Con base lineal es y = m x + n; con base cuadrática es la forma vértice.
class CurveSpec {
  const CurveSpec({
    this.base = BaseFunction.linear,
    this.a = 1,
    this.b = 1,
    this.c = 0,
    this.d = 0,
  });

  /// Recta y = pendiente · x + ordenada.
  const CurveSpec.linear(double slope, double intercept)
      : base = BaseFunction.linear,
        a = slope,
        b = 1,
        c = 0,
        d = intercept;

  /// Parábola en forma vértice y = coef (x − h)² + k.
  const CurveSpec.vertex(double coef, double h, double k)
      : base = BaseFunction.quadratic,
        a = coef,
        b = 1,
        c = h,
        d = k;

  final BaseFunction base;
  final double a;
  final double b;
  final double c;
  final double d;

  double eval(double x) => a * base.eval(b * (x - c)) + d;

  CurveSpec copyWith({BaseFunction? base, double? a, double? b, double? c, double? d}) {
    return CurveSpec(
      base: base ?? this.base,
      a: a ?? this.a,
      b: b ?? this.b,
      c: c ?? this.c,
      d: d ?? this.d,
    );
  }

  // ---- Texto de la ecuación ----

  bool get _simpleInner => b == 1 && c == 0;

  String get _inner {
    if (b == 1 && c == 0) return 'x';
    final shift = c == 0 ? '' : (c > 0 ? ' − ${formatNumber(c)}' : ' + ${formatNumber(-c)}');
    if (b == 1) return 'x$shift';
    final coef = b == -1 ? '−' : formatNumber(b);
    return c == 0 ? '${coef}x' : '$coef(x$shift)';
  }

  String get _wrapped => _simpleInner ? 'x' : '($_inner)';

  /// Ecuación legible, por ejemplo "y = 2(x − 3)² + 1".
  String get equation {
    if (a == 0) return 'y = ${formatNumber(d)}';

    final String body;
    if (base == BaseFunction.reciprocal) {
      final numerator = a == 1 ? '1' : (a == -1 ? '−1' : formatNumber(a));
      body = '$numerator/${_simpleInner ? 'x' : _wrapped}';
    } else {
      final prefix = a == 1 ? '' : (a == -1 ? '−' : formatNumber(a));
      final core = switch (base) {
        BaseFunction.linear => _wrapped,
        BaseFunction.quadratic => '$_wrapped²',
        BaseFunction.cubic => '$_wrapped³',
        BaseFunction.absolute => '|$_inner|',
        BaseFunction.squareRoot => _simpleInner ? '√x' : '√($_inner)',
        BaseFunction.reciprocal => '',
      };
      body = '$prefix$core';
    }

    final tail = d == 0 ? '' : (d > 0 ? ' + ${formatNumber(d)}' : ' − ${formatNumber(-d)}');
    return 'y = $body$tail';
  }

  // ---- Análisis ----

  /// Corte con el eje y, o null si no está definido.
  double? get yIntercept {
    final y = eval(0);
    return y.isFinite ? y : null;
  }

  /// Cortes con el eje x para las familias lineal y cuadrática (ordenados).
  /// Para otras bases devuelve una lista vacía.
  List<double> get realRoots {
    switch (base) {
      case BaseFunction.linear:
        final slope = a * b;
        if (slope == 0) return const [];
        return [c - d / slope];
      case BaseFunction.quadratic:
        final coef = a * b * b;
        if (coef == 0) return const [];
        final ratio = -d / coef;
        if (ratio < 0) return const [];
        if (ratio == 0) return [c];
        final root = math.sqrt(ratio);
        return [c - root, c + root];
      case BaseFunction.absolute:
      case BaseFunction.cubic:
      case BaseFunction.squareRoot:
      case BaseFunction.reciprocal:
        return const [];
    }
  }
}

/// Forma general y = ax² + bx + c de la parábola y = a(x − h)² + k.
String standardForm(double a, double h, double k) {
  if (a == 0) return 'y = ${formatNumber(k)}';
  final bCoef = -2 * a * h;
  final cCoef = a * h * h + k;
  final aText = a == 1 ? '' : (a == -1 ? '−' : formatNumber(a));
  final buffer = StringBuffer('y = ${aText}x²');

  void term(double value, String suffix) {
    if (formatNumber(value) == '0') return;
    final magnitude = value.abs();
    final coef = (magnitude == 1 && suffix.isNotEmpty) ? '' : formatNumber(magnitude);
    buffer.write(value > 0 ? ' + ' : ' − ');
    buffer.write('$coef$suffix');
  }

  term(bCoef, 'x');
  term(cCoef, '');
  return buffer.toString();
}
