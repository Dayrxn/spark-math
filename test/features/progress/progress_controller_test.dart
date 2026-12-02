import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:dayronxd/features/profile/presentation/providers/profile_providers.dart';
import 'package:dayronxd/features/progress/data/progress_store.dart';
import 'package:dayronxd/features/progress/presentation/providers/progress_providers.dart';

/// Almacenamiento que siempre falla al escribir.
class _FailingStore implements ProgressStore {
  @override
  Future<String?> read(String key) async => null;

  @override
  Future<void> write(String key, String value) => Future<void>.error(StateError('sin disco'));
}

ProviderContainer _container(ProgressStore store, {String? uid = 'u1'}) {
  final container = ProviderContainer(
    overrides: [
      verifiedUidProvider.overrideWithValue(uid),
      progressStoreProvider.overrideWithValue(store),
    ],
  );
  addTearDown(container.dispose);
  return container;
}

void main() {
  test('empieza vacío', () async {
    final container = _container(MemoryProgressStore());
    final state = await container.read(progressControllerProvider.future);
    expect(state.completedLessons, isEmpty);
    expect(state.exercises, isEmpty);
  });

  test('completar una lección se guarda y se restaura en otra sesión', () async {
    final store = MemoryProgressStore();

    final first = _container(store);
    await first.read(progressControllerProvider.future);
    await first.read(progressControllerProvider.notifier).completeLesson('u1-l1');
    expect(first.read(progressStateProvider).isLessonCompleted('u1-l1'), isTrue);
    expect(store.values.keys, contains(ProgressController.keyFor('u1')));

    // Nueva "sesión" (contenedor distinto) con el mismo almacenamiento.
    final second = _container(store);
    final restored = await second.read(progressControllerProvider.future);
    expect(restored.isLessonCompleted('u1-l1'), isTrue);
  });

  test('las respuestas acumulan intentos y se restauran', () async {
    final store = MemoryProgressStore();
    final first = _container(store);
    await first.read(progressControllerProvider.future);
    final controller = first.read(progressControllerProvider.notifier);
    await controller.recordAnswer('u1-l1-e1', correct: false);
    await controller.recordAnswer('u1-l1-e1', correct: true);

    final second = _container(store);
    final restored = await second.read(progressControllerProvider.future);
    expect(restored.exercises['u1-l1-e1']?.attempts, 2);
    expect(restored.exercises['u1-l1-e1']?.correctAnswers, 1);
    expect(restored.isSolved('u1-l1-e1'), isTrue);
  });

  test('visitLesson recuerda la última lección y no reescribe si no cambia', () async {
    final store = MemoryProgressStore();
    final container = _container(store);
    await container.read(progressControllerProvider.future);
    final controller = container.read(progressControllerProvider.notifier);

    await controller.visitLesson('u1-l2');
    expect(container.read(progressStateProvider).lastLessonId, 'u1-l2');

    store.values.clear();
    await controller.visitLesson('u1-l2');
    expect(store.values, isEmpty); // no hubo escritura redundante
  });

  test('cada cuenta tiene su propio progreso', () async {
    final store = MemoryProgressStore();

    final a = _container(store, uid: 'ana');
    await a.read(progressControllerProvider.future);
    await a.read(progressControllerProvider.notifier).completeLesson('u1-l1');

    final b = _container(store, uid: 'beto');
    final stateB = await b.read(progressControllerProvider.future);
    expect(stateB.completedLessons, isEmpty);
  });

  test('sin sesión verificada no se guarda nada', () async {
    final store = MemoryProgressStore();
    final container = _container(store, uid: null);
    await container.read(progressControllerProvider.future);
    await container.read(progressControllerProvider.notifier).completeLesson('u1-l1');
    expect(store.values, isEmpty);
  });

  test('datos guardados dañados se ignoran sin romper la app', () async {
    final store = MemoryProgressStore();
    store.values[ProgressController.keyFor('u1')] = '{{ esto no es json';
    final container = _container(store);
    final state = await container.read(progressControllerProvider.future);
    expect(state.completedLessons, isEmpty);
  });

  test('si el almacenamiento falla, el progreso sigue en memoria', () async {
    final container = _container(_FailingStore());
    await container.read(progressControllerProvider.future);
    await container.read(progressControllerProvider.notifier).completeLesson('u1-l1');
    expect(container.read(progressStateProvider).isLessonCompleted('u1-l1'), isTrue);
  });
}
