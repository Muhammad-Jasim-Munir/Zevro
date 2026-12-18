import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:zevro/core/theme/app_theme.dart';
import 'package:zevro/core/widgets/zevro_logo.dart';
import 'package:zevro/providers/auth_provider.dart';

/// Separated Admin Panel shell with dark cosmic sidebar drawer and KPI grid.
class AdminShellScreen extends ConsumerStatefulWidget {
  const AdminShellScreen({super.key});

  @override
  ConsumerState<AdminShellScreen> createState() => _AdminShellScreenState();
}

class _AdminShellScreenState extends ConsumerState<AdminShellScreen> {
  int _selectedSection = 0;

  static const _sections = [
    _AdminSection('Dashboard', Icons.dashboard_rounded),
    _AdminSection('Users', Icons.people_outline_rounded),
    _AdminSection('Reviews', Icons.rate_review_outlined),
    _AdminSection('Analytics', Icons.analytics_outlined),
    _AdminSection('Catalog', Icons.videogame_asset_outlined),
    _AdminSection('News CMS', Icons.article_outlined),
    _AdminSection('Settings', Icons.settings_outlined),
  ];

  @override
  Widget build(BuildContext context) {
    final currentSection = _sections[_selectedSection];

    return Scaffold(
      backgroundColor: ZevroColors.lightBg,
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(currentSection.label),
            const Text(
              'Welcome, Admin',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: ZevroColors.textSecondary,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none_rounded),
          ),
        ],
      ),
      drawer: Drawer(
        backgroundColor: ZevroColors.darkBg,
        child: SafeArea(
          child: Column(
            children: [
              const Padding(
                padding: EdgeInsets.fromLTRB(20, 18, 20, 18),
                child: Row(
                  children: [
                    ZevroLogo(size: 36, showWordmark: false, onDark: true),
                    SizedBox(width: 12),
                    Text(
                      'Zevro Admin',
                      style: TextStyle(
                        color: ZevroColors.textOnDark,
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(color: ZevroColors.darkBorder, height: 1),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: _sections.length,
                  itemBuilder: (context, index) {
                    final item = _sections[index];
                    final selected = index == _selectedSection;
                    return Container(
                      margin: const EdgeInsets.only(bottom: 4),
                      decoration: BoxDecoration(
                        color: selected
                            ? ZevroColors.primary
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: ListTile(
                        leading: Icon(
                          item.icon,
                          color: selected
                              ? Colors.white
                              : ZevroColors.textMutedDark,
                          size: 20,
                        ),
                        title: Text(
                          item.label,
                          style: TextStyle(
                            color: selected
                                ? Colors.white
                                : ZevroColors.textMutedDark,
                            fontSize: 14,
                            fontWeight:
                                selected ? FontWeight.w700 : FontWeight.w500,
                          ),
                        ),
                        onTap: () {
                          setState(() => _selectedSection = index);
                          Navigator.pop(context);
                        },
                      ),
                    );
                  },
                ),
              ),
              const Divider(color: ZevroColors.darkBorder, height: 1),
              ListTile(
                leading:
                    const Icon(Icons.logout_rounded, color: ZevroColors.danger),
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
                  context.go('/admin-login');
                },
              ),
            ],
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: _selectedSection == 0
            ? const _AdminDashboardBody()
            : Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Text(
                    '${currentSection.label} management will connect to Firestore in the Admin CRUD milestone.',
                    style: const TextStyle(color: ZevroColors.textSecondary),
                  ),
                ),
              ),
      ),
    );
  }
}

class _AdminDashboardBody extends StatelessWidget {
  const _AdminDashboardBody();

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.35,
          children: const [
            _KpiCard(
              icon: Icons.people_alt_rounded,
              iconColor: ZevroColors.primary,
              value: '0',
              label: 'Total Users',
            ),
            _KpiCard(
              icon: Icons.sports_esports_rounded,
              iconColor: ZevroColors.success,
              value: '0',
              label: 'Games',
            ),
            _KpiCard(
              icon: Icons.star_rounded,
              iconColor: ZevroColors.warning,
              value: '--',
              label: 'Avg Rating',
            ),
            _KpiCard(
              icon: Icons.trending_up_rounded,
              iconColor: ZevroColors.primaryLight,
              value: '--',
              label: 'Interactions',
            ),
          ],
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Platform Overview',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: ZevroColors.textPrimary,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'Live counts, user moderation, review approval, catalog CRUD, and system settings will populate as data is added.',
                  style: TextStyle(
                    fontSize: 13.5,
                    color: ZevroColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _KpiCard extends StatelessWidget {
  const _KpiCard({
    required this.icon,
    required this.iconColor,
    required this.value,
    required this.label,
  });

  final IconData icon;
  final Color iconColor;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(icon, color: iconColor, size: 24),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: ZevroColors.textPrimary,
                  ),
                ),
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 12.5,
                    color: ZevroColors.textSecondary,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _AdminSection {
  const _AdminSection(this.label, this.icon);

  final String label;
  final IconData icon;
}
