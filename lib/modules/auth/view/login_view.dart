import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../core/constants/app_colors.dart';
import '../../../routes/app_routes.dart';
import '../../../shared/widgets/app_text_field.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/google_button.dart';
import '../controller/auth_controller.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView>
    with SingleTickerProviderStateMixin {
  final AuthController controller = Get.put(AuthController());

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  late AnimationController _animController;
  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideAnim;

  @override
  void initState() {
    super.initState();
     WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.errorMessage.value = '';
    });
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _fadeAnim = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeOut),
    );
    _slideAnim = Tween<Offset>(
      begin: const Offset(0, 0.05),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _animController, curve: Curves.easeOut));
    _animController.forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor =
        isDark ? AppColors.darkPrimary : AppColors.lightPrimary;
    final textColor =
        isDark ? AppColors.darkTextPrimary : AppColors.lightTextPrimary;
    final secondaryColor =
        isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: FadeTransition(
            opacity: _fadeAnim,
            child: SlideTransition(
              position: _slideAnim,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 40),

                  // Bouton retour (mode guest)
                  IconButton(
                    onPressed: () => Get.offAllNamed(AppRoutes.home),
                    icon: Icon(Iconsax.arrow_left_2, color: textColor),
                    padding: EdgeInsets.zero,
                  ),

                  const SizedBox(height: 24),

                  // Titre
                  Text(
                    'Bon retour 👋',
                    style: TextStyle(
                      fontFamily: 'Outfit',
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                      color: textColor,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Connectez-vous pour continuer votre\nparcours spirituel',
                    style: TextStyle(
                      fontFamily: 'Outfit',
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: secondaryColor,
                      height: 1.5,
                    ),
                  ),

                  const SizedBox(height: 36),

                  // Champ Email
                  AppTextField(
                    controller: emailController,
                    label: 'Adresse email',
                    hint: 'exemple@email.com',
                    icon: Iconsax.sms,
                    keyboardType: TextInputType.emailAddress,
                  ),

                  const SizedBox(height: 18),

                  // Champ mot de passe
                  AppTextField(
                    controller: passwordController,
                    label: 'Mot de passe',
                    hint: '••••••••',
                    icon: Iconsax.lock_1,
                    isPassword: true,
                  ),

                  const SizedBox(height: 12),

                  // Mot de passe oublié
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () =>
                          Get.toNamed(AppRoutes.forgotPassword),
                      child: Text(
                        'Mot de passe oublié ?',
                        style: TextStyle(
                          fontFamily: 'Outfit',
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: primaryColor,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 8),

                  // Message d'erreur
                  Obx(() {
                    if (controller.errorMessage.value.isEmpty) {
                      return const SizedBox.shrink();
                    }
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppColors.error.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Iconsax.info_circle,
                              size: 18,
                              color: AppColors.error,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                controller.errorMessage.value,
                                style: const TextStyle(
                                  fontFamily: 'Outfit',
                                  fontSize: 12,
                                  color: AppColors.error,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),

                  const SizedBox(height: 8),

                  // Bouton connexion
                  Obx(() => AppButton(
                        label: 'Se connecter',
                        isLoading: controller.isLoading.value,
                        onPressed: () {
                          if (emailController.text.trim().isEmpty ||
                              passwordController.text.isEmpty) {
                            controller.errorMessage.value =
                                'Veuillez remplir tous les champs';
                            return;
                          }
                          controller.signIn(
                            email: emailController.text.trim(),
                            password: passwordController.text,
                          );
                        },
                      )),

                  const SizedBox(height: 24),

                  // Séparateur
                  Row(
                    children: [
                      Expanded(
                          child: Divider(color: secondaryColor.withOpacity(0.2))),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: Text(
                          'ou',
                          style: TextStyle(
                            fontFamily: 'Outfit',
                            fontSize: 13,
                            color: secondaryColor,
                          ),
                        ),
                      ),
                      Expanded(
                          child: Divider(color: secondaryColor.withOpacity(0.2))),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // Bouton Google
                  Obx(() => GoogleButton(
                        isLoading: controller.isGoogleLoading.value,
                        onPressed: controller.signInWithGoogle,
                      )),

                  const SizedBox(height: 32),

                  // Lien vers inscription
                  Center(
                    child: Wrap(
                      alignment: WrapAlignment.center,
                      children: [
                        Text(
                          "Vous n'avez pas de compte ? ",
                          style: TextStyle(
                            fontFamily: 'Outfit',
                            fontSize: 13,
                            color: secondaryColor,
                          ),
                        ),
                        GestureDetector(
                          onTap: () => Get.toNamed(AppRoutes.register),
                          child: Text(
                            'Inscrivez-vous',
                            style: TextStyle(
                              fontFamily: 'Outfit',
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: primaryColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}