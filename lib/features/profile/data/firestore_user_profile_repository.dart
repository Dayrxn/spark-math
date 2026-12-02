import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

import 'package:dayronxd/features/profile/domain/profile_failure.dart';
import 'package:dayronxd/features/profile/domain/user_profile.dart';
import 'package:dayronxd/features/profile/domain/user_profile_repository.dart';

class FirestoreUserProfileRepository implements UserProfileRepository {
  FirestoreUserProfileRepository({FirebaseFirestore? firestore})
      : _db = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _db;

  DocumentReference<Map<String, dynamic>> _doc(String uid) =>
      _db.collection('users').doc(uid);

  UserProfile _fromMap(String uid, Map<String, dynamic> data) {
    int number(String key, int fallback) => (data[key] as num?)?.toInt() ?? fallback;

    return UserProfile(
      uid: uid,
      displayName: (data['displayName'] as String?) ?? '',
      onboardingCompleted: (data['onboardingCompleted'] as bool?) ?? false,
      program: MathProgram.fromId(data['program'] as String?),
      courseLevel: MathLevel.fromId(data['courseLevel'] as String?),
      dailyGoalMinutes: (data['dailyGoalMinutes'] as num?)?.toInt(),
      avatarId: data['avatarId'] as String?,
      xp: number('xp', 0),
      level: number('level', 1),
      coins: number('coins', 0),
      currentStreak: number('currentStreak', 0),
      // Es null mientras el servidor aún no confirma la marca de tiempo.
      createdAt: (data['createdAt'] as Timestamp?)?.toDate(),
    );
  }

  String _safeName(String displayName) {
    final name = displayName.trim();
    if (name.isEmpty) return 'Explorador';
    return name.length > 40 ? name.substring(0, 40) : name;
  }

  @override
  Stream<UserProfile?> watchProfile(String uid) {
    return _doc(uid).snapshots().map((snapshot) {
      final data = snapshot.data();
      return data == null ? null : _fromMap(uid, data);
    });
  }

  @override
  Future<void> ensureProfile({
    required String uid,
    required String displayName,
  }) async {
    try {
      final snapshot = await _doc(uid).get();
      if (snapshot.exists) return;
      await _doc(uid).set({
        'displayName': _safeName(displayName),
        'createdAt': FieldValue.serverTimestamp(),
        'onboardingCompleted': false,
        'xp': 0,
        'level': 1,
        'coins': 0,
        'currentStreak': 0,
      });
    } on FirebaseException catch (e) {
      debugPrint('No se pudo asegurar el perfil: ${e.code}');
    }
  }

  @override
  Future<void> savePreferences({
    required String uid,
    required String displayName,
    MathProgram? program,
    MathLevel? courseLevel,
    int? dailyGoalMinutes,
  }) async {
    try {
      await ensureProfile(uid: uid, displayName: displayName);
      await _doc(uid).update(<String, Object>{
        'program': ?program?.id,
        'courseLevel': ?courseLevel?.id,
        'dailyGoalMinutes': ?dailyGoalMinutes,
        'onboardingCompleted': true,
      });
    } on FirebaseException catch (e) {
      debugPrint('No se pudieron guardar las preferencias: ${e.code}');
      throw ProfileFailure.fromCode(e.code);
    }
  }

  @override
  Future<void> setAvatar({
    required String uid,
    required String avatarId,
  }) async {
    try {
      await _doc(uid).update({
        'avatarId': avatarId,
      });
    } on FirebaseException catch (e) {
      debugPrint('No se pudo guardar el avatar: ${e.code}');
      throw ProfileFailure.fromCode(e.code);
    }
  }
}