import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Manages Supabase authentication.
///
/// At first launch: anonymous sign-in (zero friction).
/// Later: upgrade to email/social when user wants sync/caregiver features.
class AuthService {
  final SupabaseClient _client;

  AuthService(this._client);

  /// The Supabase client instance.
  SupabaseClient get client => _client;

  /// Current user ID, or null if not authenticated.
  String? get userId => _client.auth.currentUser?.id;

  /// Current session, or null.
  Session? get currentSession => _client.auth.currentSession;

  /// Whether the user is authenticated (anon or real).
  bool get isAuthenticated => _client.auth.currentUser != null;

  /// Whether the user has a real (non-anonymous) account.
  bool get isRealAccount {
    final user = _client.auth.currentUser;
    if (user == null) return false;
    return user.email != null && user.email!.isNotEmpty;
  }

  /// Sign in anonymously. Called at first launch.
  Future<void> signInAnonymously() async {
    if (isAuthenticated) return; // already signed in
    await _client.auth.signInAnonymously();
  }

  /// Upgrade anonymous account to email+password.
  Future<void> upgradeToEmail(String email, String password) async {
    await _client.auth.updateUser(
      UserAttributes(email: email, password: password),
    );
  }

  /// Sign in with email+password (returning user on new device).
  Future<void> signInWithEmail(String email, String password) async {
    await _client.auth.signInWithPassword(email: email, password: password);
  }

  /// Sign out.
  Future<void> signOut() async {
    await _client.auth.signOut();
  }

  /// Stream of auth state changes.
  Stream<AuthState> get onAuthStateChange => _client.auth.onAuthStateChange;
}

/// Provider for the AuthService singleton.
final authServiceProvider = Provider<AuthService>((ref) {
  return AuthService(Supabase.instance.client);
});
