import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_dimensions.dart';

final _thumbnailGradients = [
  AppColors.certCard,
  AppColors.heroGradient,
  AppColors.courseDetailHero,
  const LinearGradient(colors: [Color(0xFF0A2010), Color(0xFF10B981)]),
  const LinearGradient(colors: [Color(0xFF1A0A0A), Color(0xFF4C1D1D)]),
];

final _thumbnailIcons = [
  Icons.code_rounded,
  Icons.hub_rounded,
  Icons.palette_rounded,
  Icons.language_rounded,
  Icons.bar_chart_rounded,
];

class LOThumbnail extends StatelessWidget {
  const LOThumbnail({
    super.key,
    required this.size,
    required this.gradientIndex,
    this.height,
    this.borderRadius,
  });

  final double size;
  final int gradientIndex;
  final double? height;
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    final idx = gradientIndex % _thumbnailGradients.length;
    return Container(
      width: size,
      height: height ?? size,
      decoration: BoxDecoration(
        gradient: _thumbnailGradients[idx],
        borderRadius: borderRadius ?? BorderRadius.circular(AppDimensions.radiusMd),
      ),
      child: Center(
        child: Icon(
          _thumbnailIcons[idx],
          color: Colors.white.withAlpha(38),
          size: (height ?? size) * 0.4,
        ),
      ),
    );
  }
}
