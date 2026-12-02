import 'package:dayronxd/features/profile/domain/user_profile.dart';

abstract class UserProfileRepository {
  /// Emite el perfil en vivo, o null si el documento aún no existe.
  Stream<UserProfile?> watchProfile(String uid);

  /// Crea users/{uid} con valores iniciales si no existe. No lanza errores:
  /// si falla (por ejemplo sin conexión), se reintentará en el siguiente arranque.
  Future<void> ensureProfile({required String uid, required String displayName});

  /// Guarda las preferencias indicadas y marca el onboarding como completado.
  /// Los valores null no se modifican.
  Future<void> savePreferences({
    required String uid,
    required String displayName,
    MathProgram? program,
    MathLevel? courseLevel,
    int? dailyGoalMinutes,
  });
  /// Guarda el avatar seleccionado por el usuario.
  Future<void> setAvatar({
    required String uid,
    required String avatarId,
  });
}