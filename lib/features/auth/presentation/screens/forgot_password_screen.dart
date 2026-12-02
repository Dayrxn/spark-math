import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:dayronxd/core/router/app_router.dart';
import 'package:dayronxd/core/utils/validators.dart';
import 'package:dayronxd/core/widgets/inline_message.dart';
import 'package:dayronxd/core/widgets/spark_button.dart';
import 'package:dayronxd/core/widgets/spark_text_field.dart';
import 'package:dayronxd/features/auth/domain/auth_failure.dart';
import 'package:dayronxd/features/auth/presentation/providers/auth_providers.dart';
import 'package:dayronxd/features/auth/presentation/widgets/auth_scaffold.dart';
import 'package:dayronxd/features/auth/presentation/widgets/firebase_notice_banner.dart';
import 'package:dayronxd/features/nova/domain/nova_mood.dart';

class ForgotPasswordScreen extends ConsumerStatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  ConsumerState<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends ConsumerState<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  bool _loading = false;
  bool _sent = false;
  String? _error;

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_loading) return;
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      await ref.read(authRepositoryProvider).sendPasswordReset(_email.text);
      if (mounted) setState(() => _sent = true);
    } on AuthFailure catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      title: 'Recupera tu acceso',
      subtitle: 'Te enviaremos un enlace para crear una contraseña nueva.',
      mood: _sent ? NovaMood.joy : NovaMood.hint,
      child: _sent
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const InlineMessage(
                  kind: InlineMessageKind.success,
                  text: 'Si ese correo tiene una cuenta, recibirás un mensaje en unos minutos. '
                      'Revisa también la carpeta de spam.',
                ),
                const SizedBox(height: 20),
                SparkButton(label: 'Volver a iniciar sesión', onPressed: () => context.go(AppRoutes.login)),
              ],
            )
          : Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const FirebaseNoticeBanner(),
                  if (_error != null) ...[
                    InlineMessage(text: _error!, kind: InlineMessageKind.error),
                    const SizedBox(height: 16),
                  ],
                  SparkTextField(
                    controller: _email,
                    label: 'Correo electrónico',
                    icon: Icons.alternate_email,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.done,
                    validator: Validators.email,
                    onSubmitted: _submit,
                    enabled: !_loading,
                  ),
                  const SizedBox(height: 20),
                  SparkButton(label: 'Enviar enlace', loading: _loading, onPressed: _submit),
                  const SizedBox(height: 8),
                  TextButton(
                    onPressed: _loading ? null : () => context.go(AppRoutes.login),
                    child: const Text('Volver a iniciar sesión'),
                  ),
                ],
              ),
            ),
    );
  }
}