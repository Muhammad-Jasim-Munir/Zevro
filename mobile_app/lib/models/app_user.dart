import 'package:cloud_firestore/cloud_firestore.dart';

/// Authenticated Zevro user profile paired with Firebase Auth role claims.
class AppUser {
  const AppUser({
    required this.uid,
    required this.email,
    required this.displayName,
    this.preferredGenres = const [],
    this.preferredPlatforms = const [],
    this.isDisabled = false,
    this.isAdmin = false,
  });

  final String uid;
  final String email;
  final String displayName;
  final List<String> preferredGenres;
  final List<String> preferredPlatforms;
  final bool isDisabled;
  final bool isAdmin;

  factory AppUser.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> doc, {
    required bool isAdmin,
    String fallbackEmail = '',
    String fallbackName = '',
  }) {
    final data = doc.data() ?? const <String, dynamic>{};
    return AppUser(
      uid: doc.id,
      email: (data['email'] as String?) ?? fallbackEmail,
      displayName: (data['displayName'] as String?) ?? fallbackName,
      preferredGenres: List<String>.from(
        data['preferredGenres'] as List? ?? const [],
      ),
      preferredPlatforms: List<String>.from(
        data['preferredPlatforms'] as List? ?? const [],
      ),
      isDisabled: (data['isDisabled'] as bool?) ?? false,
      isAdmin: isAdmin,
    );
  }
}
