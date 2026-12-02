import 'package:dayronxd/features/profile/domain/profile_failure.dart';
import 'package:dayronxd/features/profile/domain/user_profile.dart';
import 'package:dayronxd/features/profile/domain/user_profile_repository.dart';

/// Se usa cuando Firebase no está configurado.
class UnavailableUserProfileRepository implements UserProfileRepository {
  @override
  Stream<UserProfile?> watchProfile(String uid) => Stream.value(null);

  @override
  Future<void> ensureProfile({required String uid, required String displayName}) =>
      Future.value();

  @override
  Future<void> savePreferences({
    required String uid,
    required String displayName,
    MathProgram? program,
    MathLevel? courseLevel,
    int? dailyGoalMinutes,
  }) =>
      Future.error(ProfileFailure.notConfigured);

  @override
  Future<void> setAvatar({
    required String uid,
    required String avatarId,
  }) =>
      Future.error(ProfileFailure.notConfigured);
}