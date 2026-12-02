import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import 'package:dayronxd/core/theme/app_colors.dart';
import 'package:dayronxd/core/theme/brand.dart';
import 'package:dayronxd/features/lab/domain/curve_spec.dart';
import 'package:dayronxd/features/lab/presentation/graph_view.dart';
import 'package:dayronxd/features/mascot/domain/mascot_mood.dart';
import 'package:dayronxd/features/mascot/presentation/mascot_view.dart';

/// Parábola que se desplaza sola, con su ecuación en vivo. Es la imagen
/// de bienvenida: muestra desde el primer segundo de qué trata SPARK MATH.
class HeroGraph extends StatefulWidget {
  const HeroGraph({super.key});

  @override
  State<HeroGraph> createState() => _HeroGraphState();
}

class _HeroGraphState extends State<HeroGraph> with SingleTickerProviderStateMixin {
  late final AnimationController _controller =
      AnimationController(vsync: this, duration: const Duration(seconds: 14));

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.stop();
      _controller.value = 0.12;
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
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final h = 3.2 * math.sin(_controller.value * 2 * math.pi);
        final spec = CurveSpec.vertex(0.35, h, -3);
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                GraphView(
                  curves: [spec],
                  halfRange: 8,
                  points: [GraphPoint(h, -3)],
                  aspectRatio: 1.25,
                ),
                const Positioned(
                  right: -4,
                  bottom: -22,
                  child: MascotView(mood: MascotMood.curiosity, size: 116),
                ),
              ],
            ),
            const SizedBox(height: 30),
            Text(spec.equation, style: AppText.math(24, color: AppColors.primary)),
          ],
        );
      },
    );
  }
}
