import 'package:flutter/material.dart';
import 'package:zevro/core/theme/app_theme.dart';

/// Discover & Search screen shell (ready for Firestore catalog & filters).
class DiscoverTabScreen extends StatelessWidget {
  const DiscoverTabScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ZevroColors.lightBg,
      appBar: AppBar(title: const Text('Discover')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              decoration: InputDecoration(
                hintText: 'Search games, genres, studios...',
                prefixIcon: const Icon(Icons.search_rounded),
              ),
            ),
            const SizedBox(height: 20),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: const Text(
                  'Search, genre filters, and platform filters will connect to Cloud Firestore `games` in Milestone 3.',
                  style: TextStyle(color: ZevroColors.textSecondary),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
