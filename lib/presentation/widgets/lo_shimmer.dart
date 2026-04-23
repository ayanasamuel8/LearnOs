import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_dimensions.dart';

class LOShimmerBox extends StatelessWidget {
  const LOShimmerBox({super.key, required this.width, required this.height, this.radius = AppDimensions.radiusMd});

  final double width;
  final double height;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: AppColors.trackBg,
        borderRadius: BorderRadius.circular(radius),
      ),
    )
        .animate(onPlay: (c) => c.repeat(reverse: true))
        .shimmer(duration: 1200.ms, color: AppColors.border);
  }
}

class LOCourseListSkeleton extends StatelessWidget {
  const LOCourseListSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: 4,
      separatorBuilder: (_, __) => const SizedBox(height: AppDimensions.md),
      itemBuilder: (_, __) => Container(
        padding: const EdgeInsets.all(AppDimensions.md),
        decoration: BoxDecoration(
          color: AppColors.cardBg,
          border: Border.all(color: AppColors.border),
          borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
        ),
        child: Row(
          children: [
            LOShimmerBox(width: AppDimensions.thumbnailLg, height: AppDimensions.thumbnailLg, radius: AppDimensions.radiusMd),
            const SizedBox(width: AppDimensions.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const LOShimmerBox(width: double.infinity, height: 14),
                  const SizedBox(height: 8),
                  const LOShimmerBox(width: 120, height: 10),
                  const SizedBox(height: 8),
                  const LOShimmerBox(width: 60, height: 10),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class LOErrorView extends StatelessWidget {
  const LOErrorView({super.key, required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.wifi_off_rounded, color: AppColors.textMuted, size: 48),
            const SizedBox(height: 16),
            Text('Something went wrong', style: Theme.of(context).textTheme.titleSmall?.copyWith(color: AppColors.textPrimary)),
            const SizedBox(height: 8),
            Text(message, style: TextStyle(color: AppColors.textMuted, fontSize: 12), textAlign: TextAlign.center),
            const SizedBox(height: 24),
            TextButton(
              onPressed: onRetry,
              child: const Text('Try again', style: TextStyle(color: AppColors.primary)),
            ),
          ],
        ),
      ),
    );
  }
}

class LOEmptyView extends StatelessWidget {
  const LOEmptyView({super.key, required this.message, this.icon = Icons.school_outlined});

  final String message;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: AppColors.textMuted, size: 48),
            const SizedBox(height: 16),
            Text(message, style: const TextStyle(color: AppColors.textMuted, fontSize: 14), textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
