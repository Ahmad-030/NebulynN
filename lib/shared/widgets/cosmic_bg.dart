import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class CosmicBg extends StatelessWidget {
  final String imagePath;
  final Widget child;
  final Color overlayColor;
  final double overlayOpacity;

  const CosmicBg({
    super.key,
    required this.imagePath,
    required this.child,
    this.overlayColor = AppColors.deepCosmic,
    this.overlayOpacity = 0.35,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(
          imagePath,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => Container(
            decoration: const BoxDecoration(gradient: AppColors.cosmicGradient),
          ),
        ),
        Container(
          color: overlayColor.withOpacity(overlayOpacity),
        ),
        child,
      ],
    );
  }
}
