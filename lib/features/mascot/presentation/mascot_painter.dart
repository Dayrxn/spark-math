import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import 'package:dayronxd/features/mascot/domain/mascot_mood.dart';
import 'package:dayronxd/features/mascot/presentation/mascot_model.dart';
import 'package:dayronxd/features/mascot/presentation/mascot_shapes.dart';

/// Dibuja a Vector, el gatito ciborg, a partir de las formas de MascotShapes.
class MascotPainter extends CustomPainter {
  MascotPainter({required this.mood, required this.animation})
      : super(repaint: animation);

  final MascotMood mood;
  final Animation<double> animation;

  static final Path _furRegion = parseSvgPath(MascotShapes.furRegion);
  static final Path _metalRegion = parseSvgPath(MascotShapes.metalRegion);
  static final Path _silhouette = _buildSilhouette();

  static Path _buildSilhouette() {
    var result = parseSvgPath(MascotShapes.silhouettes.first);
    for (final d in MascotShapes.silhouettes.skip(1)) {
      result = Path.combine(PathOperation.union, result, parseSvgPath(d));
    }
    return result;
  }

  @override
  void paint(Canvas canvas, Size size) {
    final spec = MascotShapes.moods[mood]!;
    final side = size.shortestSide;
    final t = animation.value;

    final bob = math.sin(t * 2 * math.pi) * side * 0.012;
    final pulse = 0.65 + 0.35 * (0.5 + 0.5 * math.sin(t * 4 * math.pi));
    final blinkDistance = (t - 0.93).abs();
    final blink = (spec.blinks && blinkDistance < 0.025)
        ? 1 - blinkDistance / 0.025
        : 0.0;

    canvas.save();
    canvas.translate((size.width - side) / 2, (size.height - side) / 2 + bob);
    canvas.scale(side / 100);

    // Resplandor suave detrás del personaje.
    const glowCenter = Offset(50, 62);
    canvas.drawCircle(
      glowCenter,
      46,
      Paint()
        ..shader = const RadialGradient(
          colors: [Color(0x3038D6FF), Color(0x0038D6FF)],
        ).createShader(Rect.fromCircle(center: glowCenter, radius: 46)),
    );

    if (spec.tilt != 0) {
      canvas.translate(50, 100);
      canvas.rotate(spec.tilt * math.pi / 180);
      canvas.translate(-50, -100);
    }

    for (final layer in MascotShapes.base) {
      _drawLayer(canvas, layer, pulse);
    }
    for (final layer in spec.face) {
      _drawLayer(canvas, layer, pulse);
    }
    _drawEye(canvas, spec.left, 1 - 0.9 * blink, pulse);
    _drawEye(canvas, spec.right, 1 - 0.9 * blink, pulse);
    for (final layer in spec.overlay) {
      _drawLayer(canvas, layer, pulse);
    }

    canvas.restore();
  }

  void _drawEye(Canvas canvas, List<MascotLayer> layers, double scaleY, double pulse) {
    canvas.save();
    canvas.translate(0, MascotShapes.eyeY);
    canvas.scale(1, scaleY);
    canvas.translate(0, -MascotShapes.eyeY);
    for (final layer in layers) {
      _drawLayer(canvas, layer, pulse);
    }
    canvas.restore();
  }

  void _drawLayer(Canvas canvas, MascotLayer layer, double pulse) {
    final base = MascotShapes.inkColors[layer.ink]!;
    final paint = Paint()
      ..isAntiAlias = true
      ..color = layer.pulse ? base.withValues(alpha: base.a * pulse) : base;

    final width = layer.width;
    if (width != null) {
      paint
        ..style = PaintingStyle.stroke
        ..strokeWidth = width
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round;
    }

    final clipPath = switch (layer.clip) {
      MascotClip.none => null,
      MascotClip.fur => _furRegion,
      MascotClip.metal => _metalRegion,
      MascotClip.sil => _silhouette,
    };

    if (clipPath != null) {
      canvas.save();
      canvas.clipPath(clipPath);
    }
    canvas.drawPath(layer.path, paint);
    if (clipPath != null) canvas.restore();
  }

  @override
  bool shouldRepaint(covariant MascotPainter oldDelegate) =>
      oldDelegate.mood != mood;
}
