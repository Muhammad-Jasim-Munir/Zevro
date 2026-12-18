import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:zevro/features/admin_panel/presentation/admin_shell.dart';
import 'package:zevro/features/authentication/presentation/admin_login_screen.dart';
import 'package:zevro/features/authentication/presentation/onboarding_screen.dart';
import 'package:zevro/features/authentication/presentation/splash_screen.dart';
import 'package:zevro/features/authentication/presentation/user_login_screen.dart';
import 'package:zevro/features/authentication/presentation/user_signup_screen.dart';
import 'package:zevro/features/user_panel/presentation/discover_tab_screen.dart';
import 'package:zevro/features/user_panel/presentation/home_tab_screen.dart';
import 'package:zevro/features/user_panel/presentation/library_tab_screen.dart';
import 'package:zevro/features/user_panel/presentation/news_tab_screen.dart';
import 'package:zevro/features/user_panel/presentation/profile_tab_screen.dart';
import 'package:zevro/features/user_panel/presentation/user_shell.dart';
import 'package:zevro/providers/auth_provider.dart';

class _RouterRefreshNotifier extends ChangeNotifier {
  _RouterRefreshNotifier(Ref ref) {
    ref.listen(authStateProvider, (_, _) => notifyListeners());
    ref.listen(currentAppUserProvider, (_, _) => notifyListeners());
  }
}

final appRouterProvider = Provider<GoRouter>((ref) {
  final refreshNotifier = _RouterRefreshNotifier(ref);

  return GoRouter(
    initialLocation: '/splash',
    refreshListenable: refreshNotifier,
    redirect: (context, state) {
      final location = state.matchedLocation;
      final authUser = ref.read(authStateProvider).valueOrNull ??
          ref.read(authServiceProvider).currentUser;
      final appUser = ref.read(currentAppUserProvider).valueOrNull;

      final isProtectedUser = location.startsWith('/user');
      final isProtectedAdmin = location.startsWith('/admin/');

      if (authUser == null) {
        if (isProtectedAdmin) return '/admin-login';
        if (isProtectedUser) return '/login';
        return null;
      }

      // Block non-admin accounts from accessing Admin routes even via deep links.
      if (isProtectedAdmin && appUser != null && !appUser.isAdmin) {
        return '/user/home';
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const UserLoginScreen(),
      ),
      GoRoute(
        path: '/signup',
        builder: (context, state) => const UserSignupScreen(),
      ),
      GoRoute(
        path: '/admin-login',
        builder: (context, state) => const AdminLoginScreen(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            UserShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/user/home',
                builder: (context, state) => const HomeTabScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/user/discover',
                builder: (context, state) => const DiscoverTabScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/user/news',
                builder: (context, state) => const NewsTabScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/user/library',
                builder: (context, state) => const LibraryTabScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/user/profile',
                builder: (context, state) => const ProfileTabScreen(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/admin/dashboard',
        builder: (context, state) => const AdminShellScreen(),
      ),
    ],
  );
});
