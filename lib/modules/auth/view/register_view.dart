import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/widgets/app_text_field.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/google_button.dart';
import '../controller/auth_controller.dart';

class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView>
    with SingleTickerProviderStateMixin {
  final AuthController controller = Get.find();

  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  late AnimationController _animController;
  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideAnim;

  String? _confirmError;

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
    fullNameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  bool _validateAndSubmit() {
    controller.errorMessage.value = '';
    _confirmError = null;

    if (fullNameController.text.trim().isEmpty ||
        emailController.text.trim().isEmpty ||
        passwordController.text.isEmpty ||
        confirmPasswordController.text.isEmpty) {
      controller.errorMessage.value = 'Veuillez remplir tous les champs';
      return false;
    }

    if (passwordController.text.length < 6) {
      controller.errorMessage.value =
          'Le mot de passe doit contenir au moins 6 caractères';
      return false;
    }

    if (passwordController.text != confirmPasswordController.text) {
      setState(() {
        _confirmError = 'Les mots de passe ne correspondent pas';
      });
      return false;
    }

    return true;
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

                  IconButton(
                    onPressed: () => Get.back(),
                    icon: Icon(Iconsax.arrow_left_2, color: textColor),
                    padding: EdgeInsets.zero,
                  ),

                  const SizedBox(height: 24),

                  Text(
                    'Créer un compte ✨',
                    style: TextStyle(
                      fontFamily: 'Outfit',
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                      color: textColor,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Rejoignez la communauté MISCION\ndès aujourd\'hui',
                    style: TextStyle(
                      fontFamily: 'Outfit',
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: secondaryColor,
                      height: 1.5,
                    ),
                  ),

                  const SizedBox(height: 32),

                  AppTextField(
                    controller: fullNameController,
                    label: 'Nom complet',
                    hint: 'Jean Dupont',
                    icon: Iconsax.user,
                  ),

                  const SizedBox(height: 18),

                  AppTextField(
                    controller: emailController,
                    label: 'Adresse email',
                    hint: 'exemple@email.com',
                    icon: Iconsax.sms,
                    keyboardType: TextInputType.emailAddress,
                  ),

                  const SizedBox(height: 18),

                  AppTextField(
                    controller: passwordController,
                    label: 'Mot de passe',
                    hint: 'Au moins 6 caractères',
                    icon: Iconsax.lock_1,
                    isPassword: true,
                  ),

                  const SizedBox(height: 18),

                  AppTextField(
                    controller: confirmPasswordController,
                    label: 'Confirmer le mot de passe',
                    hint: '••••••••',
                    icon: Iconsax.lock_1,
                    isPassword: true,
                    errorText: _confirmError,
                    onChanged: (_) {
                      if (_confirmError != null) {
                        setState(() => _confirmError = null);
                      }
                    },
                  ),

                  const SizedBox(height: 16),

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

                  Obx(() => AppButton(
                        label: "S'inscrire",
                        isLoading: controller.isLoading.value,
                        onPressed: () {
                          if (_validateAndSubmit()) {
                            controller.signUp(
                              email: emailController.text.trim(),
                              password: passwordController.text,
                              fullName: fullNameController.text.trim(),
                            );
                          }
                        },
                      )),

                  const SizedBox(height: 24),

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

                  Obx(() => GoogleButton(
                        isLoading: controller.isLoading.value,
                        onPressed: controller.signInWithGoogle,
                      )),

                  const SizedBox(height: 32),

                  Center(
                    child: Wrap(
                      alignment: WrapAlignment.center,
                      children: [
                        Text(
                          'Vous avez déjà un compte ? ',
                          style: TextStyle(
                            fontFamily: 'Outfit',
                            fontSize: 13,
                            color: secondaryColor,
                          ),
                        ),
                        GestureDetector(
                          onTap: () => Get.back(),
                          child: Text(
                            'Connectez-vous',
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