import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../widgets/lo_buttons.dart';

class _OnboardingPage {
  const _OnboardingPage({required this.icon, required this.title, required this.body});
  final IconData icon;
  final String title;
  final String body;
}

const _pages = [
  _OnboardingPage(
    icon: Icons.track_changes_rounded,
    title: 'Track Your\nProgress',
    body: 'Visual rings, streaks, and milestones keep you moving forward every day.',
  ),
  _OnboardingPage(
    icon: Icons.play_circle_outline_rounded,
    title: 'Learn From\nExperts',
    body: 'High-quality video courses taught by industry professionals worldwide.',
  ),
  _OnboardingPage(
    icon: Icons.workspace_premium_rounded,
    title: 'Earn\nCertificates',
    body: 'Complete courses and share verified certificates with your network.',
  ),
];

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int _page = 0;

  void _next() {
    if (_page < _pages.length - 1) {
      setState(() => _page++);
    } else {
      context.go('/sign-in');
    }
  }

  @override
  Widget build(BuildContext context) {
    final page = _pages[_page];
    return Scaffold(
      backgroundColor: AppColors.canvas,
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.onboardingBg),
        child: Stack(
          children: [
            Positioned(
              top: -60,
              left: 0,
              right: 0,
              child: Container(
                width: 360,
                height: 360,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [AppColors.primaryTint25, Colors.transparent],
                    stops: [0, 0.65],
                  ),
                ),
              ),
            ),
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(32, 24, 32, 44),
                child: Column(
                  children: [
                    Align(
                      alignment: Alignment.centerRight,
                      child: GestureDetector(
                        onTap: () => context.go('/sign-in'),
                        child: Text('Skip', style: AppTextStyles.inter(13, FontWeight.w500, color: AppColors.textDim)),
                      ),
                    ),
                    const Spacer(),
                    Container(
                      width: 160,
                      height: 160,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: AppColors.onboardingCircle,
                        boxShadow: [
                          BoxShadow(color: AppColors.primaryTint25, blurRadius: 60, spreadRadius: 10),
                        ],
                      ),
                      child: Icon(page.icon, color: Colors.white, size: 72),
                    )
                        .animate(key: ValueKey(_page))
                        .fadeIn(duration: 500.ms)
                        .scale(begin: const Offset(0.8, 0.8), duration: 500.ms, curve: Curves.elasticOut),
                    const SizedBox(height: 36),
                    Text(
                      page.title,
                      style: AppTextStyles.displayLarge,
                      textAlign: TextAlign.center,
                    )
                        .animate(key: ValueKey('title$_page'))
                        .fadeIn(duration: 500.ms, delay: 100.ms)
                        .slideY(begin: 0.12, end: 0),
                    const SizedBox(height: 16),
                    Text(
                      page.body,
                      style: AppTextStyles.bodyLarge.copyWith(color: AppColors.textMuted),
                      textAlign: TextAlign.center,
                    )
                        .animate(key: ValueKey('body$_page'))
                        .fadeIn(duration: 500.ms, delay: 150.ms),
                    const Spacer(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(_pages.length, (i) {
                        final isActive = i == _page;
                        return AnimatedContainer(
                          duration: 300.ms,
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          width: isActive ? 28 : 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: isActive ? AppColors.primary : AppColors.overlay15.withAlpha(46),
                            borderRadius: BorderRadius.circular(4),
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: 24),
                    LOButtonLime(
                      label: _page == _pages.length - 1 ? 'Get Started' : 'Next →',
                      onTap: _next,
                      pulse: true,
                    ),
                    const SizedBox(height: 16),
                    GestureDetector(
                      onTap: () => context.go('/sign-in'),
                      child: RichText(
                        text: TextSpan(
                          text: 'Already learning? ',
                          style: AppTextStyles.inter(13, FontWeight.w500, color: AppColors.textMuted),
                          children: [
                            TextSpan(
                              text: 'Sign In',
                              style: AppTextStyles.inter(13, FontWeight.w500, color: AppColors.primaryLight),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
