import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:dayronxd/core/layout/responsive_page.dart';
import 'package:dayronxd/core/router/app_router.dart';
import 'package:dayronxd/core/theme/app_colors.dart';
import 'package:dayronxd/core/widgets/spark_button.dart';
import 'package:dayronxd/core/widgets/spark_panel.dart';
import 'package:dayronxd/features/auth/presentation/providers/auth_providers.dart';
import 'package:dayronxd/features/profile/domain/user_profile.dart';
import 'package:dayronxd/features/profile/presentation/providers/profile_providers.dart';
import 'package:dayronxd/features/profile/presentation/widgets/avatar_sheet.dart';
import 'package:dayronxd/features/profile/presentation/widgets/avatar_widgets.dart';

/// Perfil: datos reales de la cuenta y preferencias. Las estadísticas llegan después.
class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authStateProvider).value;
    final profile = ref.watch(userProfileProvider).value;

    final authName = user?.displayName.trim() ?? '';
    final name = authName.isNotEmpty ? authName : 'Explorador';

    final goal = profile?.dailyGoalMinutes;

    return ResponsivePage(
      maxWidth: 640,
      child: Column(
        children: [
          SparkPanel(
            child: Column(
              children: [
                AvatarView(
  avatarId: profile?.avatarId,
  size: 92,
),
const SizedBox(height: 14),
Text(
  name,
  style: Theme.of(context)
      .textTheme
      .headlineSmall
      ?.copyWith(fontWeight: FontWeight.w800),
),
const SizedBox(height: 4),
Text(
  user?.email ?? '',
  style: const TextStyle(color: AppColors.textSecondary),
),
const SizedBox(height: 10),
Chip(
  avatar: Icon(
    user?.emailVerified ?? false
        ? Icons.verified_outlined
        : Icons.mark_email_unread_outlined,
    size: 18,
    color: AppColors.success,
  ),
  label: Text(
    user?.emailVerified ?? false
        ? 'Correo verificado'
        : 'Correo sin verificar',
  ),
  backgroundColor: AppColors.surfaceHigh,
  side: const BorderSide(color: AppColors.border),
),
const SizedBox(height: 16),
SparkButton(
  label: 'Cambiar avatar',
  icon: Icons.face_retouching_natural,
  variant: SparkButtonVariant.secondary,
 onPressed: () {
  debugPrint('1. BOTON PRESIONADO');

  showAvatarSheet(context, ref).then((_) {
    debugPrint('2. SELECTOR CERRADO');
  }).catchError((error) {
    debugPrint('ERROR AL ABRIR AVATAR: $error');
  });
},
),
],
),
),
const SizedBox(height: 16),
          SparkPanel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Tus preferencias',
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
                ),
                const SizedBox(height: 14),
                _InfoRow(
                  icon: Icons.functions,
                  label: 'Programa',
                  value: profile?.program == null
                      ? 'Sin definir'
                      : 'Matemáticas: ${profile!.program!.title}',
                ),
                _InfoRow(
                  icon: Icons.stairs_outlined,
                  label: 'Nivel',
                  value: profile?.courseLevel?.title ?? 'Sin definir',
                ),
                _InfoRow(
                  icon: Icons.timer_outlined,
                  label: 'Meta diaria',
                  value: goal == null ? 'Sin definir' : '$goal min · ${DailyGoal.label(goal)}',
                ),
                const SizedBox(height: 12),
                SparkButton(
                  label: 'Editar preferencias',
                  icon: Icons.tune,
                  variant: SparkButtonVariant.secondary,
                  onPressed: () => context.go(AppRoutes.preferences),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Estadísticas, logros, avatar y ajustes de cuenta llegan en las entregas 3, 10 y 35.',
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.textSecondary, fontSize: 12, height: 1.4),
          ),
          const SizedBox(height: 16),
          SparkButton(
            label: 'Cerrar sesión',
            icon: Icons.logout,
            variant: SparkButtonVariant.secondary,
            onPressed: () => ref.read(authRepositoryProvider).signOut(),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.label, required this.value});

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: AppColors.primary, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}