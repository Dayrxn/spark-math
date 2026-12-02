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

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _loading = false;
  String? _error;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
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
      await ref.read(authRepositoryProvider).signIn(
            email: _email.text,
            password: _password.text,
          );
      // Si todo sale bien, el router redirige solo.
    } on AuthFailure catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      title: 'Bienvenido de nuevo',
      subtitle: 'Entra para continuar tu expedición matemática.',
      mood: _error != null ? NovaMood.encouragement : NovaMood.welcome,
      child: Form(
        key: _formKey,
        child: AutofillGroup(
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
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.email],
                validator: Validators.email,
                enabled: !_loading,
              ),
              const SizedBox(height: 16),
              SparkTextField(
                controller: _password,
                label: 'Contraseña',
                icon: Icons.lock_outline,
                obscure: true,
                textInputAction: TextInputAction.done,
                autofillHints: const [AutofillHints.password],
                validator: Validators.loginPassword,
                onSubmitted: _submit,
                enabled: !_loading,
              ),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: _loading ? null : () => context.go(AppRoutes.forgot),
                  child: const Text('¿Olvidaste tu contraseña?'),
                ),
              ),
              const SizedBox(height: 8),
              SparkButton(label: 'Entrar', loading: _loading, onPressed: _submit),
              const SizedBox(height: 8),
              TextButton(
                onPressed: _loading ? null : () => context.go(AppRoutes.register),
                child: const Text('¿No tienes cuenta? Crea una'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}