import 'package:google_sign_in/google_sign_in.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthRepository {
  final SupabaseClient _supabase = Supabase.instance.client;
  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;

  // ─── INSCRIPTION EMAIL ────────────────────────────────
  Future<AuthResponse> signUpWithEmail({
    required String email,
    required String password,
    required String fullName,
  }) async {
    return await _supabase.auth.signUp(
      email: email,
      password: password,
      data: {'full_name': fullName},
    );
  }

  // ─── CONNEXION EMAIL ──────────────────────────────────
  Future<AuthResponse> signInWithEmail({
    required String email,
    required String password,
  }) async {
    return await _supabase.auth.signInWithPassword(
      email: email,
      password: password,
    );
  }

  // ─── CONNEXION GOOGLE ─────────────────────────────────
  Future<AuthResponse?> signInWithGoogle() async {
    await _googleSignIn.initialize(
      serverClientId: '1067494498919-2888rtpe33v76hjvttco5pomlrchua1d.apps.googleusercontent.com',
    );

    final GoogleSignInAccount googleUser = await _googleSignIn.authenticate();

    final GoogleSignInAuthentication googleAuth =
        googleUser.authentication;

    return await _supabase.auth.signInWithIdToken(
      provider: OAuthProvider.google,
      idToken: googleAuth.idToken!,
    );
  }

  // ─── MOT DE PASSE OUBLIÉ ──────────────────────────────
  Future<void> resetPassword(String email) async {
    await _supabase.auth.resetPasswordForEmail(email);
  }

  // ─── DÉCONNEXION ──────────────────────────────────────
  Future<void> signOut() async {
    await _googleSignIn.signOut();
    await _supabase.auth.signOut();
  }

  // ─── SESSION ACTIVE ───────────────────────────────────
  Session? get currentSession => _supabase.auth.currentSession;
  User? get currentUser => _supabase.auth.currentUser;
  bool get isLoggedIn => currentUser != null;
}