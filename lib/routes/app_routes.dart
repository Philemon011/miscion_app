abstract class AppRoutes {
  // ─── SPLASH & ONBOARDING ──────────────────────────────
  static const splash = '/';
  static const onboarding = '/onboarding';

  // ─── AUTHENTIFICATION ─────────────────────────────────
  static const login = '/login';
  static const register = '/register';
  static const forgotPassword = '/forgot-password';

  // ─── NAVIGATION PRINCIPALE ────────────────────────────
  static const home = '/home';
  static const live = '/live';
  static const programmes = '/programmes';
  static const profile = '/profile';
  // ─── SERMONS ──────────────────────────────────────────
  static const sermons = '/sermons';
  static const sermonDetail = '/sermon-detail';
  static const sermonNotes = '/sermon-notes';
  static const myNotes = '/my-notes';

  // ─── ÉGLISES ──────────────────────────────────────────
  static const churches = '/churches';
  static const churchDetail = '/church-detail';

  // ─── PRIÈRE ───────────────────────────────────────────
  static const prayer = '/prayer';

  // ─── PROFIL ───────────────────────────────────────────
  static const editProfile = '/edit-profile';
  static const settings = '/settings';
}