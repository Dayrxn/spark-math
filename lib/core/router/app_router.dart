import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:dayronxd/features/academy/presentation/academy_screen.dart';
import 'package:dayronxd/features/academy/presentation/lesson_screen.dart';
import 'package:dayronxd/features/academy/presentation/practice_screen.dart';
import 'package:dayronxd/features/auth/domain/app_user.dart';
import 'package:dayronxd/features/auth/presentation/providers/auth_providers.dart';
import 'package:dayronxd/features/auth/presentation/screens/forgot_password_screen.dart';
import 'package:dayronxd/features/auth/presentation/screens/login_screen.dart';
import 'package:dayronxd/features/auth/presentation/screens/register_screen.dart';
import 'package:dayronxd/features/auth/presentation/screens/splash_screen.dart';
import 'package:dayronxd/features/auth/presentation/screens/verify_email_screen.dart';
import 'package:dayronxd/features/auth/presentation/screens/welcome_screen.dart';
import 'package:dayronxd/features/home/presentation/home_screen.dart';
import 'package:dayronxd/features/lab/presentation/explorer_screen.dart';
import 'package:dayronxd/features/onboarding/presentation/onboarding_screen.dart';
import 'package:dayronxd/features/profile/domain/user_profile.dart';
import 'package:dayronxd/features/profile/presentation/profile_screen.dart';
import 'package:dayronxd/features/profile/presentation/providers/profile_providers.dart';
import 'package:dayronxd/features/shell/presentation/spark_shell.dart';

abstract final class AppRoutes {
  static const splash = '/';
  static const welcome = '/welcome';
  static const login = '/login';
  static const register = '/register';
  static const forgot = '/forgot';
  static const verify = '/verify';
  static const onboarding = '/onboarding';
  static const preferences = '/preferences';
  static const home = '/home';
  static const academy = '/academy';
  static const lab = '/lab';
  static const profile = '/profile';

  /// Lección: /academy/lesson/u1-l1
  static String lessonPath(String lessonId) => '/academy/lesson/$lessonId';

  /// Práctica de una lección, o de toda la unidad con el id "all".
  static String practicePath(String lessonId) => '/academy/practice/$lessonId';

  static const _public = {splash, welcome, login, register, forgot};
}

/// Decide a dónde debe ir el usuario. Es una función pura para poder probarla.
/// Devuelve null si debe quedarse donde está.
@visibleForTesting
String? resolveRedirect({
  required AppUser? user,
  required bool sessionResolved,
  required bool profileResolved,
  required UserProfile? profile,
  required String location,
}) {
  if (!sessionResolved) return null; // aún cargando la sesión

  final isPublic = AppRoutes._public.contains(location);

  if (user == null) return isPublic ? null : AppRoutes.welcome;

  if (!user.emailVerified) {
    return location == AppRoutes.verify ? null : AppRoutes.verify;
  }

  if (!profileResolved) return null; // aún cargando el perfil

  final needsOnboarding = profile == null || !profile.onboardingCompleted;
  if (needsOnboarding) {
    if (location == AppRoutes.splash || location == AppRoutes.onboarding) {
      return null;
    }
    return AppRoutes.onboarding;
  }

  if (location == AppRoutes.onboarding) return AppRoutes.home;

  // Sesión y perfil válidos: fuera de las pantallas de cuenta
  // (el splash decide al terminar).
  if ((isPublic && location != AppRoutes.splash) || location == AppRoutes.verify) {
    return AppRoutes.home;
  }
  return null;
}

CustomTransitionPage<void> _fade(GoRouterState state, Widget child) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionDuration: const Duration(milliseconds: 280),
    transitionsBuilder: (context, animation, secondary, child) =>
        FadeTransition(opacity: animation, child: child),
  );
}

final routerProvider = Provider<GoRouter>((ref) {
  final refresh = ValueNotifier<int>(0);
  ref.listen(authStateProvider, (_, _) => refresh.value++);
  ref.listen(userProfileProvider, (_, _) => refresh.value++);
  ref.onDispose(refresh.dispose);

  return GoRouter(
    initialLocation: AppRoutes.splash,
    refreshListenable: refresh,
    redirect: (context, state) {
      final auth = ref.read(authStateProvider);
      final profile = ref.read(userProfileProvider);
     return resolveRedirect(
  user: auth.value,
  sessionResolved: auth.hasValue,
  // Un error de lectura cuenta como resuelto.
  profileResolved: !profile.isLoading,
  profile: profile.value,
  location: state.matchedLocation,
);
    },
    routes: [
      GoRoute(path: AppRoutes.splash, pageBuilder: (c, s) => _fade(s, const SplashScreen())),
      GoRoute(path: AppRoutes.welcome, pageBuilder: (c, s) => _fade(s, const WelcomeScreen())),
      GoRoute(path: AppRoutes.login, pageBuilder: (c, s) => _fade(s, const LoginScreen())),
      GoRoute(path: AppRoutes.register, pageBuilder: (c, s) => _fade(s, const RegisterScreen())),
      GoRoute(path: AppRoutes.forgot, pageBuilder: (c, s) => _fade(s, const ForgotPasswordScreen())),
      GoRoute(path: AppRoutes.verify, pageBuilder: (c, s) => _fade(s, const VerifyEmailScreen())),
      GoRoute(path: AppRoutes.onboarding, pageBuilder: (c, s) => _fade(s, const OnboardingScreen())),
      GoRoute(
        path: AppRoutes.preferences,
        pageBuilder: (c, s) => _fade(s, const OnboardingScreen(editing: true)),
      ),
      ShellRoute(
        builder: (context, state, child) => SparkShell(child: child),
        routes: [
          GoRoute(path: AppRoutes.home, pageBuilder: (c, s) => _fade(s, const HomeScreen())),
          GoRoute(path: AppRoutes.academy, pageBuilder: (c, s) => _fade(s, const AcademyScreen())),
          GoRoute(
            path: '/academy/lesson/:lessonId',
            pageBuilder: (c, s) {
              final id = s.pathParameters['lessonId'] ?? '';
              return _fade(s, LessonScreen(key: ValueKey('lesson-$id'), lessonId: id));
            },
          ),
          GoRoute(
            path: '/academy/practice/:lessonId',
            pageBuilder: (c, s) {
              final id = s.pathParameters['lessonId'] ?? '';
              return _fade(s, PracticeScreen(key: ValueKey('practice-$id'), lessonId: id));
            },
          ),
          GoRoute(path: AppRoutes.lab, pageBuilder: (c, s) => _fade(s, const ExplorerScreen())),
          GoRoute(path: AppRoutes.profile, pageBuilder: (c, s) => _fade(s, const ProfileScreen())),
        ],
      ),
    ],
  );
});
