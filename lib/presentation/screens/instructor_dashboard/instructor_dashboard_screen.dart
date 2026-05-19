import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_dimensions.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/learnos_colors.dart';
import '../../widgets/lo_avatar.dart';

class InstructorDashboardScreen extends ConsumerStatefulWidget {
  const InstructorDashboardScreen({super.key});

  @override
  ConsumerState<InstructorDashboardScreen> createState() => _InstructorDashboardScreenState();
}

class _InstructorDashboardScreenState extends ConsumerState<InstructorDashboardScreen> {
  bool _isMonthly = true;
  int _navIndex = 0;

  static const _barHeights = [0.40, 0.65, 0.45, 0.80, 0.55, 0.90, 0.75];
  static const _barLabels = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul'];

  static const _courses = [
    {'title': 'Advanced Flutter', 'students': '892', 'rating': '4.9', 'revenue': '\$2.1k', 'idx': 0},
    {'title': 'React Mastery', 'students': '1.2k', 'rating': '4.8', 'revenue': '\$3.8k', 'idx': 1},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.lc.surface,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Good morning,', style: AppTextStyles.inter(11, FontWeight.w400, color: AppColors.textMuted)),
                        Text('John 📊', style: AppTextStyles.headlineMedium),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () => context.go('/profile'),
                    child: const LOAvatar(initials: 'J', size: 36),
                  ),
                ],
              ),
              const SizedBox(height: AppDimensions.section),

              // Stats grid
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 1.5,
                children: [
                  _StatCard(value: '4.2k', label: 'Total Students', trend: '↑ 12% this month', trendPositive: true),
                  _StatCard(value: '\$8.4k', label: 'Revenue', trend: '↑ 8% this month', trendPositive: true),
                  _StatCard(value: '4.8 ⭐', label: 'Avg Rating', trend: '', trendPositive: true),
                  _StatCard(value: '6', label: 'Courses Live', trend: '', trendPositive: true),
                ],
              ),
              const SizedBox(height: AppDimensions.section),

              // Revenue chart
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.cardBg,
                  border: Border.all(color: AppColors.border),
                  borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Revenue', style: AppTextStyles.labelLarge),
                        Container(
                          decoration: BoxDecoration(
                            color: AppColors.fieldBg,
                            borderRadius: BorderRadius.circular(5),
                          ),
                          padding: const EdgeInsets.all(2),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              _PeriodBtn(label: 'Monthly', isActive: _isMonthly, onTap: () => setState(() => _isMonthly = true)),
                              _PeriodBtn(label: 'Weekly', isActive: !_isMonthly, onTap: () => setState(() => _isMonthly = false)),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    SizedBox(
                      height: 80,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: List.generate(7, (i) {
                          final isActive = i == 6;
                          return Expanded(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 3),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  if (isActive)
                                    Text('\$1.4k', style: AppTextStyles.chartTooltip),
                                  const SizedBox(height: 2),
                                  AnimatedContainer(
                                    duration: const Duration(milliseconds: 600),
                                    height: 80 * _barHeights[i],
                                    decoration: BoxDecoration(
                                      color: isActive ? AppColors.primary : AppColors.primaryTint30,
                                      borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: List.generate(7, (i) => Expanded(
                        child: Text(
                          _barLabels[i],
                          textAlign: TextAlign.center,
                          style: AppTextStyles.captionXs.copyWith(color: AppColors.textMuted),
                        ),
                      )),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppDimensions.section),

              // My courses
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('My Courses', style: AppTextStyles.labelLarge),
                  GestureDetector(
                    onTap: () => context.push('/create-course'),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.add_rounded, color: Colors.white, size: 14),
                          const SizedBox(width: 4),
                          Text('New', style: AppTextStyles.inter(11, FontWeight.w600, color: Colors.white)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              ..._courses.map((c) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: _InstructorCourseRow(course: c),
              )),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _InstructorBottomNav(selected: _navIndex, onTap: (i) {
        if (i == 4) context.go('/profile');
        if (i == 2) context.push('/create-course');
        setState(() => _navIndex = i);
      }),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.value, required this.label, required this.trend, required this.trendPositive});
  final String value;
  final String label;
  final String trend;
  final bool trendPositive;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(AppDimensions.radiusButton),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(value, style: AppTextStyles.numMedium),
          Text(label, style: AppTextStyles.muted),
          if (trend.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(trend, style: AppTextStyles.inter(10, FontWeight.w600, color: AppColors.green)),
          ],
        ],
      ),
    );
  }
}

class _PeriodBtn extends StatelessWidget {
  const _PeriodBtn({required this.label, required this.isActive, required this.onTap});
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
        decoration: BoxDecoration(
          color: isActive ? AppColors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(5),
        ),
        child: Text(
          label,
          style: AppTextStyles.inter(10, FontWeight.w600, color: isActive ? Colors.white : AppColors.textDim),
        ),
      ),
    );
  }
}

class _InstructorCourseRow extends StatelessWidget {
  const _InstructorCourseRow({required this.course});
  final Map<String, dynamic> course;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
      ),
      child: Row(
        children: [
          Container(
            width: AppDimensions.thumbnailSm,
            height: AppDimensions.thumbnailSm,
            decoration: BoxDecoration(
              gradient: AppColors.heroGradient,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.code_rounded, color: Colors.white38, size: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(course['title'] as String, style: AppTextStyles.labelSmall),
                const SizedBox(height: 2),
                Row(
                  children: [
                    Text('${course['students']} students', style: AppTextStyles.muted),
                    const SizedBox(width: 6),
                    Icon(Icons.star_rounded, color: AppColors.amber, size: 10),
                    Text(course['rating'] as String, style: AppTextStyles.muted),
                  ],
                ),
              ],
            ),
          ),
          Text(course['revenue'] as String, style: AppTextStyles.numXs.copyWith(color: AppColors.accent)),
        ],
      ),
    );
  }
}

class _InstructorBottomNav extends StatelessWidget {
  const _InstructorBottomNav({required this.selected, required this.onTap});
  final int selected;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    const items = [
      (Icons.grid_view_rounded, 'Dashboard'),
      (Icons.book_outlined, 'Courses'),
      (null, ''),
      (Icons.show_chart_rounded, 'Analytics'),
      (Icons.person_outline_rounded, 'Profile'),
    ];

    return Container(
      height: 72,
      decoration: BoxDecoration(
        color: AppColors.navBg,
        border: const Border(top: BorderSide(color: AppColors.border)),
      ),
      child: Row(
        children: List.generate(items.length, (i) {
          if (i == 2) {
            return GestureDetector(
              onTap: () => onTap(i),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  width: 28, height: 28,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.primary, width: 1.5),
                    color: AppColors.primaryTint20,
                  ),
                  child: const Icon(Icons.add_rounded, color: AppColors.primary, size: 16),
                ),
              ),
            );
          }
          final isActive = i == selected;
          return Expanded(
            child: GestureDetector(
              onTap: () => onTap(i),
              behavior: HitTestBehavior.opaque,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(items[i].$1!, color: isActive ? AppColors.accent : AppColors.textInactive, size: 22),
                  const SizedBox(height: 4),
                  Text(items[i].$2, style: AppTextStyles.navLabel.copyWith(
                    color: isActive ? AppColors.accent : AppColors.textInactive,
                  )),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}
