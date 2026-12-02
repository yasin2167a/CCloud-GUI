import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../navigation/app_screens.dart';
import 'sidebar_navigation.dart';

class AppShell extends StatelessWidget {
  final Widget child;
  const AppShell({super.key, required this.child});
  @override
  Widget build(BuildContext context) {
    final screens = AppScreen.values.where((s) => s.showInSidebar).toList();
    final route = GoRouterState.of(context).uri.path;
    final selected = screens.indexWhere((s) => s.route == route);
    return LayoutBuilder(builder: (context, constraints) {
      final compact = constraints.maxWidth < 700;
      return Scaffold(
        body: SafeArea(child: FocusTraversalGroup(child: compact ? child : Row(children: [
          SidebarNavigation(router: GoRouter.of(context)),
          const VerticalDivider(width: 1),
          Expanded(child: child),
        ]))),
        bottomNavigationBar: compact ? SafeArea(child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(children: [
            for (var i = 0; i < screens.length; i++)
              TextButton.icon(
                onPressed: () => context.go(screens[i].route),
                icon: Icon(screens[i].icon, color: i == selected ? Colors.redAccent : null),
                label: Text(screens[i].title),
              ),
          ]),
        )) : null,
      );
    });
  }
}
