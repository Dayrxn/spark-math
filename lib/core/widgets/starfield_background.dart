import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import 'package:dayronxd/core/theme/app_colors.dart';

/// Fondo de SPARK MATH: un plano cartesiano en azul noche con una cuadrícula
/// tenue, ejes y curvas que se desplazan despacio.
/// (Conserva el nombre `StarfieldBackground` para no tocar las pantallas existentes.)
/// Respeta la opción del sistema "reducir animaciones".
class StarfieldBackground extends StatefulWidget {
  const StarfieldBackground({super.key, required this.child});

  final Widget child;

  @override
  State<StarfieldBackground> createState() => _StarfieldBackgroundState();
}

class _StarfieldBackgroundState extends State<StarfieldBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller =
      AnimationController(vsync: this, duration: const Duration(seconds: 40));

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.stop();
      _controller.value = 0.2;
    } else if (!_controller.isAnimating) {
      _controller.repeat();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: CustomPaint(
        painter: _BlueprintPainter(_controller),
        child: widget.child,
      ),
    );
  }
}

class _BlueprintPainter extends CustomPainter {
  _BlueprintPainter(this.animation) : super(repaint: animation);

  final Animation<double> animation;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas.drawRect(
      rect,
      Paint()
        ..shader = const RadialGradient(
          center: Alignment(-0.6, -1.0),
          radius: 1.4,
          colors: [Color(0xFF0A1F3F), AppColors.background],
        ).createShader(rect),
    );

    const unit = 56.0;
    final grid = Paint()
      ..color = const Color(0x0DFFFFFF)
      ..strokeWidth = 1;
    for (var x = 0.0; x <= size.width; x += unit) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), grid);
    }
    for (var y = 0.0; y <= size.height; y += unit) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), grid);
    }

    // Ejes con el origen en la zona inferior izquierda.
    final origin = Offset((size.width * 0.14 / unit).round() * unit,
        (size.height * 0.86 / unit).round() * unit);
    final axis = Paint()
      ..color = const Color(0x24C3CDDA)
      ..strokeWidth = 1.4;
    canvas.drawLine(Offset(0, origin.dy), Offset(size.width, origin.dy), axis);
    canvas.drawLine(Offset(origin.dx, 0), Offset(origin.dx, size.height), axis);

    final phase = animation.value * 2 * math.pi;
    _curve(canvas, size, origin, unit, (u) => 0.045 * u * u, const Color(0x1F38D6FF), 1.6);
    _curve(canvas, size, origin, unit, (u) => 2.2 * math.sin(u * 0.7 + phase) + 4.5, const Color(0x1A2F7BFF), 1.6);
    _curve(canvas, size, origin, unit, (u) => 0.55 * u - 1, const Color(0x14C3CDDA), 1.2);
  }

  void _curve(Canvas canvas, Size size, Offset origin, double unit,
      double Function(double) f, Color color, double width) {
    final path = Path();
    var started = false;
    for (var px = origin.dx; px <= size.width; px += 3) {
      final u = (px - origin.dx) / unit;
      final py = origin.dy - f(u) * unit;
      if (!started) {
        path.moveTo(px, py);
        started = true;
      } else {
        path.lineTo(px, py);
      }
    }
    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = width
        ..strokeCap = StrokeCap.round
        ..color = color,
    );
  }

  @override
  bool shouldRepaint(covariant _BlueprintPainter oldDelegate) => false;
}
