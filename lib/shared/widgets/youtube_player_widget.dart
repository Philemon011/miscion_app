import 'package:flutter/material.dart';
import 'package:pod_player/pod_player.dart';
import '../../core/constants/app_colors.dart';

class YoutubePlayerWidget extends StatefulWidget {
  final String videoId;
  final bool autoPlay;

  const YoutubePlayerWidget({
    super.key,
    required this.videoId,
    this.autoPlay = false,
  });

  @override
  State<YoutubePlayerWidget> createState() => _YoutubePlayerWidgetState();
}

class _YoutubePlayerWidgetState extends State<YoutubePlayerWidget> {
  late PodPlayerController controller;

  @override
  void initState() {
    super.initState();
    controller = PodPlayerController(
      playVideoFrom: PlayVideoFrom.youtube(
        'https://www.youtube.com/watch?v=${widget.videoId}',
      ),
      podPlayerConfig: const PodPlayerConfig(
        autoPlay: false,
        isLooping: false,
      ),
    )..initialise();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: AspectRatio(
        aspectRatio: 16 / 9,
        child: PodVideoPlayer(
          controller: controller,
          videoThumbnail: null,
          podProgressBarConfig: const PodProgressBarConfig(
            playingBarColor: AppColors.lightPrimary,
            circleHandlerColor: AppColors.lightPrimary,
          ),
        ),
      ),
    );
  }
}