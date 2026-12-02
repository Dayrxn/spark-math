import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import 'package:dayronxd/core/router/app_router.dart';
import 'package:dayronxd/core/theme/app_colors.dart';
import 'package:dayronxd/core/theme/brand.dart';
import 'package:dayronxd/core/widgets/spark_panel.dart';
import 'package:dayronxd/core/widgets/starfield_background.dart';
import 'package:dayronxd/features/nova/domain/nova_mood.dart';
import 'package:dayronxd/features/nova/presentation/nova_widget.dart';

/// Estructura común de las pantallas de cuenta.
/// La mascota solo aparece cuando reacciona a algo (un error, un aviso, una
/// confirmación); en el estado normal (`NovaMood.welcome`) no se muestra.
class AuthScaffold extends StatelessWidget {
  const AuthScaffold({
    super.key,
    required this.title,
    required this.subtitle,
    required this.child,
    this.mood = NovaMood.welcome,
    this.showBack = true,
  });

  final String title;
  final String subtitle;
  final Widget child;
  final NovaMood mood;
  final bool showBack;

  @override
  Widget build(BuildContext context) {
    final showMascot = mood != NovaMood.welcome;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        automaticallyImplyLeading: false,
        leading: showBack
            ? IconButton(
                tooltip: 'Volver',
                icon: const Icon(Icons.arrow_back_rounded),
                onPressed: () => context.go(AppRoutes.welcome),
              )
            : null,
      ),
      body: StarfieldBackground(
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 440),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('SPARK MATH', style: AppText.label),
                    const SizedBox(height: 14),
                    if (showMascot)
                      Align(
                        alignment: Alignment.centerRight,
                        child: NovaWidget(mood: mood, size: 92),
                      ),
                    Semantics(
                      header: true,
                      child: Text(title, style: AppText.display(34)),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      subtitle,
                      style: const TextStyle(color: AppColors.textSecondary, height: 1.5, fontSize: 15),
                    ),
                    const SizedBox(height: 22),
                    Container(height: 1, color: Brand.hairline),
                    const SizedBox(height: 22),
                    SparkPanel(child: child),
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
