import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:dayronxd/core/router/app_router.dart';
import 'package:dayronxd/core/theme/app_colors.dart';
import 'package:dayronxd/core/widgets/inline_message.dart';
import 'package:dayronxd/core/widgets/option_card.dart';
import 'package:dayronxd/core/widgets/spark_button.dart';
import 'package:dayronxd/core/widgets/starfield_background.dart';
import 'package:dayronxd/features/auth/presentation/providers/auth_providers.dart';
import 'package:dayronxd/features/nova/domain/nova_mood.dart';
import 'package:dayronxd/features/nova/presentation/nova_widget.dart';
import 'package:dayronxd/features/profile/domain/profile_failure.dart';
import 'package:dayronxd/features/profile/domain/user_profile.dart';
import 'package:dayronxd/features/profile/presentation/providers/profile_providers.dart';

/// Onboarding de 3 pasos. Con `editing: true` sirve para editar las
/// preferencias desde Perfil (sin opción de omitir).
class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key, this.editing = false});

  final bool editing;

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  static const _totalSteps = 3;

  static const _titles = [
    '¿Qué programa estudias?',
    '¿En qué nivel?',
    '¿Cuál es tu meta diaria?',
  ];

  static const _messages = [
    'Cuéntame qué programa de Matemáticas del IB cursas para preparar tu universo.',
    'Perfecto. ¿Cursas el nivel medio o el superior?',
    'Puedes empezar con poco y cambiarlo cuando quieras.',
  ];

  static const _moods = [
    NovaMood.curiosity,
    NovaMood.focus,
    NovaMood.encouragement,
  ];

  static const _goalIcons = {
    5: Icons.spa_outlined,
    10: Icons.timer_outlined,
    15: Icons.local_fire_department_outlined,
    20: Icons.bolt_outlined,
  };

  int _step = 0;
  MathProgram? _program;
  MathLevel? _level;
  int? _goal;
  bool _saving = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    final profile = ref.read(userProfileProvider).value;
    _program = profile?.program;
    _level = profile?.courseLevel;
    _goal = profile?.dailyGoalMinutes;
  }

  bool get _canContinue => switch (_step) {
        0 => _program != null,
        1 => _level != null,
        _ => _goal != null,
      };

  void _back() {
    if (_saving || _step == 0) return;
    setState(() {
      _step--;
      _error = null;
    });
  }

  void _next() {
    if (_saving || !_canContinue) return;
    if (_step == _totalSteps - 1) {
      _save();
    } else {
      setState(() {
        _step++;
        _error = null;
      });
    }
  }

  /// Guarda lo elegido hasta ahora y marca el onboarding como completado.
  Future<void> _save() async {
    if (_saving) return;
    final user = ref.read(authStateProvider).value;
    if (user == null) return;

    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await ref.read(userProfileRepositoryProvider).savePreferences(
            uid: user.uid,
            displayName: user.displayName,
            program: _program,
            courseLevel: _level,
            dailyGoalMinutes: _goal,
          );
      if (widget.editing && mounted) {
        context.go(AppRoutes.profile);
      }
      // En el onboarding inicial, el router redirige solo al detectar el cambio.
    } on ProfileFailure catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Widget _buildOptions() {
    switch (_step) {
      case 0:
        return Column(
          children: [
            for (final program in MathProgram.values)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: OptionCard(
                  title: 'Matemáticas: ${program.title}',
                  subtitle: program.description,
                  icon: program == MathProgram.aa ? Icons.functions : Icons.query_stats,
                  selected: _program == program,
                  badge: program == MathProgram.ai
                      ? 'El contenido de AI llegará más adelante'
                      : null,
                  onTap: () => setState(() => _program = program),
                ),
              ),
          ],
        );
      case 1:
        return Column(
          children: [
            for (final level in MathLevel.values)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: OptionCard(
                  title: level.title,
                  subtitle: level.description,
                  icon: level == MathLevel.sl ? Icons.stairs_outlined : Icons.rocket_launch_outlined,
                  selected: _level == level,
                  onTap: () => setState(() => _level = level),
                ),
              ),
          ],
        );
      default:
        return Column(
          children: [
            for (final minutes in DailyGoal.options)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: OptionCard(
                  title: '$minutes min al día',
                  subtitle: DailyGoal.label(minutes),
                  icon: _goalIcons[minutes] ?? Icons.timer_outlined,
                  selected: _goal == minutes,
                  onTap: () => setState(() => _goal = minutes),
                ),
              ),
          ],
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLast = _step == _totalSteps - 1;

    return Scaffold(
      body: StarfieldBackground(
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 560),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      widget.editing
                          ? 'Editar preferencias · Paso ${_step + 1} de $_totalSteps'
                          : 'Paso ${_step + 1} de $_totalSteps',
                      style: const TextStyle(color: AppColors.textSecondary, fontSize: 13),
                    ),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: (_step + 1) / _totalSteps,
                        minHeight: 8,
                        backgroundColor: AppColors.surfaceHigh,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(height: 20),
                    NovaSpeech(
                      mood: _error != null ? NovaMood.confusion : _moods[_step],
                      message: _messages[_step],
                      novaSize: 88,
                    ),
                    const SizedBox(height: 20),
                    Semantics(
                      header: true,
                      child: Text(
                        _titles[_step],
                        style: Theme.of(context)
                            .textTheme
                            .headlineSmall
                            ?.copyWith(fontWeight: FontWeight.w800),
                      ),
                    ),
                    const SizedBox(height: 14),
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 250),
                      child: KeyedSubtree(
                        key: ValueKey(_step),
                        child: _buildOptions(),
                      ),
                    ),
                    if (_error != null) ...[
                      const SizedBox(height: 4),
                      InlineMessage(text: _error!, kind: InlineMessageKind.error),
                    ],
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        if (_step > 0) ...[
                          Expanded(
                            child: SparkButton(
                              label: 'Atrás',
                              variant: SparkButtonVariant.secondary,
                              onPressed: _saving ? null : _back,
                            ),
                          ),
                          const SizedBox(width: 12),
                        ],
                        Expanded(
                          flex: 2,
                          child: SparkButton(
                            label: isLast ? 'Finalizar' : 'Continuar',
                            loading: _saving,
                            onPressed: _canContinue ? _next : null,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    if (widget.editing)
                      TextButton(
                        onPressed: _saving ? null : () => context.go(AppRoutes.profile),
                        child: const Text('Cancelar'),
                      )
                    else ...[
                      TextButton(
                        onPressed: _saving ? null : _save,
                        child: const Text('Omitir por ahora'),
                      ),
                      const Text(
                        'Podrás completarlo después desde tu perfil.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}