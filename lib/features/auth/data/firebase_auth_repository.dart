import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

import 'package:dayronxd/features/auth/domain/app_user.dart';
import 'package:dayronxd/features/auth/domain/auth_failure.dart';
import 'package:dayronxd/features/auth/domain/auth_repository.dart';

class FirebaseAuthRepository implements AuthRepository {
  FirebaseAuthRepository({FirebaseAuth? auth, FirebaseFirestore? firestore})
      : _auth = auth ?? FirebaseAuth.instance,
        _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  AppUser? _map(User? user) {
    if (user == null) return null;
    return AppUser(
      uid: user.uid,
      email: user.email ?? '',
      displayName: user.displayName ?? '',
      emailVerified: user.emailVerified,
    );
  }

  /// Ejecuta una operación de Firebase traduciendo sus errores.
  Future<T> _guard<T>(Future<T> Function() action) async {
    try {
      return await action();
    } on FirebaseAuthException catch (e) {
      throw AuthFailure.fromCode(e.code);
    } on AuthFailure {
      rethrow;
    } catch (e) {
      debugPrint('Error inesperado de autenticación: $e');
      throw AuthFailure.unknown;
    }
  }

  @override
  Stream<AppUser?> authStateChanges() => _auth.userChanges().map(_map);

  @override
  Future<void> signUp({
    required String email,
    required String password,
    required String displayName,
  }) {
    return _guard(() async {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      final user = credential.user!;
      final name = displayName.trim();
      await user.updateDisplayName(name);
      await _createProfile(user.uid, name);
      await user.sendEmailVerification();
    });
  }

  /// Crea users/{uid} con valores iniciales fijos (las reglas exigen xp=0, etc.).
  /// Si falla, la cuenta sigue siendo válida; el perfil se reintentará en la entrega 2.
  Future<void> _createProfile(String uid, String name) async {
    try {
      await _firestore.collection('users').doc(uid).set({
        'displayName': name,
        'createdAt': FieldValue.serverTimestamp(),
        'onboardingCompleted': false,
        'xp': 0,
        'level': 1,
        'coins': 0,
        'currentStreak': 0,
      });
    } on FirebaseException catch (e) {
      debugPrint('No se pudo crear el perfil: ${e.code}');
    }
  }

  @override
  Future<void> signIn({required String email, required String password}) {
    return _guard(() async {
      await _auth.signInWithEmailAndPassword(email: email.trim(), password: password);
    });
  }

  @override
  Future<void> signOut() => _guard(_auth.signOut);

  @override
  Future<void> sendPasswordReset(String email) {
    return _guard(() => _auth.sendPasswordResetEmail(email: email.trim()));
  }

  @override
  Future<void> sendEmailVerification() {
    return _guard(() async {
      final user = _auth.currentUser;
      if (user == null) throw AuthFailure.unknown;
      await user.sendEmailVerification();
    });
  }

  @override
  Future<bool> reloadAndCheckVerified() {
    return _guard(() async {
      final user = _auth.currentUser;
      if (user == null) return false;
      await user.reload();
      return _auth.currentUser?.emailVerified ?? false;
    });
  }
}