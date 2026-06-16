import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class PlaceholderView extends StatelessWidget {
  final String title;
  const PlaceholderView({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Text(
          title,
          style: const TextStyle(
            fontFamily: 'Outfit',
            fontSize: 24,
            fontWeight: FontWeight.w600,
            color: AppColors.lightPrimary,
          ),
        ),
      ),
    );
  }
}