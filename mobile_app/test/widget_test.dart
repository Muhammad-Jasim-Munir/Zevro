import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zevro/core/theme/app_theme.dart';
import 'package:zevro/features/authentication/presentation/admin_login_screen.dart';
import 'package:zevro/features/authentication/presentation/onboarding_screen.dart';
import 'package:zevro/features/authentication/presentation/splash_screen.dart';
import 'package:zevro/features/authentication/presentation/user_login_screen.dart';

Widget _wrap(Widget child) {
  return ProviderScope(
    child: MaterialApp(
      theme: AppTheme.lightTheme,
      home: child,
    ),
  );
}

void main() {
  testWidgets('SplashScreen renders Zevro branding', (tester) async {
    await tester.pumpWidget(_wrap(const SplashScreen(autoNavigate: false)));
    expect(find.text('Zevro'), findsOneWidget);
    expect(find.text('Discover. Play. Enjoy.'), findsOneWidget);
  });

  testWidgets('OnboardingScreen renders welcome and advances to preferences',
      (tester) async {
    await tester.pumpWidget(_wrap(const OnboardingScreen()));
    expect(find.text('Your Gaming\nDiscovery Hub'), findsOneWidget);
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();
    expect(find.text('Tune Your AI Taste'), findsOneWidget);
  });

  testWidgets('UserLoginScreen renders login fields and admin link',
      (tester) async {
    await tester.pumpWidget(_wrap(const UserLoginScreen()));
    expect(find.text('Welcome Back'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);
    expect(find.text('Admin Panel Login'), findsOneWidget);
  });

  testWidgets('AdminLoginScreen renders secure access screen', (tester) async {
    await tester.pumpWidget(_wrap(const AdminLoginScreen()));
    expect(find.text('Zevro'), findsOneWidget);
    expect(find.text('Admin'), findsOneWidget);
    expect(find.text('Secure Access'), findsOneWidget);
    expect(find.text('Back to App'), findsOneWidget);
  });
}
