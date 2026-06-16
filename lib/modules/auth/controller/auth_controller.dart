import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../data/repositories/auth_repository.dart';
import '../../../routes/app_routes.dart';

class AuthController extends GetxController {
  final AuthRepository _authRepository = AuthRepository();

  // ─── ÉTATS OBSERVABLES ────────────────────────────────
  final RxBool isLoading = false.obs; // pour email/password
  final RxBool isGoogleLoading = false.obs; // pour Google
  final RxString errorMessage = ''.obs;
  final Rx<User?> currentUser = Rx<User?>(null);

  @override
  void onInit() {
    super.onInit();
    currentUser.value = _authRepository.currentUser;

    // Écoute les changements d'état d'authentification
    Supabase.instance.client.auth.onAuthStateChange.listen((data) {
      currentUser.value = data.session?.user;
    });
  }

  bool get isLoggedIn => currentUser.value != null;

  // ─── INSCRIPTION ──────────────────────────────────────
  Future<void> signUp({
    required String email,
    required String password,
    required String fullName,
  }) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      await _authRepository.signUpWithEmail(
        email: email,
        password: password,
        fullName: fullName,
      );

      Get.offAllNamed(AppRoutes.home);
      Get.snackbar(
        'Bienvenue 🎉',
        'Votre compte a été créé avec succès',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      errorMessage.value = _parseError(e);
    } finally {
      isLoading.value = false;
    }
  }

  // ─── CONNEXION ────────────────────────────────────────
  Future<void> signIn({
    required String email,
    required String password,
  }) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      await _authRepository.signInWithEmail(
        email: email,
        password: password,
      );

      Get.offAllNamed(AppRoutes.home);
    } catch (e) {
      errorMessage.value = _parseError(e);
    } finally {
      isLoading.value = false;
    }
  }

  // ─── CONNEXION GOOGLE ─────────────────────────────────
  Future<void> signInWithGoogle() async {
    try {
      isGoogleLoading.value = true;
      errorMessage.value = '';

      final response = await _authRepository.signInWithGoogle();

      if (response != null) {
        Get.offAllNamed(AppRoutes.home);
      }
    } catch (e) {
      print('ERREUR GOOGLE SIGN IN: $e');
      errorMessage.value = _parseError(e);
    } finally {
      isGoogleLoading.value = false;
    }
  }

  // ─── MOT DE PASSE OUBLIÉ ──────────────────────────────
  Future<void> resetPassword(String email) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      await _authRepository.resetPassword(email);

      Get.snackbar(
        'Email envoyé 📧',
        'Vérifiez votre boîte mail pour réinitialiser votre mot de passe',
        snackPosition: SnackPosition.BOTTOM,
      );
      Get.back();
    } catch (e) {
      errorMessage.value = _parseError(e);
    } finally {
      isLoading.value = false;
    }
  }

  // ─── DÉCONNEXION ──────────────────────────────────────
  Future<void> signOut() async {
    await _authRepository.signOut();
    Get.offAllNamed(AppRoutes.home);
  }

  // ─── GESTION DES ERREURS ──────────────────────────────
  String _parseError(dynamic error) {
    final message = error.toString();

    if (message.contains('Invalid login credentials')) {
      return 'Email ou mot de passe incorrect';
    } else if (message.contains('already registered')) {
      return 'Cet email est déjà utilisé';
    } else if (message.contains('Email not confirmed')) {
      return 'Veuillez confirmer votre email avant de vous connecter';
    } else if (message.contains('Password should be')) {
      return 'Le mot de passe doit contenir au moins 6 caractères';
    }

    return 'Une erreur est survenue. Veuillez réessayer.';
  }
}