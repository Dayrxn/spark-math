import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:dayronxd/firebase_options.dart';

/// Resultado de intentar inicializar Firebase al arrancar.
class FirebaseStatus {
  const FirebaseStatus.ready()
      : ready = true,
        message = null;

  const FirebaseStatus.unavailable(this.message) : ready = false;

  final bool ready;
  final String? message;
}

Future<FirebaseStatus> initializeFirebase() async {
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    return const FirebaseStatus.ready();
  } catch (e) {
    debugPrint('Firebase no disponible: $e');
    return FirebaseStatus.unavailable(e.toString());
  }
}

/// Se sobrescribe en `main.dart` con el estado real.
final firebaseStatusProvider = Provider<FirebaseStatus>(
  (ref) => throw UnimplementedError('Sobrescribe firebaseStatusProvider en main.'),
);