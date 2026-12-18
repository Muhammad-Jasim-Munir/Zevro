import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:zevro/core/theme/app_theme.dart';

/// Main User Panel shell with the 5 bottom-navigation destinations.
class UserShell extends StatelessWidget {
  const UserShell({
    super.key,
    required this.navigationShell,
  });

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ZevroColors.lightBg,
      body: navigationShell,
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: ZevroColors.cardLight,
          border: Border(top: BorderSide(color: ZevroColors.borderLight)),
        ),
        child: NavigationBar(
          selectedIndex: navigationShell.currentIndex,
          backgroundColor: ZevroColors.cardLight,
          indicatorColor: ZevroColors.primarySoft,
          labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
          onDestinationSelected: (index) {
            navigationShell.goBranch(
              index,
              initialLocation: index == navigationShell.currentIndex,
            );
          },
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home_rounded, color: ZevroColors.primary),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.search_rounded),
              selectedIcon: Icon(Icons.search_rounded, color: ZevroColors.primary),
              label: 'Discover',
            ),
            NavigationDestination(
              icon: Icon(Icons.article_outlined),
              selectedIcon: Icon(Icons.article_rounded, color: ZevroColors.primary),
              label: 'News',
            ),
            NavigationDestination(
              icon: Icon(Icons.bookmarks_outlined),
              selectedIcon: Icon(Icons.bookmarks_rounded, color: ZevroColors.primary),
              label: 'Library',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline_rounded),
              selectedIcon: Icon(Icons.person_rounded, color: ZevroColors.primary),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
