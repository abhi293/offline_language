import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../ui/screens/about/about_screen.dart';
import '../../ui/screens/conversation/conversation_screen.dart';
import '../../ui/screens/downloads/downloads_screen.dart';
import '../../ui/screens/favorites/favorites_screen.dart';
import '../../ui/screens/history/history_screen.dart';
import '../../ui/screens/home/home_screen.dart';
import '../../ui/screens/settings/settings_screen.dart';
import '../../ui/screens/splash/splash_screen.dart';

/// Stable application route paths.
final class AppRoutes {
  const AppRoutes._();

  /// Splash route.
  static const splash = '/';

  /// Home route.
  static const home = '/home';

  /// Conversation route.
  static const conversation = '/conversation';

  /// History route.
  static const history = '/history';

  /// Favorites route.
  static const favorites = '/favorites';

  /// Downloads route.
  static const downloads = '/downloads';

  /// Settings route.
  static const settings = '/settings';

  /// About route.
  static const about = '/about';
}

/// Router for all primary screens.
final appRouter = GoRouter(
  routes: [
    GoRoute(
      path: AppRoutes.splash,
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: AppRoutes.home,
      pageBuilder: _page((context, state) => const HomeScreen()),
    ),
    GoRoute(
      path: AppRoutes.conversation,
      pageBuilder: _page((context, state) => const ConversationScreen()),
    ),
    GoRoute(
      path: AppRoutes.history,
      pageBuilder: _page((context, state) => const HistoryScreen()),
    ),
    GoRoute(
      path: AppRoutes.favorites,
      pageBuilder: _page((context, state) => const FavoritesScreen()),
    ),
    GoRoute(
      path: AppRoutes.downloads,
      pageBuilder: _page((context, state) => const DownloadsScreen()),
    ),
    GoRoute(
      path: AppRoutes.settings,
      pageBuilder: _page((context, state) => const SettingsScreen()),
    ),
    GoRoute(
      path: AppRoutes.about,
      pageBuilder: _page((context, state) => const AboutScreen()),
    ),
  ],
);

CustomTransitionPage<void> Function(BuildContext, GoRouterState) _page(
  Widget Function(BuildContext, GoRouterState) builder,
) {
  return (context, state) => CustomTransitionPage<void>(
    key: state.pageKey,
    child: builder(context, state),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return FadeTransition(opacity: animation, child: child);
    },
  );
}
