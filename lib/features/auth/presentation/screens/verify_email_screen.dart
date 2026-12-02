import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:dayronxd/core/theme/app_colors.dart';
import 'package:dayronxd/core/widgets/inline_message.dart';
import 'package:dayronxd/core/widgets/spark_button.dart';
import 'package:dayronxd/features/auth/domain/auth_failure.dart';
import 'package:dayronxd/features/auth/presentation/providers/auth_providers.dart';
import 'package:dayronxd/features/auth/presentation/widgets/auth_scaffold.dart';
import 'package:dayronxd/features/nova/domain/nova_mood.dart';

class VerifyEmailScreen extends ConsumerStatefulWidget {
  const VerifyEmailScreen({super.key});

  @override
  ConsumerState<VerifyEmailScreen> createState() => _VerifyEmailScreenState();
}

class _VerifyEmailScreenState extends ConsumerState<VerifyEmailScreen> {
  static const _cooldownSeconds = 60;

  Timer? _timer;
  int _cooldown = 0;
  bool _checking = false;
  bool _sending = false;
  String? _message;
  bool _isError = false;

  @override
  void initState() {
    super.initState();
    _startCooldown(); // el correo acaba de enviarse al registrarse
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startCooldown() {
    _timer?.cancel();
    setState(() => _cooldown = _cooldownSeconds);
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      setState(() => _cooldown--);
      if (_cooldown <= 0) timer.cancel();
    });
  }

  Future<void> _check() async {
    if (_checking) return;
    setState(() {
      _checking = true;
      _message = null;
    });
    try {
      final verified = await ref.read(authRepositoryProvider).reloadAndCheckVerified();
      if (verified) {
        // Vuelve a emitir el usuario; el router redirige a /home.
        ref.invalidate(authStateProvider);
      } else if (mounted) {
        setState(() {
          _isError = true;
          _message = 'Todavía no vemos tu correo verificado. Abre el enlace del mensaje y vuelve aquí.';
        });
      }
    } on AuthFailure catch (e) {
      if (mounted) {
        setState(() {
          _isError = true;
          _message = e.message;
        });
      }
    } finally {
      if (mounted) setState(() => _checking = false);
    }
  }

  Future<void> _resend() async {
    if (_sending || _cooldown > 0) return;
    setState(() {
      _sending = true;
      _message = null;
    });
    try {
      await ref.read(authRepositoryProvider).sendEmailVerification();
      if (mounted) {
        setState(() {
          _isError = false;
          _message = 'Te enviamos un nuevo correo de verificación.';
        });
        _startCooldown();
      }
    } on AuthFailure catch (e) {
      if (mounted) {
        setState(() {
          _isError = true;
          _message = e.message;
        });
      }
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final email = ref.watch(authStateProvider).value?.email ?? '';

    return AuthScaffold(
      title: 'Verifica tu correo',
      subtitle: 'Enviamos un enlace a ${email.isEmpty ? 'tu correo' : email}. '
          'Ábrelo para activar tu cuenta.',
      mood: NovaMood.curiosity,
      showBack: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (_message != null) ...[
            InlineMessage(
              text: _message!,
              kind: _isError ? InlineMessageKind.error : InlineMessageKind.success,
            ),
            const SizedBox(height: 16),
          ],
          SparkButton(label: 'Ya verifiqué mi correo', loading: _checking, onPressed: _check),
          const SizedBox(height: 12),
          SparkButton(
            label: _cooldown > 0 ? 'Reenviar correo (${_cooldown}s)' : 'Reenviar correo',
            variant: SparkButtonVariant.secondary,
            loading: _sending,
            onPressed: _cooldown > 0 ? null : _resend,
          ),
          const SizedBox(height: 8),
          TextButton(
            onPressed: () => ref.read(authRepositoryProvider).signOut(),
            child: const Text('Usar otra cuenta'),
          ),
          const Padding(
            padding: EdgeInsets.only(top: 8),
            child: Text(
              'Revisa también la carpeta de spam.',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }
}