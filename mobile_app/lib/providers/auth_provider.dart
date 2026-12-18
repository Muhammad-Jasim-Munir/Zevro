import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zevro/models/app_user.dart';
import 'package:zevro/services/auth_service.dart';

final authServiceProvider = Provider<AuthService>((ref) => AuthService());

final authStateProvider = StreamProvider<User?>((ref) {
  return ref.watch(authServiceProvider).authStateChanges;
});

final currentAppUserProvider = FutureProvider<AppUser?>((ref) async {
  final authUser = ref.watch(authStateProvider).valueOrNull;
  if (authUser == null) return null;
  return ref.read(authServiceProvider).fetchCurrentAppUser();
});

/// Holds onboarding selections before/during first login or signup.
class OnboardingPreferences {
  const OnboardingPreferences({
    this.genres = const [],
    this.platforms = const [],
    this.completed = false,
  });

  final List<String> genres;
  final List<String> platforms;
  final bool completed;

  OnboardingPreferences copyWith({
    List<String>? genres,
    List<String>? platforms,
    bool? completed,
  }) {
    return OnboardingPreferences(
      genres: genres ?? this.genres,
      platforms: platforms ?? this.platforms,
      completed: completed ?? this.completed,
    );
  }
}

class OnboardingNotifier extends StateNotifier<OnboardingPreferences> {
  OnboardingNotifier() : super(const OnboardingPreferences());

  void toggleGenre(String genre) {
    final updated = List<String>.from(state.genres);
    if (updated.contains(genre)) {
      updated.remove(genre);
    } else {
      updated.add(genre);
    }
    state = state.copyWith(genres: updated);
  }

  void togglePlatform(String platform) {
    final updated = List<String>.from(state.platforms);
    if (updated.contains(platform)) {
      updated.remove(platform);
    } else {
      updated.add(platform);
    }
    state = state.copyWith(platforms: updated);
  }

  void markCompleted() {
    state = state.copyWith(completed: true);
  }
}

final onboardingProvider =
    StateNotifierProvider<OnboardingNotifier, OnboardingPreferences>(
  (ref) => OnboardingNotifier(),
);
