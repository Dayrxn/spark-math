
import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:dayronxd/core/router/app_router.dart';
import 'package:dayronxd/core/theme/app_colors.dart';
import 'package:dayronxd/core/widgets/spark_logo.dart';
import 'package:dayronxd/core/widgets/starfield_background.dart';
import 'package:dayronxd/features/auth/presentation/providers/auth_providers.dart';
import 'package:dayronxd/features/nova/domain/nova_mood.dart';
import 'package:dayronxd/features/nova/presentation/nova_widget.dart';
import 'package:dayronxd/features/profile/presentation/providers/profile_providers.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _boot();
  }

  Future<void> _boot() async {
    // Mínimo 2,2 s de marca; máximo 5 s esperando sesión y perfil.
    final session = ref
        .read(authStateProvider.future)
        .timeout(const Duration(seconds: 5), onTimeout: () => null);

    final profile = session
        .then((_) => ref.read(userProfileProvider.future))
        .timeout(const Duration(seconds: 5), onTimeout: () => null)
        .catchError((Object _) => null);

    await Future.wait<void>([
      Future<void>.delayed(const Duration(milliseconds: 2200)),
      profile.then<void>((_) {}),
    ]);

    if (!mounted) return;

    // El redirect envía a /home, /onboarding, /verify o /welcome según el estado.
    context.go(AppRoutes.welcome);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StarfieldBackground(
        child: Center(
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: 1),
            duration: const Duration(milliseconds: 900),
            curve: Curves.easeOutCubic,
            builder: (context, value, child) => Opacity(
              opacity: value,
              child: Transform.translate(
                offset: Offset(0, 24 * (1 - value)),
                child: child,
              ),
            ),
            child: const Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                NovaWidget(mood: NovaMood.welcome, size: 190),
                SizedBox(height: 12),
                SparkLogo(fontSize: 38, showSlogan: true),
                SizedBox(height: 32),
                SizedBox(
                  width: 22,
                  height: 22,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.4,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
