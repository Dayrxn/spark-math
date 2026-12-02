import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:dayronxd/core/firebase/firebase_bootstrap.dart';
import 'package:dayronxd/core/widgets/inline_message.dart';

/// Aviso visible solo cuando Firebase no está configurado.
class FirebaseNoticeBanner extends ConsumerWidget {
  const FirebaseNoticeBanner({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final status = ref.watch(firebaseStatusProvider);
    if (status.ready) return const SizedBox.shrink();
    return const Padding(
      padding: EdgeInsets.only(bottom: 16),
      child: InlineMessage(
        kind: InlineMessageKind.info,
        text: 'Firebase no está configurado todavía: puedes recorrer la interfaz, '
            'pero crear cuenta e iniciar sesión no funcionarán hasta ejecutar '
            '"flutterfire configure".',
      ),
    );
  }
}