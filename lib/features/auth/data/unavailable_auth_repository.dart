import 'package:dayronxd/features/auth/domain/app_user.dart';
import 'package:dayronxd/features/auth/domain/auth_failure.dart';
import 'package:dayronxd/features/auth/domain/auth_repository.dart';

/// Se usa cuando Firebase no está configurado: nunca simula cuentas.
class UnavailableAuthRepository implements AuthRepository {
  @override
  Stream<AppUser?> authStateChanges() => Stream.value(null);

  @override
  Future<void> signUp({
    required String email,
    required String password,
    required String displayName,
  }) =>
      Future.error(AuthFailure.notConfigured);

  @override
  Future<void> signIn({required String email, required String password}) =>
      Future.error(AuthFailure.notConfigured);

  @override
  Future<void> signOut() => Future.value();

  @override
  Future<void> sendPasswordReset(String email) =>
      Future.error(AuthFailure.notConfigured);

  @override
  Future<void> sendEmailVerification() =>
      Future.error(AuthFailure.notConfigured);

  @override
  Future<bool> reloadAndCheckVerified() => Future.value(false);
}