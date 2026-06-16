import 'package:get/get.dart';
import '../routes/app_routes.dart';

// ─── VIEWS ────────────────────────────────────────────
import '../modules/auth/view/login_view.dart';
import '../modules/auth/view/register_view.dart';
import '../modules/auth/view/forgot_password_view.dart';
import '../modules/home/view/home_view.dart';
import '../modules/live/view/live_view.dart';
import '../modules/programmes/view/programmes_view.dart';
import '../modules/profile/view/profile_view.dart';
import '../modules/sermons/view/sermons_view.dart';
import '../modules/sermons/view/sermon_detail_view.dart';
import '../modules/sermons/view/sermon_notes_view.dart';
import '../modules/churches/view/churches_view.dart';
import '../modules/churches/view/church_detail_view.dart';
import '../modules/prayer/view/prayer_view.dart';
import '../modules/auth/view/splash_view.dart';
import '../shared/widgets/bottom_nav_bar.dart';

class AppPages {
  AppPages._();

  static final pages = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashView(),
      transition: Transition.fadeIn,
    ),
    GetPage(
  name: AppRoutes.home,
  page: () => const MainLayout(),
  transition: Transition.fadeIn,
),
    // ─── AUTH ─────────────────────────────────────────
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginView(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: AppRoutes.register,
      page: () => const RegisterView(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.forgotPassword,
      page: () => const ForgotPasswordView(),
      transition: Transition.rightToLeft,
    ),

    // ─── NAVIGATION PRINCIPALE ────────────────────────
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeView(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: AppRoutes.live,
      page: () => const LiveView(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.programmes,
      page: () => const ProgrammesView(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.profile,
      page: () => const ProfileView(),
      transition: Transition.rightToLeft,
    ),

    // ─── SERMONS ──────────────────────────────────────
    GetPage(
      name: AppRoutes.sermons,
      page: () => const SermonsView(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.sermonDetail,
      page: () => const SermonDetailView(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.sermonNotes,
      page: () => const SermonNotesView(),
      transition: Transition.rightToLeft,
    ),

    // ─── ÉGLISES ──────────────────────────────────────
    GetPage(
      name: AppRoutes.churches,
      page: () => const ChurchesView(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.churchDetail,
      page: () => const ChurchDetailView(),
      transition: Transition.rightToLeft,
    ),

    // ─── PRIÈRE ───────────────────────────────────────
    GetPage(
      name: AppRoutes.prayer,
      page: () => const PrayerView(),
      transition: Transition.rightToLeft,
    ),
  ];
}
