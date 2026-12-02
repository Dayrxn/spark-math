import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:dayronxd/features/academy/data/academy_catalog.dart';
import 'package:dayronxd/features/progress/data/progress_store.dart';
import 'package:dayronxd/features/progress/domain/progress_metrics.dart';
import 'package:dayronxd/features/progress/domain/progress_state.dart';
import 'package:dayronxd/features/profile/presentation/providers/profile_providers.dart';

final progressStoreProvider = Provider<ProgressStore>(
  (ref) => SharedPreferencesProgressStore(),
);

/// Progreso de la persona con sesión verificada. Se guarda en el dispositivo,
/// separado por cuenta, y se carga al iniciar.
class ProgressController extends AsyncNotifier<ProgressState> {
  String? _uid;

  static String keyFor(String uid) => 'spark_progress_v1_$uid';

  @override
  Future<ProgressState> build() async {
    final uid = ref.watch(verifiedUidProvider);
    _uid = uid;
    if (uid == null) return const ProgressState();
    try {
      final raw = await ref.read(progressStoreProvider).read(keyFor(uid));
      return ProgressState.fromJsonString(raw);
    } catch (_) {
      // Sin acceso al almacenamiento local: se empieza con progreso vacío.
      return const ProgressState();
    }
  }

  Future<void> _update(ProgressState Function(ProgressState) change) async {
    final current = state.value ?? await future;
    final next = change(current);
    state = AsyncData(next);

    final uid = _uid;
    if (uid == null) return;
    try {
      await ref.read(progressStoreProvider).write(keyFor(uid), next.toJsonString());
    } catch (_) {
      // Si no se puede guardar, el progreso sigue disponible durante la sesión.
    }
  }

  Future<void> completeLesson(String lessonId) =>
      _update((s) => s.withLessonCompleted(lessonId));

  Future<void> recordAnswer(String exerciseId, {required bool correct}) =>
      _update((s) => s.withAnswer(exerciseId, correct: correct));

  Future<void> visitLesson(String lessonId) {
    // Evita escrituras innecesarias si ya es la última lección visitada.
    if (state.value?.lastLessonId == lessonId) return Future.value();
    return _update((s) => s.withLastLesson(lessonId));
  }
}

final progressControllerProvider =
    AsyncNotifierProvider<ProgressController, ProgressState>(ProgressController.new);

/// Progreso actual (vacío mientras carga).
final progressStateProvider = Provider<ProgressState>(
  (ref) => ref.watch(progressControllerProvider).value ?? const ProgressState(),
);

final unitProgressProvider = Provider<UnitProgress>((ref) {
  return computeUnitProgress(
    ref.watch(progressStateProvider),
    AcademyCatalog.unit,
    AcademyCatalog.exercises,
  );
});

final continueTargetProvider = Provider<ContinueTarget?>((ref) {
  return computeContinueTarget(
    ref.watch(progressStateProvider),
    AcademyCatalog.unit,
    AcademyCatalog.exercises,
  );
});
