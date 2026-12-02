
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:dayronxd/core/firebase/firebase_bootstrap.dart';
import 'package:dayronxd/features/auth/presentation/providers/auth_providers.dart';
import 'package:dayronxd/features/profile/data/firestore_user_profile_repository.dart';
import 'package:dayronxd/features/profile/data/unavailable_user_profile_repository.dart';
import 'package:dayronxd/features/profile/domain/user_profile.dart';
import 'package:dayronxd/features/profile/domain/user_profile_repository.dart';

final userProfileRepositoryProvider = Provider<UserProfileRepository>((ref) {
  final status = ref.watch(firebaseStatusProvider);
  return status.ready
      ? FirestoreUserProfileRepository()
      : UnavailableUserProfileRepository();
});

/// uid del usuario con correo verificado, o null.
final verifiedUidProvider = Provider<String?>((ref) {
  final user = ref.watch(authStateProvider).value;
  return (user != null && user.emailVerified) ? user.uid : null;
});

/// Perfil en vivo del usuario actual.
final userProfileProvider = StreamProvider<UserProfile?>((ref) async* {
  final uid = ref.watch(verifiedUidProvider);
  if (uid == null) {
    yield null;
    return;
  }
  final repository = ref.watch(userProfileRepositoryProvider);
  final displayName =
      ref.read(authStateProvider).value?.displayName ?? '';
  await repository.ensureProfile(uid: uid, displayName: displayName);
  yield* repository.watchProfile(uid);
});
