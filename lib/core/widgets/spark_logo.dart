import 'package:material_ui/material_ui.dart';

import 'package:dayronxd/core/theme/app_colors.dart';

class SparkLogo extends StatelessWidget {
  const SparkLogo({super.key, this.fontSize = 34, this.showSlogan = false});

  final double fontSize;
  final bool showSlogan;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'SPARK MATH',
      child: ExcludeSemantics(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ShaderMask(
              shaderCallback: (rect) => AppColors.primaryGradient.createShader(rect),
              child: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: 'SPARK ',
                      style: TextStyle(fontWeight: FontWeight.w900, fontSize: fontSize, letterSpacing: 2),
                    ),
                    TextSpan(
                      text: 'MATH',
                      style: TextStyle(fontWeight: FontWeight.w300, fontSize: fontSize, letterSpacing: 2),
                    ),
                  ],
                ),
                style: const TextStyle(color: Colors.white),
              ),
            ),
            if (showSlogan) ...[
              const SizedBox(height: 6),
              const Text(
                'Think. Discover. Master.',
                style: TextStyle(color: AppColors.textSecondary, letterSpacing: 3, fontSize: 13),
              ),
            ],
          ],
        ),
      ),
    );
  }
}