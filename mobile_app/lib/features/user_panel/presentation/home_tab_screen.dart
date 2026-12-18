import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:zevro/core/theme/app_theme.dart';
import 'package:zevro/providers/auth_provider.dart';

/// User Home dashboard matching the Zevro discovery mockup.
class HomeTabScreen extends ConsumerWidget {
  const HomeTabScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userAsync = ref.watch(currentAppUserProvider);
    final genres = userAsync.valueOrNull?.preferredGenres ?? const [];

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        children: [
          Row(
            children: [
              const Text(
                'Zevro',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.6,
                  color: ZevroColors.textPrimary,
                ),
              ),
              const Spacer(),
              IconButton(
                onPressed: () => context.go('/user/discover'),
                icon: const Icon(Icons.search_rounded),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.notifications_none_rounded),
              ),
            ],
          ),
          const SizedBox(height: 10),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _QuickPill(label: 'For You', selected: true, onTap: () {}),
                const SizedBox(width: 8),
                _QuickPill(
                  label: 'Discover',
                  selected: false,
                  onTap: () => context.go('/user/discover'),
                ),
                const SizedBox(width: 8),
                _QuickPill(
                  label: 'News',
                  selected: false,
                  onTap: () => context.go('/user/news'),
                ),
                const SizedBox(width: 8),
                _QuickPill(
                  label: 'Library',
                  selected: false,
                  onTap: () => context.go('/user/library'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: AppTheme.cosmicBackground,
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: ZevroColors.primary.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'Recommended for You',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                const Text(
                  'AI Personalized Feed Ready',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 21,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  genres.isEmpty
                      ? 'Add games from the Admin Catalog or pick genres in Profile to see tailored picks.'
                      : 'Tuned for: ${genres.take(3).join(' • ')}',
                  style: const TextStyle(
                    color: ZevroColors.textMutedDark,
                    fontSize: 13,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: 148,
                  child: ElevatedButton(
                    onPressed: () => context.go('/user/discover'),
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(140, 42),
                    ),
                    child: const Text('Explore Games'),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Trending Games',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: ZevroColors.textPrimary,
                ),
              ),
              TextButton(
                onPressed: () => context.go('/user/discover'),
                child: const Text('See All ->'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Row(
                children: const [
                  Icon(
                    Icons.videogame_asset_outlined,
                    size: 32,
                    color: ZevroColors.primary,
                  ),
                  SizedBox(width: 14),
                  Expanded(
                    child: Text(
                      'Live Firestore game catalog cards will appear here in the next milestone.',
                      style: TextStyle(
                        fontSize: 13.5,
                        color: ZevroColors.textSecondary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickPill extends StatelessWidget {
  const _QuickPill({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? ZevroColors.primary : ZevroColors.cardLight,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selected ? ZevroColors.primary : ZevroColors.borderLight,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.white : ZevroColors.textSecondary,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
