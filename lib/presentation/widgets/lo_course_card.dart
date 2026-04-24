import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_dimensions.dart';
import '../../core/theme/app_text_styles.dart';
import '../../domain/entities/course.dart';
import 'lo_progress_bar.dart';
import 'lo_thumbnail.dart';
import 'lo_badge.dart';

class LOCourseCardHorizontal extends StatelessWidget {
  const LOCourseCardHorizontal({super.key, required this.course, required this.onTap});

  final Course course;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(AppDimensions.md),
        decoration: BoxDecoration(
          color: AppColors.cardBg,
          border: Border.all(color: AppColors.border),
          borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
        ),
        child: Row(
          children: [
            LOThumbnail(size: AppDimensions.thumbnailLg, gradientIndex: course.thumbnailGradientIndex),
            const SizedBox(width: AppDimensions.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (course.badge != CourseBadge.none)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: LOBadge.fromCourseBadge(course.badge),
                    ),
                  Text(course.title, style: AppTextStyles.labelMedium, maxLines: 2, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.star_rounded, color: AppColors.amber, size: 12),
                      const SizedBox(width: 3),
                      Text(
                        '${course.rating} · ${_formatStudents(course.studentsCount)} · ${course.durationHours}h',
                        style: AppTextStyles.captionLarge.copyWith(color: AppColors.textMuted, fontSize: 11),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Text(
                        course.isFree ? 'Free' : '\$${course.price.toStringAsFixed(0)}',
                        style: AppTextStyles.numXs.copyWith(color: AppColors.accent),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatStudents(int count) {
    if (count >= 1000) return '${(count / 1000).toStringAsFixed(1)}k';
    return '$count';
  }
}

class LOCourseCardFeatured extends StatelessWidget {
  const LOCourseCardFeatured({super.key, required this.course, required this.onTap});

  final Course course;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: AppDimensions.featuredCardWidth,
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.cardBg,
            border: Border.all(color: AppColors.border),
            borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              LOThumbnail(
                size: AppDimensions.featuredCardWidth,
                height: AppDimensions.featuredCardImageHeight,
                gradientIndex: course.thumbnailGradientIndex,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(AppDimensions.radiusCard)),
              ),
              Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(course.title, style: AppTextStyles.labelXs, maxLines: 2, overflow: TextOverflow.ellipsis),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(Icons.star_rounded, color: AppColors.amber, size: 10),
                        const SizedBox(width: 2),
                        Text('${course.rating} · ${course.durationHours}h',
                            style: AppTextStyles.captionLarge.copyWith(fontSize: 10, color: AppColors.textMuted)),
                      ],
                    ),
                    if (course.enrolled && course.progress > 0) ...[
                      const SizedBox(height: 6),
                      LOProgressBar(value: course.progress),
                    ],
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
