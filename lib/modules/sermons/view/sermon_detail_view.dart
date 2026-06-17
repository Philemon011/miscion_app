import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/youtube_helper.dart';
import '../../../data/models/sermon_model.dart';
import '../../../shared/widgets/youtube_player_widget.dart';

class SermonDetailView extends StatelessWidget {
  const SermonDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final SermonModel sermon = Get.arguments as SermonModel;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor =
        isDark ? AppColors.darkTextPrimary : AppColors.lightTextPrimary;
    final secondaryColor =
        isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary;
    final primaryColor =
        isDark ? AppColors.darkPrimary : AppColors.lightPrimary;

    final videoId = YoutubeHelper.extractVideoId(sermon.youtubeUrl);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Bouton retour flottant sur le player
              Stack(
                children: [
                  videoId != null
                      ? YoutubePlayerWidget(videoId: videoId)
                      : Container(
                          width: double.infinity,
                          height: 220,
                          color: primaryColor.withOpacity(0.1),
                          child: Center(
                            child: Icon(
                              Iconsax.video_slash,
                              size: 40,
                              color: primaryColor,
                            ),
                          ),
                        ),
                  Positioned(
                    top: 12,
                    left: 12,
                    child: GestureDetector(
                      onTap: () => Get.back(),
                      child: Container(
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.5),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Iconsax.arrow_left_2,
                          color: Colors.white,
                          size: 18,
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Titre
                    Text(
                      sermon.title,
                      style: TextStyle(
                        fontFamily: 'Outfit',
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: textColor,
                        height: 1.3,
                      ),
                    ),

                    const SizedBox(height: 14),

                    // Prédicateur + Date
                    Row(
                      children: [
                        if (sermon.preacher != null) ...[
                          Icon(Iconsax.user, size: 15, color: secondaryColor),
                          const SizedBox(width: 6),
                          Text(
                            sermon.preacher!,
                            style: TextStyle(
                              fontFamily: 'Outfit',
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              color: secondaryColor,
                            ),
                          ),
                          const SizedBox(width: 16),
                        ],
                        if (sermon.preachedAt != null) ...[
                          Icon(Iconsax.calendar_1,
                              size: 15, color: secondaryColor),
                          const SizedBox(width: 6),
                          Text(
                            '${sermon.preachedAt!.day.toString().padLeft(2, '0')}/${sermon.preachedAt!.month.toString().padLeft(2, '0')}/${sermon.preachedAt!.year}',
                            style: TextStyle(
                              fontFamily: 'Outfit',
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              color: secondaryColor,
                            ),
                          ),
                        ],
                      ],
                    ),

                    const SizedBox(height: 24),

                    Divider(
                      color: secondaryColor.withOpacity(0.15),
                    ),

                    const SizedBox(height: 20),

                    // Bouton Prendre des notes
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          // Navigation vers prise de notes (à venir)
                        },
                        icon: const Icon(Iconsax.edit, size: 18),
                        label: const Text('Prendre des notes'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryColor,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          textStyle: const TextStyle(
                            fontFamily: 'Outfit',
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Bouton Partager
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: () {
                          // Partage (à venir si besoin)
                        },
                        icon: Icon(Iconsax.share, size: 18, color: primaryColor),
                        label: Text(
                          'Partager ce sermon',
                          style: TextStyle(
                            fontFamily: 'Outfit',
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: primaryColor,
                          ),
                        ),
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(color: primaryColor, width: 1.5),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}