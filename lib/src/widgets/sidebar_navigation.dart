import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../navigation/app_screens.dart';

class SidebarNavigation extends StatelessWidget {
  final GoRouter router;
  const SidebarNavigation({super.key, required this.router});
  @override
  Widget build(BuildContext context) {
    final screens = AppScreen.values.where((s) => s.showInSidebar).toList();
    final route = GoRouterState.of(context).uri.path;
    final selected = screens.indexWhere((s) => s.route == route);
    return NavigationRail(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      selectedIndex: selected < 0 ? null : selected,
      onDestinationSelected: (index) => router.go(screens[index].route),
      labelType: NavigationRailLabelType.all,
      destinations: screens.map((s) => NavigationRailDestination(
        icon: Icon(s.icon), label: Text(s.title),
      )).toList(),
    );
  }
}
