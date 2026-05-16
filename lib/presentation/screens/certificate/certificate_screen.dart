import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_dimensions.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/learnos_colors.dart';
import '../../../domain/entities/certificate.dart';
import '../../../core/providers/course_providers.dart';
import '../../../core/utils/result.dart';
import '../../widgets/lo_buttons.dart';
import '../../widgets/lo_shimmer.dart';

class CertificateScreen extends ConsumerWidget {
  const CertificateScreen({super.key, required this.certificateId});
  final String certificateId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final certsAsync = ref.watch(
      FutureProvider((ref) => ref.read(getCertificatesUseCaseProvider)()),
    );

    return certsAsync.when(
      loading: () => const Scaffold(backgroundColor: AppColors.surface, body: Center(child: CircularProgressIndicator(color: AppColors.primary))),
      error: (e, _) => Scaffold(backgroundColor: AppColors.surface, body: LOErrorView(message: e.toString(), onRetry: () {})),
      data: (result) {
        final cert = result.dataOrNull?.firstWhere(
          (c) => c.id == certificateId,
          orElse: () => _placeholder,
        ) ?? _placeholder;
        return _CertView(cert: cert);
      },
    );
  }

  static final _placeholder = Certificate(
    id: 'cert_1',
    courseId: 'course_1',
    courseTitle: 'Advanced Flutter Development',
    instructor: 'John Doe',
    studentName: 'Ayana Johnson',
    completedAt: DateTime(2025, 6, 28),
    durationHours: 24,
    quizScore: 94,
    level: 'Adv',
    gradientIndex: 0,
  );
}

class _CertView extends StatelessWidget {
  const _CertView({required this.cert});
  final Certificate cert;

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
                  GestureDetector(
                    onTap: () => context.pop(),
                    child: const Icon(Icons.arrow_back_rounded, color: AppColors.textPrimary),
                  ),
                  const SizedBox(width: 12),
                  Text('Certificate', style: AppTextStyles.titleLarge),
                ],
              ),
              const SizedBox(height: 18),

              // Certificate card
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: AppColors.certCard,
                  borderRadius: BorderRadius.circular(AppDimensions.radiusCert),
                  border: Border.all(color: AppColors.overlay12),
                ),
                child: Stack(
                  children: [
                    // Decorative circles
                    Positioned(
                      top: -40, right: -40,
                      child: Container(
                        width: 160, height: 160,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: AppColors.ringBg, width: 1),
                        ),
                      ),
                    ),
                    Positioned(
                      top: -20, right: -20,
                      child: Container(
                        width: 100, height: 100,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: AppColors.overlay15, width: 1),
                        ),
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Logo + Verified
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 28, height: 28,
                                  decoration: BoxDecoration(
                                    gradient: AppColors.logoGradient,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: const Icon(Icons.play_arrow_rounded, color: Colors.white, size: 14),
                                ),
                                const SizedBox(width: 8),
                                Text('LearnOS', style: AppTextStyles.labelXs),
                              ],
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: AppColors.accentTint15,
                                border: Border.all(color: AppColors.accentTint20),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(Icons.star_rounded, color: AppColors.accent, size: 10),
                                  const SizedBox(width: 4),
                                  Text('VERIFIED', style: AppTextStyles.badgeXs.copyWith(color: AppColors.accent)),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'CERTIFICATE OF COMPLETION',
                          style: AppTextStyles.overline.copyWith(
                            color: Colors.white.withAlpha(102),
                            letterSpacing: 0.5,
                            fontSize: 10,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(cert.studentName, style: AppTextStyles.headlineLarge),
                        const SizedBox(height: 4),
                        Text(
                          'has successfully completed',
                          style: AppTextStyles.captionLarge.copyWith(color: Colors.white.withAlpha(128)),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          cert.courseTitle,
                          style: AppTextStyles.titleSmall.copyWith(color: AppColors.primaryLight),
                        ),
                        const SizedBox(height: 12),
                        Container(height: 1, color: Colors.white.withAlpha(77)),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(cert.instructor, style: AppTextStyles.labelSmall),
                                Text('Instructor', style: AppTextStyles.captionSmall.copyWith(color: Colors.white.withAlpha(102))),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  '${cert.completedAt.day} ${_monthName(cert.completedAt.month)}, ${cert.completedAt.year}',
                                  style: AppTextStyles.certDate,
                                ),
                                Text('Completed', style: AppTextStyles.captionSmall.copyWith(color: Colors.white.withAlpha(102))),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),

              // Stats row
              Row(
                children: [
                  _CertStat(value: '${cert.durationHours}h', label: 'Duration'),
                  const SizedBox(width: AppDimensions.sm),
                  _CertStat(value: '${cert.quizScore}%', label: 'Quiz Score'),
                  const SizedBox(width: AppDimensions.sm),
                  _CertStat(value: cert.level, label: 'Level'),
                ],
              ),
              const SizedBox(height: 18),

              // Actions
              Row(
                children: [
                  Expanded(
                    child: LOButtonLime(
                      label: '↓ Download PDF',
                      onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Certificate downloaded!'),
                          backgroundColor: AppColors.primary,
                        ),
                      ),
                      pulse: true,
                      icon: Icons.download_rounded,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: LOButtonGhost(
                      label: 'Share',
                      onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Share sheet opened!'),
                          backgroundColor: AppColors.primary,
                        ),
                      ),
                      icon: Icons.share_outlined,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _monthName(int m) => const [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ][m - 1];
}

class _CertStat extends StatelessWidget {
  const _CertStat({required this.value, required this.label});
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.cardBg,
          border: Border.all(color: AppColors.border),
          borderRadius: BorderRadius.circular(AppDimensions.radiusButton),
        ),
        child: Column(
          children: [
            Text(value, style: AppTextStyles.numTiny),
            const SizedBox(height: 2),
            Text(label, style: AppTextStyles.muted),
          ],
        ),
      ),
    );
  }
}
