import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:zevro/core/theme/app_theme.dart';
import 'package:zevro/core/widgets/zevro_logo.dart';
import 'package:zevro/providers/auth_provider.dart';

/// Cosmic dark splash screen shown on startup while checking Firebase session.
class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key, this.autoNavigate = true});

  final bool autoNavigate;

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fadeIn;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..forward();
    _fadeIn = CurvedAnimation(parent: _controller, curve: Curves.easeOut);

    if (widget.autoNavigate) {
      _timer = Timer(const Duration(milliseconds: 1700), _resolveNextRoute);
    }
  }

  Future<void> _resolveNextRoute() async {
    if (!mounted) return;
    final authService = ref.read(authServiceProvider);
    final user = authService.currentUser;
    if (user == null) {
      context.go('/onboarding');
      return;
    }

    try {
      final isAdmin = await authService.hasAdminClaim();
      if (!mounted) return;
      context.go(isAdmin ? '/admin/dashboard' : '/user/home');
    } catch (_) {
      if (!mounted) return;
      context.go('/login');
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(gradient: AppTheme.cosmicBackground),
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Subtle cosmic purple aura behind the brand mark
            Container(
              width: 260,
              height: 260,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    ZevroColors.primary.withValues(alpha: 0.35),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
            FadeTransition(
              opacity: _fadeIn,
              child: const Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ZevroLogo(
                    size: 88,
                    onDark: true,
                    subtitle: 'Discover. Play. Enjoy.',
                  ),
                  SizedBox(height: 36),
                  SizedBox(
                    width: 26,
                    height: 26,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.4,
                      color: ZevroColors.primaryLight,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
