import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import 'package:dayronxd/core/layout/breakpoints.dart';
import 'package:dayronxd/core/router/app_router.dart';
import 'package:dayronxd/core/widgets/spark_logo.dart';
import 'package:dayronxd/core/widgets/starfield_background.dart';

class _Destination {
  const _Destination(this.path, this.label, this.icon, this.selectedIcon);
  final String path;
  final String label;
  final IconData icon;
  final IconData selectedIcon;
}

const _destinations = [
  _Destination(AppRoutes.home, 'Explorar', Icons.explore_outlined, Icons.explore),
  _Destination(AppRoutes.academy, 'IB Academy', Icons.school_outlined, Icons.school),
  _Destination(AppRoutes.lab, 'Math Lab', Icons.science_outlined, Icons.science),
  _Destination(AppRoutes.profile, 'Perfil', Icons.person_outline, Icons.person),
];

/// Contenedor adaptable: barra inferior (móvil) o riel lateral (tablet/escritorio).
class SparkShell extends StatelessWidget {
  const SparkShell({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).matchedLocation;
    final found = _destinations.indexWhere((d) => location.startsWith(d.path));
    final index = found < 0 ? 0 : found;
    void select(int i) => context.go(_destinations[i].path);

    final content = StarfieldBackground(child: child);

    if (Breakpoints.isCompact(context)) {
      return Scaffold(
        body: content,
        bottomNavigationBar: NavigationBar(
          selectedIndex: index,
          onDestinationSelected: select,
          destinations: [
            for (final d in _destinations)
              NavigationDestination(icon: Icon(d.icon), selectedIcon: Icon(d.selectedIcon), label: d.label),
          ],
        ),
      );
    }

    final extended = Breakpoints.isExpanded(context);
    return Scaffold(
      body: Row(
        children: [
          SafeArea(
            child: NavigationRail(
              selectedIndex: index,
              onDestinationSelected: select,
              extended: extended,
              labelType: extended ? NavigationRailLabelType.none : NavigationRailLabelType.all,
              leading: Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: extended
                    ? const SparkLogo(fontSize: 20)
                    : const Icon(Icons.bolt, size: 28),
              ),
              destinations: [
                for (final d in _destinations)
                  NavigationRailDestination(
                    icon: Icon(d.icon),
                    selectedIcon: Icon(d.selectedIcon),
                    label: Text(d.label),
                  ),
              ],
            ),
          ),
          const VerticalDivider(width: 1),
          Expanded(child: content),
        ],
      ),
    );
  }
}