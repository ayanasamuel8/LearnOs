import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_dimensions.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/learnos_colors.dart';
import '../../../domain/entities/course.dart';
import '../../providers/course_list_notifier.dart';
import '../../providers/search_notifier.dart';
import '../../widgets/lo_badge.dart';
import '../../widgets/lo_shimmer.dart';
import '../../widgets/lo_thumbnail.dart';

class BrowseScreen extends ConsumerStatefulWidget {
  const BrowseScreen({super.key});

  @override
  ConsumerState<BrowseScreen> createState() => _BrowseScreenState();
}

class _BrowseScreenState extends ConsumerState<BrowseScreen> {
  final _searchCtrl = TextEditingController();
  static const _filters = ['All', 'Development', 'Design', 'Business', 'Data'];

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final coursesAsync = ref.watch(courseListNotifierProvider);
    final searchState = ref.watch(searchNotifierProvider);

    final displayCourses = searchState.query.isNotEmpty || searchState.activeFilter != 'All'
        ? searchState.results
        : coursesAsync.valueOrNull ?? [];

    return Scaffold(
      backgroundColor: context.lc.surface,
      body: SafeArea(
        child: Column(
          children: [
            // Sticky header
            Container(
              color: context.lc.surface,
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Explore', style: AppTextStyles.headlineMedium),
                  const SizedBox(height: 12),
                  // Search
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.fieldBg,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppColors.fieldBorder),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                    child: Row(
                      children: [
                        const Icon(Icons.search_rounded, color: AppColors.textMuted, size: 18),
                        const SizedBox(width: 10),
                        Expanded(
                          child: TextField(
                            controller: _searchCtrl,
                            onChanged: (v) => ref.read(searchNotifierProvider.notifier).search(v),
                            style: AppTextStyles.bodyMedium,
                            decoration: InputDecoration(
                              hintText: 'Search courses, topics...',
                              hintStyle: AppTextStyles.bodyMedium.copyWith(color: AppColors.textMuted),
                              border: InputBorder.none,
                              isDense: true,
                              contentPadding: EdgeInsets.zero,
                            ),
                          ),
                        ),
                        if (_searchCtrl.text.isNotEmpty)
                          GestureDetector(
                            onTap: () {
                              _searchCtrl.clear();
                              ref.read(searchNotifierProvider.notifier).search('');
                            },
                            child: const Icon(Icons.close_rounded, color: AppColors.textMuted, size: 18),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  // Filter chips
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: _filters.map((f) {
                        final isActive = searchState.activeFilter == f;
                        return GestureDetector(
                          onTap: () => ref.read(searchNotifierProvider.notifier).setFilter(f),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            margin: const EdgeInsets.only(right: 8),
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                            decoration: BoxDecoration(
                              color: isActive ? AppColors.primary : AppColors.fieldBg,
                              borderRadius: BorderRadius.circular(20),
                              border: isActive ? null : Border.all(color: AppColors.trackBg),
                            ),
                            child: Text(
                              f,
                              style: AppTextStyles.chipLabel.copyWith(
                                color: isActive ? Colors.white : AppColors.textMuted,
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${displayCourses.length} courses found',
                        style: AppTextStyles.bodySmall.copyWith(color: AppColors.textMuted),
                      ),
                      Text('Filter', style: AppTextStyles.link),
                    ],
                  ),
                ],
              ),
            ),

            // Course list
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
                data: (_) => displayCourses.isEmpty
                    ? const LOEmptyView(message: 'No courses match your search.', icon: Icons.search_off_rounded)
                    : ListView.separated(
                        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                        itemCount: displayCourses.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 12),
                        itemBuilder: (_, i) => _BrowseCourseRow(
                          course: displayCourses[i],
                          onTap: () => context.push('/course/${displayCourses[i].id}'),
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BrowseCourseRow extends StatelessWidget {
  const _BrowseCourseRow({required this.course, required this.onTap});
  final Course course;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.cardBg,
          border: Border.all(color: AppColors.border),
          borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
        ),
        child: Row(
          children: [
            LOThumbnail(size: AppDimensions.thumbnailLg, gradientIndex: course.thumbnailGradientIndex),
            const SizedBox(width: 12),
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
                      Icon(Icons.star_rounded, color: AppColors.amber, size: 11),
                      const SizedBox(width: 3),
                      Expanded(
                        child: Text(
                          '${course.rating} · ${_fmtStudents(course.studentsCount)} · ${course.durationHours}h',
                          style: AppTextStyles.captionLarge.copyWith(fontSize: 11, color: AppColors.textMuted),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Text(
                    course.isFree ? 'Free' : '\$${course.price.toStringAsFixed(0)}',
                    style: AppTextStyles.numXs.copyWith(color: AppColors.accent),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _fmtStudents(int n) => n >= 1000 ? '${(n / 1000).toStringAsFixed(1)}k students' : '$n students';
}
