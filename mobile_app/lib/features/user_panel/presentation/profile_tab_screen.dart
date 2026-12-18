import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:zevro/core/theme/app_theme.dart';
import 'package:zevro/providers/auth_provider.dart';

/// User Profile screen matching the stats row + menu list + logout mockup.
class ProfileTabScreen extends ConsumerWidget {
  const ProfileTabScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userAsync = ref.watch(currentAppUserProvider);
    final user = userAsync.valueOrNull;

    return Scaffold(
      backgroundColor: ZevroColors.lightBg,
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.settings_outlined),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          Column(
            children: [
              CircleAvatar(
                radius: 42,
                backgroundColor: ZevroColors.primarySoft,
                child: Text(
                  (user?.displayName.isNotEmpty ?? false)
                      ? user!.displayName[0].toUpperCase()
                      : 'Z',
                  style: const TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w800,
                    color: ZevroColors.primary,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                user?.displayName ?? 'Zevro Gamer',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: ZevroColors.textPrimary,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                user?.email ?? '',
                style: const TextStyle(
                  fontSize: 13.5,
                  color: ZevroColors.textSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: const [
              Expanded(child: _StatTile(value: '0', label: 'Games')),
              SizedBox(width: 10),
              Expanded(child: _StatTile(value: '0', label: 'Wishlist')),
              SizedBox(width: 10),
              Expanded(child: _StatTile(value: '--', label: 'Avg Rating')),
            ],
          ),
          if (user != null && user.preferredGenres.isNotEmpty) ...[
            const SizedBox(height: 18),
            const Text(
              'Favorite Genres',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: ZevroColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: user.preferredGenres
                  .map((g) => Chip(label: Text(g)))
                  .toList(),
            ),
          ],
          const SizedBox(height: 20),
          Card(
            child: Column(
              children: [
                _ProfileMenuTile(
                  icon: Icons.person_outline_rounded,
                  title: 'My Profile & Preferences',
                  onTap: () => context.go('/onboarding'),
                ),
                const Divider(height: 1, color: ZevroColors.borderLight),
                _ProfileMenuTile(
                  icon: Icons.link_rounded,
                  title: 'Linked Accounts',
                  onTap: () {},
                ),
                const Divider(height: 1, color: ZevroColors.borderLight),
                _ProfileMenuTile(
                  icon: Icons.help_outline_rounded,
                  title: 'Help & Support',
                  onTap: () {},
                ),
                const Divider(height: 1, color: ZevroColors.borderLight),
                _ProfileMenuTile(
                  icon: Icons.info_outline_rounded,
                  title: 'About Zevro',
                  onTap: () {},
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Card(
            color: ZevroColors.dangerSoft,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: BorderSide(color: ZevroColors.danger.withValues(alpha: 0.25)),
            ),
            child: ListTile(
              leading: const Icon(Icons.logout_rounded, color: ZevroColors.danger),
              title: const Text(
                'Logout',
                style: TextStyle(
                  color: ZevroColors.danger,
                  fontWeight: FontWeight.w700,
                ),
              ),
              onTap: () async {
                await ref.read(authServiceProvider).signOut();
                if (!context.mounted) return;
                context.go('/login');
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: ZevroColors.textPrimary,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                color: ZevroColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileMenuTile extends StatelessWidget {
  const _ProfileMenuTile({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: ZevroColors.textPrimary, size: 21),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 14.5,
          fontWeight: FontWeight.w600,
          color: ZevroColors.textPrimary,
        ),
      ),
      trailing: const Icon(
        Icons.chevron_right_rounded,
        color: ZevroColors.textSecondary,
      ),
      onTap: onTap,
    );
  }
}
