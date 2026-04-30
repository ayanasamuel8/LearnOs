import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'dart:math' as math;
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_dimensions.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/learnos_colors.dart';
import '../../../domain/entities/course.dart';
import '../../providers/course_list_notifier.dart';
import '../../providers/notification_notifier.dart';
import '../../widgets/lo_avatar.dart';
import '../../widgets/lo_course_card.dart';
import '../../widgets/lo_shimmer.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  static const _categories = ['Development', 'Design', 'Business', 'Data'];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final coursesAsync = ref.watch(courseListNotifierProvider);
    final unread = ref.watch(
      notificationNotifierProvider.select((s) => s.valueOrNull?.where((n) => !n.isRead).length ?? 0),
    );

    return Scaffold(
      backgroundColor: context.lc.surface,
      body: SafeArea(
        child: coursesAsync.when(
          loading: () => const _HomeSkeletonView(),
          error: (e, _) => LOErrorView(message: e.toString(), onRetry: () => ref.invalidate(courseListNotifierProvider)),
          data: (courses) => _HomeContentView(courses: courses, unreadCount: unread),
        ),
      ),
    );
  }
}

class _HomeContentView extends StatefulWidget {
  const _HomeContentView({required this.courses, required this.unreadCount});
  final List<Course> courses;
  final int unreadCount;

  @override
  State<_HomeContentView> createState() => _HomeContentViewState();
}

class _HomeContentViewState extends State<_HomeContentView> with SingleTickerProviderStateMixin {
  late AnimationController _ringCtrl;
  late Animation<double> _ringProgress;
  int _activeCategory = 0;

  @override
  void initState() {
    super.initState();
    _ringCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 1500));
    _ringProgress = Tween<double>(begin: 0, end: 0.72).animate(
      CurvedAnimation(parent: _ringCtrl, curve: const Interval(0.1, 1.0, curve: Curves.fastOutSlowIn)),
    );
    Future.delayed(200.ms, () {
      if (mounted) _ringCtrl.forward();
    });
  }

  @override
  void dispose() {
    _ringCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final enrolled = widget.courses.where((c) => c.enrolled && c.progress > 0).toList();
    final featured = widget.courses.take(4).toList();
    final heroCoruse = enrolled.isNotEmpty ? enrolled.first : null;

    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Good morning,', style: AppTextStyles.inter(11, FontWeight.w400, color: AppColors.textMuted)),
                      Text('Ayana 👋', style: AppTextStyles.headlineMedium),
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: () => context.go('/notifications'),
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        width: 36, height: 36,
                        decoration: BoxDecoration(
                          color: AppColors.iconBg,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.notifications_outlined, color: AppColors.textPrimary, size: 20),
                      ),
                      if (widget.unreadCount > 0)
                        Positioned(
                          top: 0, right: 0,
                          child: Container(
                            width: 8, height: 8,
                            decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                GestureDetector(
                  onTap: () => context.go('/profile'),
                  child: const LOAvatar(initials: 'A', size: 36),
                ),
              ],
            ),
          ).animate().fadeIn(duration: 500.ms).slideY(begin: 0.12, end: 0),
          const SizedBox(height: AppDimensions.section),

          // Stats row
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppDimensions.screen),
            child: Row(
              children: [
                _StatCard(value: '12', label: 'Courses'),
                const SizedBox(width: AppDimensions.sm),
                _StatCard(value: '48h', label: 'Learned'),
                const SizedBox(width: AppDimensions.sm),
                _StatCard(value: '3 🏆', label: 'Certs'),
              ],
            ),
          ).animate(delay: 100.ms).fadeIn(duration: 500.ms).slideY(begin: 0.12, end: 0),
          const SizedBox(height: AppDimensions.section),

          // Continue Learning hero
          if (heroCoruse != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppDimensions.screen),
              child: _ContinueLearningCard(course: heroCoruse, ringAnimation: _ringProgress),
            ).animate(delay: 200.ms).fadeIn(duration: 500.ms).slideY(begin: 0.12, end: 0),
          if (heroCoruse != null) const SizedBox(height: AppDimensions.section),

          // Categories
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppDimensions.screen),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Categories', style: AppTextStyles.labelLarge),
                GestureDetector(
                  onTap: () => context.go('/browse'),
                  child: Text('See all', style: AppTextStyles.link),
                ),
              ],
            ),
          ).animate(delay: 250.ms).fadeIn(duration: 500.ms),
          const SizedBox(height: 10),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: AppDimensions.screen),
            child: Row(
              children: List.generate(HomeScreen._categories.length, (i) {
                final isActive = i == _activeCategory;
                return GestureDetector(
                  onTap: () => setState(() => _activeCategory = i),
                  child: AnimatedContainer(
                    duration: 200.ms,
                    margin: const EdgeInsets.only(right: AppDimensions.sm),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                    decoration: BoxDecoration(
                      color: isActive ? AppColors.primary : AppColors.fieldBg,
                      borderRadius: BorderRadius.circular(20),
                      border: isActive ? null : Border.all(color: AppColors.trackBg),
                    ),
                    child: Text(
                      HomeScreen._categories[i],
                      style: AppTextStyles.chipLabel.copyWith(
                        color: isActive ? Colors.white : AppColors.textMuted,
                      ),
                    ),
                  ),
                );
              }),
            ),
          ).animate(delay: 280.ms).fadeIn(duration: 500.ms),
          const SizedBox(height: AppDimensions.section),

          // Featured
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppDimensions.screen),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Featured', style: AppTextStyles.labelLarge),
                GestureDetector(
                  onTap: () => context.go('/browse'),
                  child: Text('See all', style: AppTextStyles.link),
                ),
              ],
            ),
          ).animate(delay: 300.ms).fadeIn(duration: 500.ms),
          const SizedBox(height: 10),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: AppDimensions.screen),
            child: Row(
              children: featured.map((c) => Padding(
                padding: const EdgeInsets.only(right: 12),
                child: LOCourseCardFeatured(
                  course: c,
                  onTap: () => context.push('/course/${c.id}'),
                ),
              )).toList(),
            ),
          ).animate(delay: 320.ms).fadeIn(duration: 500.ms),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.value, required this.label});
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(AppDimensions.lg),
        decoration: BoxDecoration(
          color: AppColors.cardBg,
          border: Border.all(color: AppColors.border),
          borderRadius: BorderRadius.circular(AppDimensions.radiusButton),
        ),
        child: Column(
          children: [
            Text(value, style: AppTextStyles.numSmall),
            const SizedBox(height: 2),
            Text(label, style: AppTextStyles.muted),
          ],
        ),
      ),
    );
  }
}

