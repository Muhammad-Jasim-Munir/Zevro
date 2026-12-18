import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:zevro/models/app_user.dart';

/// Handles Firebase Authentication and user profile persistence in Firestore.
class AuthService {
  AuthService({
    FirebaseAuth? auth,
    FirebaseFirestore? firestore,
  })  : _auth = auth ?? FirebaseAuth.instance,
        _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  Stream<User?> get authStateChanges => _auth.authStateChanges();

  User? get currentUser => _auth.currentUser;

  /// Checks whether the signed-in user carries the `admin: true` custom claim.
  Future<bool> hasAdminClaim({bool forceRefresh = false}) async {
    final user = _auth.currentUser;
    if (user == null) return false;
    final tokenResult = await user.getIdTokenResult(forceRefresh);
    return tokenResult.claims?['admin'] == true;
  }

  /// Loads the current user's profile and custom-claim role.
  Future<AppUser?> fetchCurrentAppUser({bool forceRefresh = false}) async {
    final user = _auth.currentUser;
    if (user == null) return null;

    final isAdmin = await hasAdminClaim(forceRefresh: forceRefresh);
    final doc = await _firestore.collection('users').doc(user.uid).get();

    if (!doc.exists) {
      return AppUser(
        uid: user.uid,
        email: user.email ?? '',
        displayName: user.displayName ?? 'Gamer',
        isAdmin: isAdmin,
      );
    }

    return AppUser.fromFirestore(
      doc,
      isAdmin: isAdmin,
      fallbackEmail: user.email ?? '',
      fallbackName: user.displayName ?? 'Gamer',
    );
  }

  /// Standard user sign-in via email and password.
  Future<AppUser> signInUser({
    required String email,
    required String password,
    List<String> pendingGenres = const [],
    List<String> pendingPlatforms = const [],
  }) async {
    final credential = await _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
    final user = credential.user!;
    final appUser = await _ensureProfileAndValidateStatus(
      user,
      pendingGenres: pendingGenres,
      pendingPlatforms: pendingPlatforms,
    );
    return appUser;
  }

  /// Admin sign-in enforcing the `admin: true` Firebase Auth custom claim.
  Future<AppUser> signInAdmin({
    required String email,
    required String password,
  }) async {
    final credential = await _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
    final user = credential.user!;
    final isAdmin = await hasAdminClaim(forceRefresh: true);
    if (!isAdmin) {
      await _auth.signOut();
      throw FirebaseAuthException(
        code: 'admin-required',
        message: 'Access denied. This account does not have admin privileges.',
      );
    }
    return _ensureProfileAndValidateStatus(user, forceAdminClaim: true);
  }

  /// Registers a new gamer account and writes its profile to `users/{uid}`.
  Future<AppUser> signUpUser({
    required String displayName,
    required String email,
    required String password,
    List<String> preferredGenres = const [],
    List<String> preferredPlatforms = const [],
  }) async {
    final credential = await _auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
    final user = credential.user!;
    await user.updateDisplayName(displayName.trim());

    final userRef = _firestore.collection('users').doc(user.uid);
    final now = FieldValue.serverTimestamp();
    await userRef.set({
      'uid': user.uid,
      'displayName': displayName.trim(),
      'email': email.trim(),
      'preferredGenres': preferredGenres,
      'preferredPlatforms': preferredPlatforms,
      'isDisabled': false,
      'role': 'user',
      'createdAt': now,
      'updatedAt': now,
    });

    return AppUser(
      uid: user.uid,
      email: email.trim(),
      displayName: displayName.trim(),
      preferredGenres: preferredGenres,
      preferredPlatforms: preferredPlatforms,
      isDisabled: false,
      isAdmin: false,
    );
  }

  /// Persists selected gaming preferences for AI cold-start recommendations.
  Future<void> updatePreferences({
    required List<String> genres,
    required List<String> platforms,
  }) async {
    final user = _auth.currentUser;
    if (user == null) return;
    await _firestore.collection('users').doc(user.uid).set({
      'preferredGenres': genres,
      'preferredPlatforms': platforms,
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  Future<void> sendPasswordReset(String email) {
    return _auth.sendPasswordResetEmail(email: email.trim());
  }

  Future<void> signOut() => _auth.signOut();

  Future<AppUser> _ensureProfileAndValidateStatus(
    User user, {
    bool forceAdminClaim = false,
    List<String> pendingGenres = const [],
    List<String> pendingPlatforms = const [],
  }) async {
    final isAdmin =
        forceAdminClaim ? true : await hasAdminClaim(forceRefresh: true);
    final userRef = _firestore.collection('users').doc(user.uid);
    final doc = await userRef.get();

    if (!doc.exists) {
      final now = FieldValue.serverTimestamp();
      await userRef.set({
        'uid': user.uid,
        'displayName': user.displayName ?? 'Gamer',
        'email': user.email ?? '',
        'preferredGenres': pendingGenres,
        'preferredPlatforms': pendingPlatforms,
        'isDisabled': false,
        'role': 'user',
        'createdAt': now,
        'updatedAt': now,
      });
      return AppUser(
        uid: user.uid,
        email: user.email ?? '',
        displayName: user.displayName ?? 'Gamer',
        preferredGenres: pendingGenres,
        preferredPlatforms: pendingPlatforms,
        isAdmin: isAdmin,
      );
    }

    final appUser = AppUser.fromFirestore(
      doc,
      isAdmin: isAdmin,
      fallbackEmail: user.email ?? '',
      fallbackName: user.displayName ?? 'Gamer',
    );
    if (appUser.isDisabled) {
      await _auth.signOut();
      throw FirebaseAuthException(
        code: 'account-disabled',
        message: 'This account has been suspended by an administrator.',
      );
    }

    if (pendingGenres.isNotEmpty || pendingPlatforms.isNotEmpty) {
      await updatePreferences(
        genres: pendingGenres.isNotEmpty
            ? pendingGenres
            : appUser.preferredGenres,
        platforms: pendingPlatforms.isNotEmpty
            ? pendingPlatforms
            : appUser.preferredPlatforms,
      );
    }

    return appUser;
  }
}

/// Maps FirebaseAuthException and FirebaseException codes to clear messages.
String mapAuthError(Object error) {
  if (error is FirebaseAuthException) {
    switch (error.code) {
      case 'user-not-found':
      case 'invalid-credential':
      case 'wrong-password':
        return 'Invalid email or password.';
      case 'email-already-in-use':
        return 'An account with this email already exists.';
      case 'weak-password':
        return 'Password must be at least 6 characters.';
      case 'invalid-email':
        return 'Please enter a valid email address.';
      case 'admin-required':
      case 'account-disabled':
        return error.message ?? 'Access denied.';
      default:
        return error.message ?? 'Authentication failed. Please try again.';
    }
  }
  if (error is FirebaseException) {
    return error.message ?? 'Firebase error (${error.code}).';
  }
  return error.toString();
}
