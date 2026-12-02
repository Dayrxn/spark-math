import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:dayronxd/features/auth/presentation/providers/auth_providers.dart';
import 'package:dayronxd/features/profile/domain/profile_failure.dart';
import 'package:dayronxd/features/profile/presentation/providers/profile_providers.dart';
import 'package:dayronxd/features/profile/presentation/widgets/avatar_catalog.dart';

/// Estado del guardado del avatar.
/// [pendingId] no es null mientras se está guardando ese avatar.
class AvatarSaveState {
  const AvatarSaveState({this.pendingId, this.error});

  final String? pendingId;
  final String? error;

  bool get saving => pendingId != null;
}

/// Tiempo máximo de espera de la confirmación del servidor. Se puede
/// sobrescribir en pruebas.
final avatarSaveTimeoutProvider = Provider<Duration>(
  (ref) => const Duration(seconds: 10),
);

class AvatarController extends Notifier<AvatarSaveState> {
  @override
  AvatarSaveState build() => const AvatarSaveState();

  /// Limpia un error anterior (por ejemplo al abrir de nuevo el selector).
  void reset() {
    if (!state.saving) state = const AvatarSaveState();
  }

  /// Guarda el avatar elegido en el perfil del usuario actual.
  Future<void> select(String avatarId) async {
    if (state.saving) return;
    if (!AvatarCatalog.ids.contains(avatarId)) return;

    final user = ref.read(authStateProvider).value;
    if (user == null) return;

    final current = ref.read(userProfileProvider).value?.avatarId;
    if (current == avatarId) return;

    final repository = ref.read(userProfileRepositoryProvider);
    final timeout = ref.read(avatarSaveTimeoutProvider);

    state = AvatarSaveState(pendingId: avatarId);
    try {
      await repository
          .setAvatar(uid: user.uid, avatarId: avatarId)
          .timeout(timeout);
      state = const AvatarSaveState();
    } on ProfileFailure catch (e) {
      state = AvatarSaveState(error: e.message);
    } on TimeoutException {
      // Sin conexión, Firestore deja la escritura en cola sin fallar: no hay
      // confirmación del servidor, así que no se informa como guardado.
      state = const AvatarSaveState(
        error: 'No pudimos confirmar el guardado. Revisa tu conexión: '
            'el cambio podría aplicarse cuando vuelva internet.',
      );
    } catch (_) {
      state = const AvatarSaveState(
        error: 'No se pudo guardar tu avatar. Inténtalo de nuevo.',
      );
    }
  }
}

final avatarControllerProvider =
    NotifierProvider<AvatarController, AvatarSaveState>(AvatarController.new);