class _ContinueLearningCard extends StatelessWidget {
  const _ContinueLearningCard({required this.course, required this.ringAnimation});
  final Course course;
  final Animation<double> ringAnimation;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.primaryDark, AppColors.primaryDeep],
        ),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        children: [
          Text(
            'CONTINUE LEARNING',
            style: AppTextStyles.overline.copyWith(color: AppColors.primaryLight),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              AnimatedBuilder(
                animation: ringAnimation,
                builder: (_, __) => _ProgressRing(progress: ringAnimation.value, size: 84),
              ),
              const SizedBox(width: 18),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(course.title, style: AppTextStyles.titleMedium, maxLines: 2, overflow: TextOverflow.ellipsis),
                    const SizedBox(height: 9),
                    Text('Chapter ${course.currentChapter} of ${course.totalChapters}',
                        style: AppTextStyles.muted),
                    const SizedBox(height: 4),
                    Text('~2h 30m left', style: AppTextStyles.muted),
                    const SizedBox(height: 12),
                    GestureDetector(
                      onTap: () => context.push('/course/${course.id}/player'),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                        decoration: BoxDecoration(
                          color: AppColors.accent,
                          borderRadius: BorderRadius.circular(9),
                        ),
                        child: Text('Resume →',
                            style: AppTextStyles.sora(12, FontWeight.w700, color: AppColors.canvas)),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ProgressRing extends StatelessWidget {
  const _ProgressRing({required this.progress, required this.size});
  final double progress;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _RingPainter(progress: progress),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('${(progress * 100).round()}%', style: AppTextStyles.ringPercent),
              Text('complete', style: AppTextStyles.inter(8, FontWeight.w400, color: AppColors.overlay15.withAlpha(90))),
            ],
          ),
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  const _RingPainter({required this.progress});
  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    const strokeWidth = 7.0;
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;

    // Track
    final trackPaint = Paint()
      ..color = AppColors.ringBg
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawCircle(center, radius, trackPaint);

    // Fill
    if (progress > 0) {
      final rect = Rect.fromCircle(center: center, radius: radius);
      final fillPaint = Paint()
        ..shader = const LinearGradient(colors: [AppColors.primary, AppColors.accent])
            .createShader(rect)
        ..strokeWidth = strokeWidth
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round;
      canvas.drawArc(
        rect,
        -math.pi / 2,
        2 * math.pi * progress,
        false,
        fillPaint,
      );
    }
  }

  @override
  bool shouldRepaint(_RingPainter old) => old.progress != progress;
}

class _HomeSkeletonView extends StatelessWidget {
  const _HomeSkeletonView();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppDimensions.screen),
      child: Column(
        children: [
          Row(
            children: [
              const Expanded(child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  LOShimmerBox(width: 80, height: 11),
                  SizedBox(height: 8),
                  LOShimmerBox(width: 120, height: 20),
                ],
              )),
              const LOShimmerBox(width: 36, height: 36, radius: 18),
              const SizedBox(width: 10),
              const LOShimmerBox(width: 36, height: 36, radius: 18),
            ],
          ),
          const SizedBox(height: AppDimensions.section),
          const Row(
            children: [
              Expanded(child: LOShimmerBox(width: double.infinity, height: 60)),
              SizedBox(width: 8),
              Expanded(child: LOShimmerBox(width: double.infinity, height: 60)),
              SizedBox(width: 8),
              Expanded(child: LOShimmerBox(width: double.infinity, height: 60)),
            ],
          ),
          const SizedBox(height: AppDimensions.section),
          const LOShimmerBox(width: double.infinity, height: 140),
          const SizedBox(height: AppDimensions.section),
          const LOCourseListSkeleton(),
        ],
      ),
    );
  }
}
