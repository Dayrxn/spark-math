import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:dayronxd/app.dart';
import 'package:dayronxd/core/firebase/firebase_bootstrap.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final status = await initializeFirebase();
  runApp(
    ProviderScope(
      overrides: [firebaseStatusProvider.overrideWithValue(status)],
      child: const SparkMathApp(),
    ),
  );
}