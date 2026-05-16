import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_dimensions.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/learnos_colors.dart';
import '../../../core/providers/theme_provider.dart';
import '../../../domain/entities/certificate.dart';
import '../../providers/profile_notifier.dart';
import '../../widgets/lo_avatar.dart';
import '../../widgets/lo_shimmer.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileAsync = ref.watch(profileNotifierProvider);

    return Scaffold(
      backgroundColor: context.lc.surface,
      body: profileAsync.when(
        loading: () => const Center(child: CircularProgressIndicator(color: AppColors.primary)),
        error: (e, _) => LOErrorView(message: e.toString(), onRetry: () => ref.invalidate(profileNotifierProvider)),
        data: (profile) => _ProfileView(profile: profile),
      ),
    );
  }
}

class _ProfileView extends ConsumerWidget {
  const _ProfileView({required this.profile});
  final ProfileState profile;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return CustomScrollView(
      slivers: [
        // Profile header
        SliverToBoxAdapter(
          child: Container(
            height: 160,
            decoration: BoxDecoration(
              gradient: AppColors.profileHeader,
            ),
            child: SafeArea(
              bottom: false,
              child: Stack(
                children: [
                  // Switch to Instructor badge
                  Positioned(
                    top: 12, right: 16,
                    child: GestureDetector(
                      onTap: () {
                        ref.read(instructorModeProvider.notifier).state = true;
                        context.push('/instructor');
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: AppColors.overlay12,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: AppColors.ghostBorder),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.swap_horiz_rounded, color: Colors.white.withAlpha(179), size: 14),
                            const SizedBox(width: 6),
                            Text(
                              'Switch to Instructor',
                              style: AppTextStyles.inter(11, FontWeight.w500, color: Colors.white.withAlpha(179)),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  // Avatar + name
                  Positioned(
                    bottom: 16, left: 20,
                    child: Row(
                      children: [
                        LOAvatar(initials: 'A', size: AppDimensions.avatarLg, borderWidth: 3, borderColor: AppColors.surface),
                        const SizedBox(width: 14),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(profile.name, style: AppTextStyles.titleLarge),
                            Text(profile.bio, style: AppTextStyles.muted),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        // Content
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Stats row
                Row(
                  children: [
                    _ProfileStatCard(value: '${profile.coursesCount}', label: 'Courses'),
                    const SizedBox(width: AppDimensions.sm),
                    _ProfileStatCard(value: '${profile.learnedHours}h', label: 'Learned'),
                    const SizedBox(width: AppDimensions.sm),
                    _ProfileStatCard(value: '🔥 ${profile.dayStreak}', label: 'Day Streak'),
                  ],
                ),
                const SizedBox(height: 20),

                // Certificates
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Certificates (${profile.certificates.length})', style: AppTextStyles.labelLarge),
                    GestureDetector(
                      onTap: () {},
                      child: Text('View all', style: AppTextStyles.link),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: profile.certificates.asMap().entries.map((e) => Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: GestureDetector(
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute(builder: (_) => const _CertPlaceholderScreen()),
                        ),
                        child: _CertMiniCard(cert: e.value),
                      ),
                    )).toList(),
                  ),
                ),
                const SizedBox(height: 20),

                // Settings
                _SettingsRow(
                  icon: Icons.manage_accounts_outlined,
                  label: 'Account Settings',
                  onTap: () {},
                ),
                const SizedBox(height: 2),
                _SettingsRow(
                  icon: Icons.notifications_outlined,
                  label: 'Notifications',
                  onTap: () {},
                ),
                const SizedBox(height: 2),
                _SettingsRow(
                  icon: Icons.logout_rounded,
                  label: 'Sign Out',
                  onTap: () => context.go('/sign-in'),
                  isDestructive: true,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _ProfileStatCard extends StatelessWidget {
  const _ProfileStatCard({required this.value, required this.label});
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
          borderRadius: BorderRadius.circular(14),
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

class _CertMiniCard extends StatelessWidget {
  const _CertMiniCard({required this.cert});
  final Certificate cert;

  static final _gradients = [
    AppColors.certFlutterGradient,
    AppColors.certReactGradient,
    AppColors.certUxGradient,
  ];

  @override
  Widget build(BuildContext context) {
    final gradient = _gradients[cert.gradientIndex % _gradients.length];
    return Container(
      width: AppDimensions.certMiniWidth,
      height: AppDimensions.certMiniHeight,
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.ringBg),
      ),
      padding: const EdgeInsets.fromLTRB(6, 0, 6, 6),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            cert.courseTitle.split(' ').take(2).join(' '),
            style: AppTextStyles.labelXxs.copyWith(color: Colors.white),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class _SettingsRow extends StatelessWidget {
  const _SettingsRow({required this.icon, required this.label, required this.onTap, this.isDestructive = false});
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool isDestructive;

  @override
  Widget build(BuildContext context) {
    final color = isDestructive ? AppColors.red : AppColors.textPrimary;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        decoration: BoxDecoration(
          color: AppColors.cardBg,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(icon, color: isDestructive ? AppColors.red : AppColors.textMuted, size: 20),
            const SizedBox(width: 10),
            Expanded(child: Text(label, style: AppTextStyles.settingsRow.copyWith(color: color))),
            Icon(Icons.chevron_right_rounded, color: isDestructive ? AppColors.red : AppColors.textMuted, size: 18),
          ],
        ),
      ),
    );
  }
}

class _CertPlaceholderScreen extends StatelessWidget {
  const _CertPlaceholderScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(backgroundColor: AppColors.surface, leading: BackButton(color: AppColors.textPrimary)),
      body: const Center(child: Text('Certificate Detail', style: TextStyle(color: AppColors.textPrimary))),
    );
  }
}
