import 'package:flutter_test/flutter_test.dart';

import 'package:dayronxd/core/router/app_router.dart';
import 'package:dayronxd/features/auth/domain/app_user.dart';
import 'package:dayronxd/features/profile/domain/user_profile.dart';

const _verified = AppUser(uid: 'u1', email: 'a@b.co', displayName: 'Ana', emailVerified: true);
const _unverified = AppUser(uid: 'u1', email: 'a@b.co', displayName: 'Ana', emailVerified: false);
const _done = UserProfile(uid: 'u1', displayName: 'Ana', onboardingCompleted: true);
const _pending = UserProfile(uid: 'u1', displayName: 'Ana', onboardingCompleted: false);

String? _run({
  AppUser? user,
  bool sessionResolved = true,
  bool profileResolved = true,
  UserProfile? profile,
  required String location,
}) {
  return resolveRedirect(
    user: user,
    sessionResolved: sessionResolved,
    profileResolved: profileResolved,
    profile: profile,
    location: location,
  );
}

void main() {
  group('sin sesión', () {
    test('ruta protegida redirige a bienvenida', () {
      expect(_run(location: AppRoutes.home), AppRoutes.welcome);
      expect(_run(location: AppRoutes.onboarding), AppRoutes.welcome);
    });

    test('rutas públicas se mantienen', () {
      expect(_run(location: AppRoutes.login), isNull);
      expect(_run(location: AppRoutes.register), isNull);
    });

    test('mientras carga la sesión no redirige', () {
      expect(_run(sessionResolved: false, location: AppRoutes.home), isNull);
    });
  });

  group('correo sin verificar', () {
    test('siempre va a /verify', () {
      expect(_run(user: _unverified, location: AppRoutes.home), AppRoutes.verify);
      expect(_run(user: _unverified, location: AppRoutes.verify), isNull);
    });
  });

  group('onboarding', () {
    test('mientras carga el perfil no redirige', () {
      expect(
        _run(user: _verified, profileResolved: false, location: AppRoutes.welcome),
        isNull,
      );
    });

    test('perfil pendiente envía a /onboarding', () {
      expect(
        _run(user: _verified, profile: _pending, location: AppRoutes.home),
        AppRoutes.onboarding,
      );
      expect(
        _run(user: _verified, profile: _pending, location: AppRoutes.welcome),
        AppRoutes.onboarding,
      );
    });

    test('perfil inexistente también exige onboarding', () {
      expect(_run(user: _verified, location: AppRoutes.home), AppRoutes.onboarding);
    });

    test('el splash y /onboarding no redirigen mientras falta el onboarding', () {
      expect(_run(user: _verified, profile: _pending, location: AppRoutes.splash), isNull);
      expect(_run(user: _verified, profile: _pending, location: AppRoutes.onboarding), isNull);
    });

    test('con onboarding completo, /onboarding vuelve a home', () {
      expect(
        _run(user: _verified, profile: _done, location: AppRoutes.onboarding),
        AppRoutes.home,
      );
    });
  });

  group('usuario completo', () {
    test('sale de las pantallas de cuenta', () {
      expect(_run(user: _verified, profile: _done, location: AppRoutes.login), AppRoutes.home);
      expect(_run(user: _verified, profile: _done, location: AppRoutes.verify), AppRoutes.home);
    });

    test('rutas internas, incluida /preferences, se mantienen', () {
      expect(_run(user: _verified, profile: _done, location: AppRoutes.home), isNull);
      expect(_run(user: _verified, profile: _done, location: AppRoutes.preferences), isNull);
      expect(_run(user: _verified, profile: _done, location: AppRoutes.splash), isNull);
    });
  });
}