import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_dimensions.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/learnos_colors.dart';
import '../../../domain/entities/course.dart';
import '../../providers/course_list_notifier.dart';
import '../../widgets/lo_progress_bar.dart';
import '../../widgets/lo_shimmer.dart';
import '../../widgets/lo_thumbnail.dart';

class MyLearningScreen extends ConsumerStatefulWidget {
  const MyLearningScreen({super.key});

  @override
  ConsumerState<MyLearningScreen> createState() => _MyLearningScreenState();
}

class _MyLearningScreenState extends ConsumerState<MyLearningScreen> {
  int _tab = 0;
  static const _tabs = ['In Progress', 'Completed', 'Saved'];

  @override
  Widget build(BuildContext context) {
    final coursesAsync = ref.watch(courseListNotifierProvider);

    return Scaffold(
      backgroundColor: context.lc.surface,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
              child: Text('My Learning', style: AppTextStyles.headlineMedium),
            ),
            // Tab bar
            Container(
              decoration: const BoxDecoration(
                border: Border(bottom: BorderSide(color: AppColors.trackBg)),
              ),
              child: Row(
                children: List.generate(_tabs.length, (i) {
                  final isActive = i == _tab;
                  return GestureDetector(
                    onTap: () => setState(() => _tab = i),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      decoration: BoxDecoration(
                        border: Border(bottom: BorderSide(
                          color: isActive ? AppColors.primary : Colors.transparent,
                          width: 2,
                        )),
                      ),
                      child: Text(
                        _tabs[i],
                        style: AppTextStyles.tabLabel.copyWith(
                          color: isActive ? AppColors.primary : AppColors.textInactive,
                          fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
            Expanded(
              child: coursesAsync.when(
                loading: () => const Padding(
                  padding: EdgeInsets.all(AppDimensions.screen),
                  child: LOCourseListSkeleton(),
                ),
                error: (e, _) => LOErrorView(
                  message: e.toString(),
                  onRetry: () => ref.invalidate(courseListNotifierProvider),
                ),
                data: (courses) {
                  final enrolled = courses.where((c) => c.enrolled).toList();
                  final inProgress = enrolled.where((c) => c.progress > 0 && c.progress < 1).toList();
                  final completed = enrolled.where((c) => c.progress >= 1).toList();
                  final saved = courses.where((c) => !c.enrolled).take(2).toList();

                  final display = switch (_tab) {
                    0 => inProgress,
                    1 => completed,
                    _ => saved,
                  };

                  if (display.isEmpty) {
                    return LOEmptyView(
                      message: _tab == 0
                          ? 'No courses in progress.\nStart learning something new!'
                          : _tab == 1
                              ? 'No completed courses yet.\nKeep going!'
                              : 'No saved courses.',
                    );
                  }

                  return ListView.separated(
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
                    itemCount: display.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 14),
                    itemBuilder: (_, i) => _LearningCourseRow(
                      course: display[i],
                      onTap: () => context.push('/course/${display[i].id}'),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LearningCourseRow extends StatelessWidget {
  const _LearningCourseRow({required this.course, required this.onTap});
  final Course course;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.cardBg,
          border: Border.all(color: AppColors.border),
          borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
        ),
        child: Row(
          children: [
            LOThumbnail(size: AppDimensions.thumbnailMd, gradientIndex: course.thumbnailGradientIndex),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(course.title, style: AppTextStyles.labelMedium, maxLines: 2, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 3),
                  Text(
                    'Chapter ${course.currentChapter} of ${course.totalChapters}',
                    style: AppTextStyles.muted,
                  ),
                  const SizedBox(height: 8),
                  LOProgressBar(value: course.progress),
                  const SizedBox(height: 5),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(course.progressLabel, style: AppTextStyles.numXs.copyWith(fontSize: 12, color: AppColors.accent)),
                      Text(
                        '~${_hoursLeft(course.progress, course.durationHours)}h left',
                        style: AppTextStyles.muted,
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

  String _hoursLeft(double progress, int totalHours) {
    final left = (totalHours * (1 - progress)).round();
    return '$left';
  }
}
