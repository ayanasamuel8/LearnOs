import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_dimensions.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/learnos_colors.dart';
import '../../../domain/entities/course.dart';
import '../../providers/course_detail_notifier.dart';
import '../../widgets/lo_avatar.dart';
import '../../widgets/lo_buttons.dart';
import '../../widgets/lo_shimmer.dart';
import '../../widgets/lo_thumbnail.dart';

class CourseDetailScreen extends ConsumerWidget {
  const CourseDetailScreen({super.key, required this.courseId});
  final String courseId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final courseAsync = ref.watch(courseDetailNotifierProvider(courseId));

    return courseAsync.when(
      loading: () => const Scaffold(
        backgroundColor: AppColors.surface,
        body: Center(child: CircularProgressIndicator(color: AppColors.primary)),
      ),
      error: (e, _) => Scaffold(
        backgroundColor: AppColors.surface,
        body: LOErrorView(message: e.toString(), onRetry: () => ref.invalidate(courseDetailNotifierProvider(courseId))),
      ),
      data: (course) => _CourseDetailView(course: course, courseId: courseId, ref: ref),
    );
  }
}

class _CourseDetailView extends StatefulWidget {
  const _CourseDetailView({required this.course, required this.courseId, required this.ref});
  final Course course;
  final String courseId;
  final WidgetRef ref;

  @override
  State<_CourseDetailView> createState() => _CourseDetailViewState();
}

class _CourseDetailViewState extends State<_CourseDetailView> {
  int _tab = 0;
  static const _tabs = ['Overview', 'Curriculum', 'Instructor', 'Reviews'];

