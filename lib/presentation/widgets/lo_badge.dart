import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/app_dimensions.dart';
import '../../domain/entities/course.dart';

class LOBadge extends StatelessWidget {
  const LOBadge({super.key, required this.label, required this.bg, required this.fg, this.border});

  final String label;
  final Color bg;
  final Color fg;
  final Color? border;

  factory LOBadge.fromCourseBadge(CourseBadge badge) => switch (badge) {
        CourseBadge.bestseller => const LOBadge(
            label: 'BESTSELLER',
            bg: AppColors.primaryTint20,
            fg: AppColors.primaryLight,
          ),
        CourseBadge.free => const LOBadge(
            label: 'FREE',
            bg: AppColors.greenTint15,
            fg: AppColors.green,
          ),
        CourseBadge.quiz => const LOBadge(
            label: 'QUIZ',
            bg: AppColors.accentTint12,
            fg: AppColors.accent,
          ),
        CourseBadge.none => const LOBadge(label: '', bg: Colors.transparent, fg: Colors.transparent),
      };

  @override
  Widget build(BuildContext context) {
    if (label.isEmpty) return const SizedBox.shrink();
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(AppDimensions.radiusSm),
        border: border != null ? Border.all(color: border!) : null,
      ),
      child: Text(label, style: AppTextStyles.badge.copyWith(color: fg)),
    );
  }
}

class LOVerifiedBadge extends StatelessWidget {
  const LOVerifiedBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.accentTint15,
        border: Border.all(color: AppColors.accentTint20),
        borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.star_rounded, color: AppColors.accent, size: 10),
          const SizedBox(width: 4),
          Text('VERIFIED', style: AppTextStyles.badgeXs.copyWith(color: AppColors.accent)),
        ],
      ),
    );
  }
}
