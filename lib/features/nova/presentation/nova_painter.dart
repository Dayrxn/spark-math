import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import 'package:dayronxd/core/theme/app_colors.dart';
import 'package:dayronxd/features/nova/domain/nova_mood.dart';

/// Dibujo provisional de NOVA con CustomPainter.
/// Se puede reemplazar por ilustraciones finales sin tocar el resto de la app
/// (solo cambia `NovaWidget`).
class NovaPainter extends CustomPainter {
  NovaPainter({required this.mood, required this.animation})
      : super(repaint: animation);

  final NovaMood mood;
  final Animation<double> animation;

  static const _plate = Color(0xFF06142B);

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.shortestSide;
    final t = animation.value;
    final bob = math.sin(t * 2 * math.pi) * s * 0.025;

    canvas.save();
    canvas.translate((size.width - s) / 2, (size.height - s) / 2 + bob);

    _drawGlow(canvas, s);
    _drawFins(canvas, s);
    _drawAntenna(canvas, s, t);
    _drawBody(canvas, s);
    _drawFace(canvas, s, t);
    _drawDecorations(canvas, s, t);

    canvas.restore();
  }

  void _drawGlow(Canvas canvas, double s) {
    final center = Offset(s * .5, s * .58);
    canvas.drawCircle(
      center,
      s * .46,
      Paint()
        ..shader = RadialGradient(
          colors: [AppColors.primary.withValues(alpha: .28), Colors.transparent],
        ).createShader(Rect.fromCircle(center: center, radius: s * .46)),
    );
  }

  void _drawFins(Canvas canvas, double s) {
    final paint = Paint()..color = AppColors.accent;
    canvas.drawOval(Rect.fromCenter(center: Offset(s * .17, s * .60), width: s * .14, height: s * .24), paint);
    canvas.drawOval(Rect.fromCenter(center: Offset(s * .83, s * .60), width: s * .14, height: s * .24), paint);
  }

  void _drawAntenna(Canvas canvas, double s, double t) {
    canvas.drawLine(
      Offset(s * .5, s * .32),
      Offset(s * .5, s * .17),
      Paint()
        ..color = AppColors.textSecondary
        ..strokeWidth = s * .025
        ..strokeCap = StrokeCap.round,
    );
    final pulse = 0.5 + 0.5 * math.sin(t * 4 * math.pi);
    final tip = Offset(s * .5, s * .15);
    canvas.drawCircle(tip, s * .07 * (1 + .25 * pulse), Paint()..color = AppColors.warning.withValues(alpha: .25));
    canvas.drawCircle(tip, s * .035, Paint()..color = AppColors.warning);
  }

  void _drawBody(Canvas canvas, double s) {
    final rect = Rect.fromCenter(center: Offset(s * .5, s * .60), width: s * .62, height: s * .52);
    final body = RRect.fromRectAndRadius(rect, Radius.circular(s * .24));
    canvas.drawRRect(
      body,
      Paint()..shader = AppColors.primaryGradient.createShader(rect),
    );
    canvas.drawRRect(
      body,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = s * .012
        ..color = Colors.white.withValues(alpha: .35),
    );
    final plate = RRect.fromRectAndRadius(
      Rect.fromCenter(center: Offset(s * .5, s * .58), width: s * .48, height: s * .30),
      Radius.circular(s * .12),
    );
    canvas.drawRRect(plate, Paint()..color = _plate);
  }

  void _drawFace(Canvas canvas, double s, double t) {
    final stroke = Paint()
      ..color = AppColors.primary
      ..style = PaintingStyle.stroke
      ..strokeWidth = s * .022
      ..strokeCap = StrokeCap.round;
    final fill = Paint()..color = AppColors.primary;
    final r = s * .042;
    final cy = s * .555;
    final eyes = [Offset(s * .40, cy), Offset(s * .60, cy)];

    // Parpadeo: breve cierre cerca del final de cada ciclo.
    final blinkDistance = (t - 0.93).abs();
    final blink = blinkDistance < 0.03 ? 1 - blinkDistance / 0.03 : 0.0;
    final eyeScale = 1 - 0.9 * blink;

    switch (mood) {
      case NovaMood.joy:
      case NovaMood.celebration:
      case NovaMood.levelUp:
      case NovaMood.achievement:
        for (final c in eyes) {
          canvas.drawArc(Rect.fromCenter(center: c, width: r * 2.2, height: r * 2.2), math.pi, math.pi, false, stroke);
        }
      case NovaMood.rest:
        for (final c in eyes) {
          canvas.drawArc(Rect.fromCenter(center: c.translate(0, -r * .4), width: r * 2.2, height: r * 2.2), 0, math.pi, false, stroke);
        }
      case NovaMood.surprise:
        for (final c in eyes) {
          canvas.drawCircle(c, r * 1.35, fill);
          canvas.drawCircle(c, r * .5, Paint()..color = _plate);
        }
      case NovaMood.confusion:
        canvas.drawCircle(eyes[0], r * 1.2, fill);
        canvas.drawCircle(eyes[1], r * .8, fill);
        canvas.drawLine(
          Offset(eyes[1].dx - r, eyes[1].dy - r * 1.9),
          Offset(eyes[1].dx + r, eyes[1].dy - r * 2.4),
          stroke,
        );
      case NovaMood.welcome:
      case NovaMood.curiosity:
      case NovaMood.focus:
      case NovaMood.hint:
      case NovaMood.encouragement:
      case NovaMood.streakRisk:
        final glance = (mood == NovaMood.curiosity || mood == NovaMood.hint) ? 0.35 : 0.0;
        for (final c in eyes) {
          canvas.save();
          canvas.translate(c.dx, c.dy);
          canvas.scale(1, eyeScale);
          canvas.drawCircle(Offset.zero, r * 1.1, fill);
          canvas.drawCircle(
            Offset(-r * .3 + r * glance, -r * .3 - r * glance),
            r * .32,
            Paint()..color = Colors.white,
          );
          canvas.restore();
        }
        if (mood == NovaMood.focus) {
          canvas.drawLine(Offset(eyes[0].dx - r, eyes[0].dy - r * 1.9), Offset(eyes[0].dx + r, eyes[0].dy - r * 1.4), stroke);
          canvas.drawLine(Offset(eyes[1].dx - r, eyes[1].dy - r * 1.4), Offset(eyes[1].dx + r, eyes[1].dy - r * 1.9), stroke);
        }
    }

    _drawMouth(canvas, s, stroke);

    if (mood == NovaMood.joy ||
        mood == NovaMood.celebration ||
        mood == NovaMood.welcome ||
        mood == NovaMood.encouragement) {
      final cheek = Paint()..color = AppColors.accent.withValues(alpha: .4);
      canvas.drawCircle(Offset(s * .33, s * .63), s * .025, cheek);
      canvas.drawCircle(Offset(s * .67, s * .63), s * .025, cheek);
    }
  }

  void _drawMouth(Canvas canvas, double s, Paint stroke) {
    switch (mood) {
      case NovaMood.celebration:
      case NovaMood.levelUp:
      case NovaMood.achievement:
        canvas.drawArc(
          Rect.fromCenter(center: Offset(s * .5, s * .635), width: s * .16, height: s * .12),
          0, math.pi, true, Paint()..color = AppColors.success,
        );
      case NovaMood.surprise:
        canvas.drawCircle(Offset(s * .5, s * .655), s * .025, stroke);
      case NovaMood.focus:
      case NovaMood.rest:
        canvas.drawLine(Offset(s * .46, s * .65), Offset(s * .54, s * .65), stroke);
      case NovaMood.confusion:
        final path = Path()
          ..moveTo(s * .45, s * .65)
          ..quadraticBezierTo(s * .475, s * .625, s * .5, s * .65)
          ..quadraticBezierTo(s * .525, s * .675, s * .55, s * .65);
        canvas.drawPath(path, stroke);
      case NovaMood.streakRisk:
        canvas.drawArc(
          Rect.fromCenter(center: Offset(s * .5, s * .675), width: s * .12, height: s * .08),
          math.pi * 1.15, math.pi * .7, false, stroke,
        );
      case NovaMood.welcome:
      case NovaMood.curiosity:
      case NovaMood.joy:
      case NovaMood.hint:
      case NovaMood.encouragement:
        canvas.drawArc(
          Rect.fromCenter(center: Offset(s * .5, s * .625), width: s * .12, height: s * .08),
          math.pi * .15, math.pi * .7, false, stroke,
        );
    }
  }

  void _drawDecorations(Canvas canvas, double s, double t) {
    switch (mood) {
      case NovaMood.celebration:
      case NovaMood.achievement:
      case NovaMood.levelUp:
        const colors = [AppColors.warning, AppColors.success, AppColors.accent, AppColors.primary];
        for (var i = 0; i < 8; i++) {
          final angle = t * 2 * math.pi + i * math.pi / 4;
          final pulse = 0.5 + 0.5 * math.sin(t * 6 * math.pi + i);
          canvas.drawCircle(
            Offset(s * .5 + math.cos(angle) * s * .47, s * .55 + math.sin(angle) * s * .42),
            s * (.012 + .014 * pulse),
            Paint()..color = colors[i % colors.length],
          );
        }
        if (mood == NovaMood.levelUp) {
          canvas.drawCircle(
            Offset(s * .5, s * .58),
            s * (.38 + .12 * t),
            Paint()
              ..style = PaintingStyle.stroke
              ..strokeWidth = s * .01
              ..color = AppColors.success.withValues(alpha: 1 - t),
          );
        }
      case NovaMood.hint:
        final glow = Offset(s * .84, s * .2);
        canvas.drawCircle(glow, s * .06, Paint()..color = AppColors.warning.withValues(alpha: .3));
        canvas.drawCircle(glow, s * .03, Paint()..color = AppColors.warning);
      case NovaMood.streakRisk:
        canvas.drawCircle(Offset(s * .84, s * .2), s * .04, Paint()..color = AppColors.warning.withValues(alpha: .85));
      case NovaMood.welcome:
      case NovaMood.curiosity:
      case NovaMood.joy:
      case NovaMood.focus:
      case NovaMood.confusion:
      case NovaMood.encouragement:
      case NovaMood.rest:
      case NovaMood.surprise:
        break;
    }
  }

  @override
  bool shouldRepaint(covariant NovaPainter oldDelegate) => oldDelegate.mood != mood;
}