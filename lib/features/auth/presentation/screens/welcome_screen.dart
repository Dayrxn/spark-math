import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import 'package:dayronxd/core/router/app_router.dart';
import 'package:dayronxd/core/theme/app_colors.dart';
import 'package:dayronxd/core/theme/brand.dart';
import 'package:dayronxd/core/widgets/spark_button.dart';
import 'package:dayronxd/core/widgets/starfield_background.dart';
import 'package:dayronxd/features/auth/presentation/widgets/firebase_notice_banner.dart';
import 'package:dayronxd/features/auth/presentation/widgets/hero_graph.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 900;

    final pitch = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Semantics(
          header: true,
          label: 'SPARK MATH',
          child: ExcludeSemantics(
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(text: 'SPARK ', style: AppText.display(wide ? 30 : 24)),
                  TextSpan(
                    text: 'MATH',
                    style: AppText.display(wide ? 30 : 24).copyWith(fontWeight: FontWeight.w300),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 6),
        const Text('THINK. DISCOVER. MASTER.', style: AppText.label),
        SizedBox(height: wide ? 44 : 28),
        Text(
          'Las matemáticas del IB, explicadas para que las descubras.',
          style: AppText.display(wide ? 54 : 38),
        ),
        const SizedBox(height: 20),
        const Text(
          'Lecciones rigurosas, un explorador de funciones en tiempo real y práctica con pistas. '
          'Dayrxn, tu compañero ciborg, te acompaña.',
          style: TextStyle(color: AppColors.textSecondary, fontSize: 17, height: 1.55),
        ),
        const SizedBox(height: 32),
        const FirebaseNoticeBanner(),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 380),
          child: Column(
            children: [
              SparkButton(
                label: 'Crear cuenta',
                icon: Icons.arrow_forward_rounded,
                onPressed: () => context.go(AppRoutes.register),
              ),
              const SizedBox(height: 12),
              SparkButton(
                label: 'Ya tengo cuenta',
                variant: SparkButtonVariant.secondary,
                onPressed: () => context.go(AppRoutes.login),
              ),
            ],
          ),
        ),
      ],
    );

    return Scaffold(
      body: StarfieldBackground(
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: wide ? 48 : 24, vertical: 32),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1100),
                child: wide
                    ? Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(flex: 6, child: pitch),
                          Container(
                            margin: const EdgeInsets.symmetric(horizontal: 48),
                            width: 1,
                            height: 420,
                            color: Brand.hairline,
                          ),
                          const Expanded(flex: 5, child: HeroGraph()),
                        ],
                      )
                    : Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          pitch,
                          const SizedBox(height: 56),
                          const HeroGraph(),
                          const SizedBox(height: 32),
                        ],
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
