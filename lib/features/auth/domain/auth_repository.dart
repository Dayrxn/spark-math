import 'package:dayronxd/features/auth/domain/app_user.dart';

abstract class AuthRepository {
  /// Emite el usuario actual (o null) y cada cambio posterior.
  Stream<AppUser?> authStateChanges();

  Future<void> signUp({
    required String email,
    required String password,
    required String displayName,
  });

  Future<void> signIn({required String email, required String password});

  Future<void> signOut();

  Future<void> sendPasswordReset(String email);

  Future<void> sendEmailVerification();

  /// Recarga el usuario desde el servidor y devuelve si su correo ya está verificado.
  Future<bool> reloadAndCheckVerified();
}