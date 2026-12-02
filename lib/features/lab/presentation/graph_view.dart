import 'package:material_ui/material_ui.dart';

import 'package:dayronxd/core/theme/app_colors.dart';
import 'package:dayronxd/core/theme/brand.dart';
import 'package:dayronxd/features/lab/domain/curve_spec.dart';

/// Colores por defecto de las curvas, en orden.
const defaultCurveColors = <Color>[AppColors.primary, Colors.white, AppColors.accent];

/// Plano cartesiano con una o varias curvas. Se usa en el explorador, en las
/// lecciones y en los ejercicios.
class GraphView extends StatelessWidget {
  const GraphView({
    super.key,
    required this.curves,
    this.colors = defaultCurveColors,
    this.halfRange = 10,
    this.points = const [],
    this.aspectRatio = 1,
  });

  final List<CurveSpec> curves;
  final List<Color> colors;

  /// Mitad del lado visible en unidades (10 muestra de −10 a 10).
  final double halfRange;
  final List<GraphPoint> points;
  final double aspectRatio;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Gráfica de ${curves.map((c) => c.equation).join(' y ')}',
      child: ExcludeSemantics(
        child: AspectRatio(
          aspectRatio: aspectRatio,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: AppColors.surface.withValues(alpha: 0.6),
                border: Border.all(color: Brand.hairline),
                borderRadius: BorderRadius.circular(16),
              ),
              child: CustomPaint(
                size: Size.infinite,
                painter: GraphPainter(
                  curves: curves,
                  colors: colors,
                  halfRange: halfRange,
                  points: points,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Separación de la cuadrícula según la escala.
({double minor, double major}) gridSteps(double halfRange) {
  if (halfRange <= 6) return (minor: 0.5, major: 1.0);
  if (halfRange <= 12) return (minor: 1.0, major: 2.0);
  return (minor: 2.0, major: 4.0);
}

class GraphPainter extends CustomPainter {
  GraphPainter({
    required this.curves,
    required this.colors,
    required this.halfRange,
    required this.points,
  });

  final List<CurveSpec> curves;
  final List<Color> colors;
  final double halfRange;
  final List<GraphPoint> points;

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.shortestSide / (2 * halfRange);
    final origin = Offset(size.width / 2, size.height / 2);
    final steps = gridSteps(halfRange);

    _drawGrid(canvas, size, origin, scale, steps);
    for (var i = 0; i < curves.length; i++) {
      _drawCurve(canvas, size, origin, scale, curves[i], colors[i % colors.length]);
    }
    for (final point in points) {
      _drawPoint(canvas, origin, scale, point);
    }
  }

  void _drawGrid(Canvas canvas, Size size, Offset origin, double scale,
      ({double minor, double major}) steps) {
    final minorPaint = Paint()
      ..color = const Color(0x0FFFFFFF)
      ..strokeWidth = 1;
    final majorPaint = Paint()
      ..color = const Color(0x1FFFFFFF)
      ..strokeWidth = 1;

    bool isMajor(double v) {
      final ratio = v / steps.major;
      return (ratio - ratio.round()).abs() < 1e-9;
    }

    final xMax = origin.dx / scale;
    final yMax = origin.dy / scale;

    for (var k = (-xMax / steps.minor).ceil(); k <= (xMax / steps.minor).floor(); k++) {
      final x = k * steps.minor;
      final px = origin.dx + x * scale;
      canvas.drawLine(Offset(px, 0), Offset(px, size.height), isMajor(x) ? majorPaint : minorPaint);
    }
    for (var k = (-yMax / steps.minor).ceil(); k <= (yMax / steps.minor).floor(); k++) {
      final y = k * steps.minor;
      final py = origin.dy - y * scale;
      canvas.drawLine(Offset(0, py), Offset(size.width, py), isMajor(y) ? majorPaint : minorPaint);
    }

    final axis = Paint()
      ..color = Brand.silver.withValues(alpha: 0.6)
      ..strokeWidth = 1.5;
    canvas.drawLine(Offset(0, origin.dy), Offset(size.width, origin.dy), axis);
    canvas.drawLine(Offset(origin.dx, 0), Offset(origin.dx, size.height), axis);

    // Números en las marcas principales.
    const style = TextStyle(color: AppColors.textSecondary, fontSize: 10);
    for (var k = (-xMax / steps.major).ceil(); k <= (xMax / steps.major).floor(); k++) {
      if (k == 0) continue;
      final value = k * steps.major;
      _text(canvas, formatNumber(value), style,
          Offset(origin.dx + value * scale, origin.dy + 4), centerX: true);
    }
    for (var k = (-yMax / steps.major).ceil(); k <= (yMax / steps.major).floor(); k++) {
      if (k == 0) continue;
      final value = k * steps.major;
      _text(canvas, formatNumber(value), style,
          Offset(origin.dx - 5, origin.dy - value * scale), alignRight: true, centerY: true);
    }
    const axisName = TextStyle(
        color: Brand.silver, fontSize: 12, fontStyle: FontStyle.italic);
    _text(canvas, 'x', axisName, Offset(size.width - 12, origin.dy - 18));
    _text(canvas, 'y', axisName, Offset(origin.dx + 6, 4));
  }

  void _text(Canvas canvas, String text, TextStyle style, Offset at,
      {bool centerX = false, bool centerY = false, bool alignRight = false}) {
    final painter = TextPainter(
      text: TextSpan(text: text, style: style),
      textDirection: TextDirection.ltr,
    )..layout();
    var dx = at.dx;
    var dy = at.dy;
    if (centerX) dx -= painter.width / 2;
    if (alignRight) dx -= painter.width;
    if (centerY) dy -= painter.height / 2;
    painter.paint(canvas, Offset(dx, dy));
  }

  void _drawCurve(Canvas canvas, Size size, Offset origin, double scale,
      CurveSpec spec, Color color) {
    final path = Path();
    var penDown = false;
    double? previousX;
    final limit = halfRange * 40;

    for (var px = 0.0; px <= size.width; px += 1) {
      final x = (px - origin.dx) / scale;
      final y = spec.eval(x);

      if (!y.isFinite || y.abs() > limit) {
        penDown = false;
        previousX = x;
        continue;
      }
      // La recíproca no es continua en su asíntota vertical x = c.
      if (spec.base == BaseFunction.reciprocal &&
          previousX != null &&
          (previousX - spec.c) * (x - spec.c) <= 0) {
        penDown = false;
      }

      final py = origin.dy - y * scale;
      if (!penDown) {
        path.moveTo(px, py);
        penDown = true;
      } else {
        path.lineTo(px, py);
      }
      previousX = x;
    }

    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 7
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..color = color.withValues(alpha: 0.16),
    );
    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.6
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..color = color,
    );
  }

  void _drawPoint(Canvas canvas, Offset origin, double scale, GraphPoint point) {
    final center = Offset(origin.dx + point.x * scale, origin.dy - point.y * scale);
    canvas.drawCircle(center, 5.5, Paint()..color = AppColors.primary);
    canvas.drawCircle(center, 3.4, Paint()..color = Colors.white);
    final label = point.label;
    if (label != null) {
      _text(
        canvas,
        label,
        const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600),
        center + const Offset(8, -20),
      );
    }
  }

  @override
  bool shouldRepaint(covariant GraphPainter oldDelegate) =>
      oldDelegate.curves != curves ||
      oldDelegate.colors != colors ||
      oldDelegate.halfRange != halfRange ||
      oldDelegate.points != points;
}
