import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/routing/app_router.dart';

/// Shared scaffold with navigation destinations.
final class AppScaffold extends StatelessWidget {
  /// Creates a scaffold.
  const AppScaffold({
    required this.title,
    required this.child,
    this.actions = const [],
    super.key,
  });

  /// App bar title.
  final String title;

  /// Main page content.
  final Widget child;

  /// App bar actions.
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title), actions: actions),
      drawer: NavigationDrawer(
        children: const [
          _DrawerDestination('Translator', Icons.translate, AppRoutes.home),
          _DrawerDestination(
            'Conversation',
            Icons.forum_outlined,
            AppRoutes.conversation,
          ),
          _DrawerDestination('History', Icons.history, AppRoutes.history),
          _DrawerDestination(
            'Favorites',
            Icons.star_border,
            AppRoutes.favorites,
          ),
          _DrawerDestination('Downloads', Icons.download, AppRoutes.downloads),
          _DrawerDestination('Settings', Icons.tune, AppRoutes.settings),
          _DrawerDestination('About', Icons.info_outline, AppRoutes.about),
        ],
      ),
      body: SafeArea(child: child),
    );
  }
}

final class _DrawerDestination extends StatelessWidget {
  const _DrawerDestination(this.label, this.icon, this.route);

  final String label;
  final IconData icon;
  final String route;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon),
      title: Text(label),
      onTap: () => context.go(route),
    );
  }
}
