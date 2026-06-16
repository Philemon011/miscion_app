import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:intl/intl.dart';
import '../../../core/constants/app_colors.dart';
import '../controller/home_controller.dart';
import '../../auth/controller/auth_controller.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final PageController _announcementController = PageController();
  final RxInt _currentAnnouncementPage = 0.obs;

  @override
  void dispose() {
    _announcementController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HomeController());
    final authController = Get.put(AuthController());
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor =
        isDark ? AppColors.darkTextPrimary : AppColors.lightTextPrimary;
    final secondaryColor =
        isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary;
    final primaryColor =
        isDark ? AppColors.darkPrimary : AppColors.lightPrimary;

    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          color: primaryColor,
          onRefresh: controller.refreshHomeData,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),

                // ─── HEADER ────────────────────────────
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Obx(() {
                        final user = authController.currentUser.value;
                        final fullName =
                            user?.userMetadata?['full_name'] as String?;
                        final firstName = (fullName != null &&
                                fullName.isNotEmpty)
                            ? fullName.split(' ').first
                            : '';

                        final greeting = user != null && firstName.isNotEmpty
                            ? 'Bonjour, $firstName 👋'
                            : 'Bienvenue 👋';

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              greeting,
                              style: TextStyle(
                                fontFamily: 'Outfit',
                                fontSize: 22,
                                fontWeight: FontWeight.w700,
                                color: textColor,
                                letterSpacing: -0.5,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              DateFormat('EEEE d MMMM', 'fr_FR')
                                  .format(DateTime.now()),
                              style: TextStyle(
                                fontFamily: 'Outfit',
                                fontSize: 13,
                                fontWeight: FontWeight.w400,
                                color: secondaryColor,
                                
                              ),
                            ),
                          ],
                        );
                      }),
                    ),

                    // Icône notification
                    Container(
                      width: 46,
                      height: 46,
                      decoration: BoxDecoration(
                        color: primaryColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(
                        Iconsax.notification,
                        color: primaryColor,
                        size: 22,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // ─── VERSET DU JOUR ────────────────────
                Obx(() {
                  if (controller.isLoading.value) {
                    return _buildVerseSkeleton(isDark);
                  }

                  final verse = controller.dailyVerse.value;
                  if (verse == null) {
                    return const SizedBox.shrink();
                  }

                  return Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: isDark
                            ? [
                                AppColors.darkSecondary,
                                AppColors.darkPrimary.withOpacity(0.7),
                              ]
                            : [
                                AppColors.lightSecondary,
                                AppColors.lightPrimary,
                              ],
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.15),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Icon(
                                Iconsax.book_1,
                                color: Colors.white,
                                size: 18,
                              ),
                            ),
                            const SizedBox(width: 10),
                            const Text(
                              'Verset du jour',
                              style: TextStyle(
                                fontFamily: 'Outfit',
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          '"${verse.verseText}"',
                          style: const TextStyle(
                            fontFamily: 'Outfit',
                            fontSize: 15,
                            fontWeight: FontWeight.w300,
                            fontStyle: FontStyle.italic,
                            color: Colors.white,
                            height: 1.6,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          verse.reference,
                          style: TextStyle(
                            fontFamily: 'Outfit',
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: Colors.white.withOpacity(0.9),
                          ),
                        ),
                      ],
                    ),
                  );
                }),

                const SizedBox(height: 24),

                // ─── SECTION ANNONCES ────────────────────
                Obx(() {
                  if (controller.announcements.isEmpty) {
                    return const SizedBox.shrink();
                  }

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header de section
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 36,
                                height: 36,
                                decoration: BoxDecoration(
                                  color: AppColors.lightSecondary
                                      .withOpacity(isDark ? 0.25 : 0.12),
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: AppColors.lightSecondary
                                        .withOpacity(0.3),
                                    width: 1,
                                  ),
                                ),
                                child: Icon(
                                  Iconsax.notification_bing,
                                  size: 18,
                                  color: isDark
                                      ? AppColors.darkPrimary
                                      : AppColors.lightSecondary,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Text(
                                'Annonces Spéciales',
                                style: TextStyle(
                                  fontFamily: 'Outfit',
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: textColor,
                                  letterSpacing: -0.5,
                                ),
                              ),
                            ],
                          ),
                          GestureDetector(
                            onTap: () {
                              // Navigation vers la liste complète (à venir)
                            },
                            child: Text(
                              'Voir plus',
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

                      const SizedBox(height: 14),

                      SizedBox(
                        height: 250,
                        child: PageView.builder(
                          controller: _announcementController,
                          itemCount: controller.announcements.length,
                          onPageChanged: (index) {
                            _currentAnnouncementPage.value = index;
                          },
                          itemBuilder: (context, index) {
                            final announcement =
                                controller.announcements[index];
                            return Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 2,
                              ),
                              child: GestureDetector(
                                onTap: () {
                                  // Navigation vers le détail de l'annonce (à venir)
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: isDark
                                        ? AppColors.darkSurface
                                        : AppColors.lightSurface,
                                    borderRadius: BorderRadius.circular(18),
                                    border: Border.all(
                                      color: AppColors.lightSecondary
                                          .withOpacity(0.12),
                                      width: 0.5,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: AppColors.lightSecondary
                                            .withOpacity(0.06),
                                        blurRadius: 8,
                                        offset: const Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                  clipBehavior: Clip.antiAlias,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      // Image avec badge épinglé
                                      Stack(
                                        children: [
                                          announcement.imageUrl != null &&
                                                  announcement.imageUrl
                                                      .toString()
                                                      .isNotEmpty
                                              ? Image.network(
                                                  announcement.imageUrl,
                                                  width: double.infinity,
                                                  height: 160,
                                                  fit: BoxFit.cover,
                                                  errorBuilder:
                                                      (_, __, ___) =>
                                                          _buildImagePlaceholder(
                                                              isDark,
                                                              primaryColor),
                                                  loadingBuilder: (context,
                                                      child, progress) {
                                                    if (progress == null) {
                                                      return child;
                                                    }
                                                    return _buildImagePlaceholder(
                                                        isDark,
                                                        primaryColor);
                                                  },
                                                )
                                              : _buildImagePlaceholder(
                                                  isDark, primaryColor),

                                          if (announcement.isPinned)
                                            Positioned(
                                              top: 10,
                                              left: 10,
                                              child: Container(
                                                padding:
                                                    const EdgeInsets
                                                        .symmetric(
                                                  horizontal: 10,
                                                  vertical: 4,
                                                ),
                                                decoration: BoxDecoration(
                                                  color: Colors.black
                                                      .withOpacity(0.45),
                                                  borderRadius:
                                                      BorderRadius
                                                          .circular(20),
                                                ),
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  children: [
                                                    const Icon(
                                                      Iconsax.add,
                                                      size: 11,
                                                      color: Colors.white,
                                                    ),
                                                    const SizedBox(
                                                        width: 4),
                                                    const Text(
                                                      'Épinglé',
                                                      style: TextStyle(
                                                        fontFamily:
                                                            'Outfit',
                                                        fontSize: 10,
                                                        fontWeight:
                                                            FontWeight
                                                                .w600,
                                                        color:
                                                            Colors.white,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                        ],
                                      ),

                                      // Titre + description
                                      Padding(
                                        padding: const EdgeInsets.fromLTRB(
                                          16,
                                          14,
                                          16,
                                          16,
                                        ),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              announcement.title,
                                              maxLines: 1,
                                              overflow:
                                                  TextOverflow.ellipsis,
                                              style: TextStyle(
                                                fontFamily: 'Outfit',
                                                fontSize: 15,
                                                fontWeight:
                                                    FontWeight.w600,
                                                color: textColor,
                                                height: 1.3,
                                              ),
                                            ),
                                            if (announcement.body !=
                                                null) ...[
                                              const SizedBox(height: 6),
                                              Text(
                                                announcement.body,
                                                maxLines: 2,
                                                overflow:
                                                    TextOverflow.ellipsis,
                                                style: TextStyle(
                                                  fontFamily: 'Outfit',
                                                  fontSize: 13,
                                                  fontWeight:
                                                      FontWeight.w400,
                                                  color: secondaryColor,
                                                  height: 1.5,
                                                ),
                                              ),
                                            ],
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 12),
                      if (controller.announcements.length > 1)
                        Center(
                          child: SmoothPageIndicator(
                            controller: _announcementController,
                            count: controller.announcements.length,
                            effect: WormEffect(
                              dotHeight: 7,
                              dotWidth: 7,
                              spacing: 6,
                              activeDotColor: primaryColor,
                              dotColor: secondaryColor.withOpacity(0.25),
                            ),
                          ),
                        ),
                    ],
                  );
                }),

                const SizedBox(height: 24),

                // ─── PARTIE 4 sera ajoutée ici ──────────
              ],
            ),
          ),
        ),
      ),
    );
  }


  Widget _buildImagePlaceholder(bool isDark, Color primaryColor) {
    return Container(
      width: double.infinity,
      height: 160,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.lightPrimary,
            AppColors.lightSecondary,
          ],
        ),
      ),
      child: Center(
        child: Icon(
          Iconsax.image,
          size: 28,
          color: Colors.white.withOpacity(0.55),
        ),
      ),
    );
  }



  Widget _buildVerseSkeleton(bool isDark) {
    return Container(
      width: double.infinity,
      height: 160,
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Center(
        child: CircularProgressIndicator(strokeWidth: 2),
      ),
    );
  }
}