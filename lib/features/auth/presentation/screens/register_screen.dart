import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:dayronxd/core/router/app_router.dart';
import 'package:dayronxd/core/theme/app_colors.dart';
import 'package:dayronxd/core/utils/validators.dart';
import 'package:dayronxd/core/widgets/inline_message.dart';
import 'package:dayronxd/core/widgets/spark_button.dart';
import 'package:dayronxd/core/widgets/spark_text_field.dart';
import 'package:dayronxd/features/auth/domain/auth_failure.dart';
import 'package:dayronxd/features/auth/presentation/providers/auth_providers.dart';
import 'package:dayronxd/features/auth/presentation/widgets/auth_scaffold.dart';
import 'package:dayronxd/features/auth/presentation/widgets/firebase_notice_banner.dart';
import 'package:dayronxd/features/nova/domain/nova_mood.dart';

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  bool _loading = false;
  String? _error;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    _confirm.dispose();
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
      await ref.read(authRepositoryProvider).signUp(
            email: _email.text,
            password: _password.text,
            displayName: _name.text,
          );
      // El router llevará a /verify automáticamente.
    } on AuthFailure catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      title: 'Crea tu cuenta',
      subtitle: 'Tu progreso quedará guardado y será solo tuyo.',
      mood: _error != null ? NovaMood.encouragement : NovaMood.curiosity,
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
                controller: _name,
                label: 'Nombre o apodo',
                icon: Icons.person_outline,
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.nickname],
                validator: Validators.displayName,
                enabled: !_loading,
              ),
              const SizedBox(height: 16),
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
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.newPassword],
                validator: Validators.password,
                enabled: !_loading,
              ),
              const Padding(
                padding: EdgeInsets.only(top: 6, left: 4),
                child: Text(
                  'Mínimo 8 caracteres, con letras y números.',
                  style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
                ),
              ),
              const SizedBox(height: 16),
              SparkTextField(
                controller: _confirm,
                label: 'Repite la contraseña',
                icon: Icons.lock_reset_outlined,
                obscure: true,
                textInputAction: TextInputAction.done,
                validator: (v) => Validators.confirmPassword(v, _password.text),
                onSubmitted: _submit,
                enabled: !_loading,
              ),
              const SizedBox(height: 24),
              SparkButton(label: 'Crear cuenta', loading: _loading, onPressed: _submit),
              const SizedBox(height: 8),
              TextButton(
                onPressed: _loading ? null : () => context.go(AppRoutes.login),
                child: const Text('¿Ya tienes cuenta? Inicia sesión'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}