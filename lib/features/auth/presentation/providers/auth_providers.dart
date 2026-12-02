import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:dayronxd/core/firebase/firebase_bootstrap.dart';
import 'package:dayronxd/features/auth/data/firebase_auth_repository.dart';
import 'package:dayronxd/features/auth/data/unavailable_auth_repository.dart';
import 'package:dayronxd/features/auth/domain/app_user.dart';
import 'package:dayronxd/features/auth/domain/auth_repository.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final status = ref.watch(firebaseStatusProvider);
  return status.ready ? FirebaseAuthRepository() : UnavailableAuthRepository();
});

final authStateProvider = StreamProvider<AppUser?>((ref) {
  return ref.watch(authRepositoryProvider).authStateChanges();
});