  @override
  Widget build(BuildContext context) {
    final course = widget.course;
    return Scaffold(
      backgroundColor: context.lc.surface,
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              SliverToBoxAdapter(child: _buildHero(context, course)),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(course.title, style: AppTextStyles.headlineMedium),
                      const SizedBox(height: 12),
                      // Instructor row
                      Row(
                        children: [
                          LOAvatar(initials: course.instructorAvatar, size: 32),
                          const SizedBox(width: 10),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(course.instructor, style: AppTextStyles.inter(12, FontWeight.w600)),
                              Row(
                                children: [
                                  Icon(Icons.star_rounded, color: AppColors.amber, size: 11),
                                  const SizedBox(width: 3),
                                  Text('${course.rating} · ${_fmtFollowers(course.instructorFollowers)} followers',
                                      style: AppTextStyles.muted),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      // Stats box
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: AppColors.cardBg,
                          border: Border.all(color: AppColors.border),
                          borderRadius: BorderRadius.circular(AppDimensions.radiusButton),
                        ),
                        child: IntrinsicHeight(
                          child: Row(
                            children: [
                              _buildStat(_fmtStudents(course.studentsCount), 'students'),
                              const VerticalDivider(color: AppColors.border, width: 1),
                              _buildStat('${course.durationHours}h', 'duration'),
                              const VerticalDivider(color: AppColors.border, width: 1),
                              _buildStat(course.levelLabel, 'level'),
                              const VerticalDivider(color: AppColors.border, width: 1),
                              _buildStat(course.language, 'language'),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      // Tab bar
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: List.generate(_tabs.length, (i) {
                            final isActive = i == _tab;
                            return GestureDetector(
                              onTap: () => setState(() => _tab = i),
                              child: Container(
                                padding: const EdgeInsets.only(bottom: 12, right: 24),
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
                      const SizedBox(height: 14),
                      _buildTabContent(course),
                      const SizedBox(height: 100),
                    ],
                  ),
                ),
              ),
            ],
          ),
          // Sticky bottom
          Positioned(
            bottom: 0, left: 0, right: 0,
            child: Container(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
              decoration: BoxDecoration(
                color: context.lc.surface,
                border: const Border(top: BorderSide(color: AppColors.border)),
              ),
              child: Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        course.isFree ? 'Free' : '\$${course.price.toStringAsFixed(0)}',
                        style: AppTextStyles.numLarge.copyWith(color: AppColors.textPrimary),
                      ),
                      if (course.originalPrice != null)
                        Text(
                          '\$${course.originalPrice!.toStringAsFixed(0)}',
                          style: AppTextStyles.captionLarge.copyWith(
                            color: AppColors.textMuted,
                            decoration: TextDecoration.lineThrough,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: LOButtonLime(
                      label: course.enrolled ? 'Continue Learning' : 'Enroll Now',
                      onTap: () {
                        if (course.enrolled) {
                          context.push('/course/${course.id}/player');
                        } else {
                          widget.ref.read(courseDetailNotifierProvider(widget.courseId).notifier).enroll();
                        }
                      },
                      pulse: !course.enrolled,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHero(BuildContext context, Course course) {
    return Stack(
      children: [
        LOThumbnail(
          size: double.infinity,
          height: AppDimensions.heroHeight,
          gradientIndex: course.thumbnailGradientIndex,
          borderRadius: BorderRadius.zero,
        ),
        Positioned.fill(
          child: Container(
            decoration: const BoxDecoration(gradient: AppColors.courseDetailHero),
            child: Center(
              child: Container(
                width: AppDimensions.playButtonLg,
                height: AppDimensions.playButtonLg,
                decoration: BoxDecoration(
                  color: AppColors.overlay15,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.overlay15, width: 1.5),
                ),
                child: GestureDetector(
                  onTap: () => context.push('/course/${course.id}/player'),
                  child: const Icon(Icons.play_arrow_rounded, color: Colors.white, size: 32),
                ),
              ),
            ),
          ),
        ),
        Positioned(
          top: 12, left: 12,
          child: GestureDetector(
            onTap: () => context.pop(),
            child: Container(
              width: 36, height: 36,
              decoration: BoxDecoration(
                color: Colors.black.withAlpha(102),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.arrow_back_rounded, color: Colors.white, size: 20),
            ),
          ),
        ),
        Positioned(
          top: 12, right: 12,
          child: GestureDetector(
            onTap: () {},
            child: Container(
              width: 36, height: 36,
              decoration: BoxDecoration(
                color: Colors.black.withAlpha(102),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.share_outlined, color: Colors.white, size: 18),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTabContent(Course course) {
    return switch (_tab) {
      0 => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("What you'll learn", style: AppTextStyles.labelMedium),
            const SizedBox(height: 10),
            ...course.whatYouLearn.map((item) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 16, height: 16,
                        decoration: BoxDecoration(
                          color: AppColors.accentTint15,
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Icon(Icons.check_rounded, color: AppColors.accent, size: 10),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(child: Text(item, style: AppTextStyles.bodySmall)),
                    ],
                  ),
                )),
            const SizedBox(height: 16),
            Text(course.description, style: AppTextStyles.captionLarge),
          ],
        ),
      1 => const Center(child: Padding(
          padding: EdgeInsets.all(32),
          child: Text('Curriculum coming soon', style: TextStyle(color: AppColors.textMuted)),
        )),
      2 => const Center(child: Padding(
          padding: EdgeInsets.all(32),
          child: Text('Instructor profile coming soon', style: TextStyle(color: AppColors.textMuted)),
        )),
      _ => const Center(child: Padding(
          padding: EdgeInsets.all(32),
          child: Text('Reviews coming soon', style: TextStyle(color: AppColors.textMuted)),
        )),
    };
  }

  Widget _buildStat(String value, String label) {
    return Expanded(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(value, style: AppTextStyles.numXs),
          const SizedBox(height: 2),
          Text(label, style: AppTextStyles.muted.copyWith(fontSize: 10)),
        ],
      ),
    );
  }

  String _fmtStudents(int n) => n >= 1000 ? '${(n / 1000).toStringAsFixed(1)}k' : '$n';
  String _fmtFollowers(int n) => n >= 1000 ? '${(n / 1000).toStringAsFixed(1)}k' : '$n';
}
