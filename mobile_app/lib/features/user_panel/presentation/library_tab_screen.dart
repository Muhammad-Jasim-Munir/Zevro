import 'package:flutter/material.dart';
import 'package:zevro/core/theme/app_theme.dart';

/// Personal game library & wishlist shell with All / Played / Wishlist tabs.
class LibraryTabScreen extends StatelessWidget {
  const LibraryTabScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: ZevroColors.lightBg,
        appBar: AppBar(
          title: const Text('My Library'),
          bottom: const TabBar(
            labelColor: ZevroColors.primary,
            unselectedLabelColor: ZevroColors.textSecondary,
            indicatorColor: ZevroColors.primary,
            tabs: [
              Tab(text: 'All'),
              Tab(text: 'Played'),
              Tab(text: 'Wishlist'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            _LibraryEmptyState(label: 'All saved games'),
            _LibraryEmptyState(label: 'Games you are playing or completed'),
            _LibraryEmptyState(label: 'Games on your wishlist'),
          ],
        ),
      ),
    );
  }
}

class _LibraryEmptyState extends StatelessWidget {
  const _LibraryEmptyState({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Text(
          '$label will sync from Firestore `users/{uid}/library`.',
          textAlign: TextAlign.center,
          style: const TextStyle(color: ZevroColors.textSecondary),
        ),
      ),
    );
  }
}
