import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:zevro/core/theme/app_theme.dart';
import 'package:zevro/providers/auth_provider.dart';

/// Two-step onboarding: welcome showcase + initial AI preference picker.
class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _pageIndex = 0;

  static const _genres = [
    'Action',
    'RPG',
    'Open World',
    'Adventure',
    'Strategy',
    'Racing',
    'Horror',
    'Sports',
    'Simulation',
    'Indie',
  ];

  static const _platforms = [
    'PC',
    'PlayStation 5',
    'Xbox',
    'Nintendo Switch',
    'Android',
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _goNext() {
    if (_pageIndex == 0) {
      _pageController.animateToPage(
        1,
        duration: const Duration(milliseconds: 320),
        curve: Curves.easeOutCubic,
      );
      return;
    }
    ref.read(onboardingProvider.notifier).markCompleted();
    context.go('/signup');
  }

  @override
  Widget build(BuildContext context) {
    final prefs = ref.watch(onboardingProvider);

    return Scaffold(
      backgroundColor: ZevroColors.lightBg,
      body: Column(
        children: [
          Expanded(
            child: PageView(
              controller: _pageController,
              onPageChanged: (idx) => setState(() => _pageIndex = idx),
              children: [
                _WelcomeHeroPage(onSignIn: () => context.go('/login')),
                _PreferencesPage(
                  genres: _genres,
                  platforms: _platforms,
                  selectedGenres: prefs.genres,
                  selectedPlatforms: prefs.platforms,
                  onToggleGenre: (g) =>
                      ref.read(onboardingProvider.notifier).toggleGenre(g),
                  onTogglePlatform: (p) =>
                      ref.read(onboardingProvider.notifier).togglePlatform(p),
                ),
              ],
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(2, (index) {
                      final active = _pageIndex == index;
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        width: active ? 22 : 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: active
                              ? ZevroColors.primary
                              : ZevroColors.borderLight,
                          borderRadius: BorderRadius.circular(99),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 18),
                  ElevatedButton(
                    onPressed: _goNext,
                    child: Text(
                      _pageIndex == 0 ? 'Get Started' : 'Continue to Sign Up',
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextButton(
                    onPressed: () {
                      ref.read(onboardingProvider.notifier).markCompleted();
                      context.go('/login');
                    },
                    child: const Text(
                      'Sign In',
                      style: TextStyle(
                        color: ZevroColors.primary,
                        fontWeight: FontWeight.w600,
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

class _WelcomeHeroPage extends StatelessWidget {
  const _WelcomeHeroPage({required this.onSignIn});

  final VoidCallback onSignIn;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Curved gaming collage header matching the mockup
        ClipPath(
          clipper: _BottomWaveClipper(),
          child: Container(
            height: 360,
            width: double.infinity,
            decoration: const BoxDecoration(gradient: AppTheme.cosmicBackground),
            padding: const EdgeInsets.fromLTRB(20, 56, 20, 44),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  alignment: WrapAlignment.center,
                  children: const [
                    _ShowcaseTile(
                      icon: Icons.explore_rounded,
                      label: 'Open World',
                      color: Color(0xFF7C3AED),
                    ),
                    _ShowcaseTile(
                      icon: Icons.shield_moon_rounded,
                      label: 'Action RPG',
                      color: Color(0xFF2563EB),
                    ),
                    _ShowcaseTile(
                      icon: Icons.sports_esports_rounded,
                      label: 'Esports',
                      color: Color(0xFFDB2777),
                    ),
                    _ShowcaseTile(
                      icon: Icons.auto_awesome_rounded,
                      label: 'AI Curated',
                      color: Color(0xFF059669),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const Spacer(),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            children: const [
              Text(
                'Your Gaming\nDiscovery Hub',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  height: 1.15,
                  letterSpacing: -0.6,
                  color: ZevroColors.textPrimary,
                ),
              ),
              SizedBox(height: 12),
              Text(
                'Get personalized recommendations, explore new games, track your library, and stay updated.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14.5,
                  height: 1.45,
                  color: ZevroColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
        const Spacer(),
      ],
    );
  }
}

class _PreferencesPage extends StatelessWidget {
  const _PreferencesPage({
    required this.genres,
    required this.platforms,
    required this.selectedGenres,
    required this.selectedPlatforms,
    required this.onToggleGenre,
    required this.onTogglePlatform,
  });

  final List<String> genres;
  final List<String> platforms;
  final List<String> selectedGenres;
  final List<String> selectedPlatforms;
  final ValueChanged<String> onToggleGenre;
  final ValueChanged<String> onTogglePlatform;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Tune Your AI Taste',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.5,
                color: ZevroColors.textPrimary,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Pick genres and platforms you enjoy so Zevro can personalize recommendations from day one.',
              style: TextStyle(
                fontSize: 14,
                height: 1.4,
                color: ZevroColors.textSecondary,
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Favorite Genres',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: ZevroColors.textPrimary,
              ),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: genres.map((genre) {
                final selected = selectedGenres.contains(genre);
                return FilterChip(
                  label: Text(genre),
                  selected: selected,
                  onSelected: (_) => onToggleGenre(genre),
                  labelStyle: TextStyle(
                    color: selected ? Colors.white : ZevroColors.textPrimary,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                  checkmarkColor: Colors.white,
                );
              }).toList(),
            ),
            const SizedBox(height: 24),
            const Text(
              'Preferred Platforms',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: ZevroColors.textPrimary,
              ),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: platforms.map((platform) {
                final selected = selectedPlatforms.contains(platform);
                return FilterChip(
                  label: Text(platform),
                  selected: selected,
                  onSelected: (_) => onTogglePlatform(platform),
                  labelStyle: TextStyle(
                    color: selected ? Colors.white : ZevroColors.textPrimary,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                  checkmarkColor: Colors.white,
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class _ShowcaseTile extends StatelessWidget {
  const _ShowcaseTile({
    required this.icon,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 132,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.22),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withValues(alpha: 0.16)),
      ),
      child: Column(
        children: [
          Icon(icon, color: Colors.white, size: 28),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _BottomWaveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path()
      ..lineTo(0, size.height - 42)
      ..quadraticBezierTo(
        size.width * 0.5,
        size.height + 16,
        size.width,
        size.height - 42,
      )
      ..lineTo(size.width, 0)
      ..close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
