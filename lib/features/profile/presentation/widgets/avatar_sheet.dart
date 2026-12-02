import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:dayronxd/core/theme/app_colors.dart';
import 'package:dayronxd/core/theme/app_spacing.dart';
import 'package:dayronxd/core/widgets/inline_message.dart';
import 'package:dayronxd/core/widgets/spark_button.dart';
import 'package:dayronxd/features/profile/presentation/providers/avatar_providers.dart';
import 'package:dayronxd/features/profile/presentation/providers/profile_providers.dart';
import 'package:dayronxd/features/profile/presentation/widgets/avatar_catalog.dart';
import 'package:dayronxd/features/profile/presentation/widgets/avatar_widgets.dart';

/// Abre el selector de avatar. Cada elección se guarda al tocarla.
Future<void> showAvatarSheet(BuildContext context, WidgetRef ref) {
  ref.read(avatarControllerProvider.notifier).reset();
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    backgroundColor: AppColors.surface,
    constraints: const BoxConstraints(maxWidth: 560),
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.lg)),
    ),
    builder: (context) => const _AvatarSheet(),
  );
}

class _AvatarSheet extends ConsumerWidget {
  const _AvatarSheet();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
   final profile = ref.watch(userProfileProvider).value;
    final saveState = ref.watch(avatarControllerProvider);

    final current = AvatarCatalog.byId(profile?.avatarId).id;
    final shown = saveState.pendingId ?? current;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Semantics(
              header: true,
              child: Text(
                'Elige tu avatar',
                textAlign: TextAlign.center,
                style: Theme.of(context)
                    .textTheme
                    .titleLarge
                    ?.copyWith(fontWeight: FontWeight.w800),
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Se guarda al tocarlo. Puedes cambiarlo cuando quieras.',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 20),
            AvatarPicker(
              selectedId: shown,
              enabled: !saveState.saving,
              onChanged: (id) {
                ref.read(avatarControllerProvider.notifier).select(id);
              },
            ),
            const SizedBox(height: 16),
            if (saveState.saving)
              const Padding(
                padding: EdgeInsets.only(bottom: 12),
                child: LinearProgressIndicator(
                  minHeight: 4,
                  color: AppColors.primary,
                  backgroundColor: AppColors.surfaceHigh,
                ),
              ),
            if (saveState.error != null) ...[
              InlineMessage(text: saveState.error!, kind: InlineMessageKind.error),
              const SizedBox(height: 12),
            ],
            SparkButton(
              label: 'Listo',
              onPressed: saveState.saving ? null : () => Navigator.of(context).pop(),
            ),
          ],
        ),
      ),
    );
  }
}
