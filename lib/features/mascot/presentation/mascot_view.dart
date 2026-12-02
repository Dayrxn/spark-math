import 'package:material_ui/material_ui.dart';

import 'package:dayronxd/core/theme/app_colors.dart';
import 'package:dayronxd/features/mascot/domain/mascot_mood.dart';
import 'package:dayronxd/features/mascot/presentation/mascot_painter.dart';

/// Vector, la mascota. Se anima suavemente (flotar, parpadear, circuitos que laten)
/// y respeta la opción del sistema "reducir animaciones".
class MascotView extends StatefulWidget {
  const MascotView({super.key, this.mood = MascotMood.idle, this.size = 160});

  final MascotMood mood;
  final double size;

  @override
  State<MascotView> createState() => _MascotViewState();
}

class _MascotViewState extends State<MascotView>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller =
      AnimationController(vsync: this, duration: const Duration(seconds: 5));

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.stop();
      _controller.value = 0;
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
    return Semantics(
      label: '${MascotInfo.name}, ${widget.mood.label}',
      child: ExcludeSemantics(
        child: RepaintBoundary(
          child: SizedBox(
            width: widget.size,
            height: widget.size,
            child: CustomPaint(
              painter: MascotPainter(mood: widget.mood, animation: _controller),
            ),
          ),
        ),
      ),
    );
  }
}

/// Vector con un mensaje. Se usa cuando la mascota orienta o reacciona.
class MascotBubble extends StatelessWidget {
  const MascotBubble({
    super.key,
    required this.message,
    this.mood = MascotMood.idle,
    this.size = 96,
  });

  final String message;
  final MascotMood mood;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        MascotView(mood: mood, size: size),
        const SizedBox(width: 6),
        Expanded(
          child: Container(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
            decoration: const BoxDecoration(
              border: Border(left: BorderSide(color: AppColors.primary, width: 2)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  MascotInfo.name.toUpperCase(),
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontSize: 11,
                    letterSpacing: 2.4,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(message, style: const TextStyle(height: 1.45, fontSize: 15)),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
