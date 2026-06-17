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

                // ─── BANNIÈRE LIVE ──────────────────────
                Obx(() {
                  if (!controller.isLiveActive.value) {
                    return const SizedBox.shrink();
                  }

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 24),
                    child: _LiveBanner(
                      onTap: () {
                        // Navigation vers l'écran Live (à venir)
                      },
                    ),
                  );
                }),

                // ─── SERMONS RÉCENTS ────────────────────
                Obx(() {
                  if (controller.recentSermons.isEmpty) {
                    return const SizedBox.shrink();
                  }

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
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
                                  Iconsax.video_play,
                                  size: 18,
                                  color: isDark
                                      ? AppColors.darkPrimary
                                      : AppColors.lightSecondary,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Text(
                                'Sermons récents',
                                style: TextStyle(
                                  fontFamily: 'Outfit',
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: textColor,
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
                        height: 200,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: controller.recentSermons.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(width: 12),
                          itemBuilder: (context, index) {
                            final sermon = controller.recentSermons[index];
                            return _buildSermonCard(
                              sermon,
                              isDark,
                              primaryColor,
                              textColor,
                              secondaryColor,
                            );
                          },
                        ),
                      ),
                    ],
                  );
                }),

                const SizedBox(height: 32),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSermonCard(
    dynamic sermon,
    bool isDark,
    Color primaryColor,
    Color textColor,
    Color secondaryColor,
  ) {
    return GestureDetector(
      onTap: () {
        // Navigation vers la lecture du sermon (à venir)
      },
      child: Container(
        width: 160,
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkSurface : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: AppColors.lightSecondary.withOpacity(0.12),
            width: 0.5,
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.lightSecondary.withOpacity(0.06),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Miniature avec bouton play
            Stack(
              alignment: Alignment.center,
              children: [
                sermon.thumbnailUrl != null &&
                        sermon.thumbnailUrl.toString().isNotEmpty
                    ? Image.network(
                        sermon.thumbnailUrl,
                        width: 160,
                        height: 100,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) =>
                            _buildSermonThumbPlaceholder(),
                      )
                    : _buildSermonThumbPlaceholder(),
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.5),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Iconsax.play5,
                    color: Colors.white,
                    size: 16,
                  ),
                ),
              ],
            ),

            // Infos
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    sermon.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: 'Outfit',
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: textColor,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 4),
                  if (sermon.preacher != null)
                    Text(
                      sermon.preacher,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: 'Outfit',
                        fontSize: 11,
                        fontWeight: FontWeight.w400,
                        color: secondaryColor,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSermonThumbPlaceholder() {
    return Container(
      width: 160,
      height: 100,
      decoration: const BoxDecoration(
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
          Iconsax.video,
          size: 24,
          color: Colors.white.withOpacity(0.55),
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


// ─── BANNIÈRE LIVE AVEC PULSATION ─────────────────────
class _LiveBanner extends StatefulWidget {
  final VoidCallback onTap;

  const _LiveBanner({required this.onTap});

  @override
  State<_LiveBanner> createState() => _LiveBannerState();
}

class _LiveBannerState extends State<_LiveBanner>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.3).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        decoration: BoxDecoration(
          color: AppColors.liveRed,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: AppColors.liveRed.withOpacity(0.3),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            // Point pulsant
            SizedBox(
              width: 20,
              height: 20,
              child: AnimatedBuilder(
                animation: _pulseAnimation,
                builder: (context, child) {
                  return Stack(
                    alignment: Alignment.center,
                    children: [
                      Transform.scale(
                        scale: _pulseAnimation.value,
                        child: Container(
                          width: 10,
                          height: 10,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white.withOpacity(0.4),
                          ),
                        ),
                      ),
                      Container(
                        width: 10,
                        height: 10,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'EN DIRECT',
                    style: TextStyle(
                      fontFamily: 'Outfit',
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                      letterSpacing: 1,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Le culte est en cours, rejoignez-nous',
                    style: TextStyle(
                      fontFamily: 'Outfit',
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                      color: Colors.white.withOpacity(0.9),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 8,
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Iconsax.play5,
                    size: 14,
                    color: AppColors.liveRed,
                  ),
                  SizedBox(width: 4),
                  Text(
                    'Regarder',
                    style: TextStyle(
                      fontFamily: 'Outfit',
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.liveRed,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}