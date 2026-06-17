import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../core/constants/app_colors.dart';
import '../controller/sermon_controller.dart';
import '../../../routes/app_routes.dart';

class SermonsView extends StatefulWidget {
  const SermonsView({super.key});

  @override
  State<SermonsView> createState() => _SermonsViewState();
}

class _SermonsViewState extends State<SermonsView> {
  final SermonController controller = Get.put(SermonController());
  final TextEditingController searchController = TextEditingController();
  final ScrollController scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (scrollController.position.pixels >=
        scrollController.position.maxScrollExtent - 200) {
      controller.loadMore();
    }
  }

  @override
  void dispose() {
    scrollController.dispose();
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor =
        isDark ? AppColors.darkTextPrimary : AppColors.lightTextPrimary;
    final secondaryColor =
        isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary;
    final primaryColor =
        isDark ? AppColors.darkPrimary : AppColors.lightPrimary;
    final surfaceColor =
        isDark ? AppColors.darkSurface : AppColors.lightSurface;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Sermons'),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Barre de recherche
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 12,
              ),
              child: Container(
                decoration: BoxDecoration(
                  color: surfaceColor,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: TextField(
                  controller: searchController,
                  onChanged: (value) {
                    controller.search(value);
                  },
                  style: TextStyle(
                    fontFamily: 'Outfit',
                    fontSize: 14,
                    color: textColor,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Rechercher un sermon ou prédicateur',
                    hintStyle: TextStyle(
                      fontFamily: 'Outfit',
                      fontSize: 13,
                      color: secondaryColor,
                    ),
                    prefixIcon: Icon(
                      Iconsax.search_normal,
                      size: 18,
                      color: secondaryColor,
                    ),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(
                      vertical: 14,
                    ),
                  ),
                ),
              ),
            ),

            // Liste des sermons
            Expanded(
              child: Obx(() {
                if (controller.isLoading.value) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (controller.sermons.isEmpty) {
                  return _buildEmptyState(textColor, secondaryColor, primaryColor);
                }

                return RefreshIndicator(
                  color: primaryColor,
                  onRefresh: controller.refreshSermons,
                  child: ListView.separated(
                    controller: scrollController,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    physics: const AlwaysScrollableScrollPhysics(),
                    itemCount: controller.sermons.length + 1,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      if (index == controller.sermons.length) {
                        return Obx(() {
                          if (controller.isLoadingMore.value) {
                            return const Padding(
                              padding: EdgeInsets.symmetric(vertical: 16),
                              child: Center(
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              ),
                            );
                          }
                          return const SizedBox(height: 20);
                        });
                      }

                      final sermon = controller.sermons[index];
                      return _buildSermonListItem(
                        sermon,
                        isDark,
                        textColor,
                        secondaryColor,
                        primaryColor,
                      );
                    },
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }


  Widget _buildEmptyState(
    Color textColor,
    Color secondaryColor,
    Color primaryColor,
  ) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: primaryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Icon(
                Iconsax.video_square,
                size: 36,
                color: primaryColor,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Aucun sermon trouvé',
              style: TextStyle(
                fontFamily: 'Outfit',
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: textColor,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Essayez une autre recherche',
              style: TextStyle(
                fontFamily: 'Outfit',
                fontSize: 13,
                color: secondaryColor,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSermonListItem(
    dynamic sermon,
    bool isDark,
    Color textColor,
    Color secondaryColor,
    Color primaryColor,
  ) {
    return GestureDetector(
      onTap: () {
         Get.toNamed(AppRoutes.sermonDetail, arguments: sermon);
      },
      child: Container(
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkSurface : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: AppColors.lightSecondary.withOpacity(0.12),
            width: 0.5,
          ),
        ),
        padding: const EdgeInsets.all(10),
        child: Row(
          children: [
            // Miniature
            Stack(
              alignment: Alignment.center,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: sermon.thumbnailUrl != null &&
                          sermon.thumbnailUrl.toString().isNotEmpty
                      ? Image.network(
                          sermon.thumbnailUrl,
                          width: 90,
                          height: 70,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) =>
                              _buildThumbPlaceholder(),
                        )
                      : _buildThumbPlaceholder(),
                ),
                Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.5),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Iconsax.play5,
                    color: Colors.white,
                    size: 13,
                  ),
                ),
              ],
            ),

            const SizedBox(width: 14),

            // Infos
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    sermon.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: 'Outfit',
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: textColor,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 6),
                  if (sermon.preacher != null)
                    Row(
                      children: [
                        Icon(Iconsax.user, size: 12, color: secondaryColor),
                        const SizedBox(width: 4),
                        Text(
                          sermon.preacher,
                          style: TextStyle(
                            fontFamily: 'Outfit',
                            fontSize: 12,
                            color: secondaryColor,
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),

            Icon(
              Iconsax.arrow_right_3,
              size: 18,
              color: secondaryColor,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildThumbPlaceholder() {
    return Container(
      width: 90,
      height: 70,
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
          size: 20,
          color: Colors.white.withOpacity(0.55),
        ),
      ),
    );
  }
}