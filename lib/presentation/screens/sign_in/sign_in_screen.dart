import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_dimensions.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/providers/theme_provider.dart';
import '../../widgets/lo_buttons.dart';

class SignInScreen extends ConsumerStatefulWidget {
  const SignInScreen({super.key});

  @override
  ConsumerState<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends ConsumerState<SignInScreen> {
  bool _isInstructor = false;
  bool _obscurePassword = true;
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _signIn() {
    if (_isInstructor) {
      ref.read(instructorModeProvider.notifier).state = true;
      context.go('/instructor');
    } else {
      ref.read(instructorModeProvider.notifier).state = false;
      context.go('/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(28, 52, 28, 36),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Logo
              Row(
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      gradient: AppColors.logoGradient,
                      borderRadius: BorderRadius.circular(11),
                    ),
                    child: const Icon(Icons.play_arrow_rounded, color: Colors.white, size: 20),
                  ),
                  const SizedBox(width: 10),
                  Text('LearnOS', style: AppTextStyles.headlineSmall),
                ],
              ).animate().fadeIn(duration: 500.ms).slideY(begin: 0.12, end: 0),
              const SizedBox(height: 28),
              Text('Welcome back 👋', style: AppTextStyles.displayMedium)
                  .animate(delay: 100.ms).fadeIn(duration: 500.ms).slideY(begin: 0.12, end: 0),
              const SizedBox(height: 6),
              Text('Sign in to continue learning', style: AppTextStyles.muted)
                  .animate(delay: 150.ms).fadeIn(duration: 500.ms),
              const SizedBox(height: 22),

              // Role toggle
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: AppColors.fieldBg,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    _RoleToggleItem(label: 'Student', isActive: !_isInstructor, onTap: () => setState(() => _isInstructor = false)),
                    _RoleToggleItem(label: 'Instructor', isActive: _isInstructor, onTap: () => setState(() => _isInstructor = true)),
                  ],
                ),
              ).animate(delay: 200.ms).fadeIn(duration: 500.ms),
              const SizedBox(height: 22),

              // Fields
              _buildField(controller: _emailController, hint: 'Email address', icon: Icons.email_outlined)
                  .animate(delay: 250.ms).fadeIn(duration: 500.ms),
              const SizedBox(height: AppDimensions.md),
              _buildField(
                controller: _passwordController,
                hint: 'Password',
                icon: Icons.lock_outline_rounded,
                obscure: _obscurePassword,
                suffix: GestureDetector(
                  onTap: () => setState(() => _obscurePassword = !_obscurePassword),
                  child: Icon(
                    _obscurePassword ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                    color: AppColors.textMuted,
                    size: 18,
                  ),
                ),
              ).animate(delay: 280.ms).fadeIn(duration: 500.ms),
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.centerRight,
                child: Text('Forgot password?', style: AppTextStyles.link),
              ),
              const SizedBox(height: 22),

              // CTA
              LOButtonLime(label: 'Sign In', onTap: _signIn, pulse: true)
                  .animate(delay: 300.ms).fadeIn(duration: 500.ms),
              const SizedBox(height: 22),

              // Divider
              Row(
                children: [
                  Expanded(child: Container(height: 1, color: AppColors.border)),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Text('or', style: AppTextStyles.muted),
                  ),
                  Expanded(child: Container(height: 1, color: AppColors.border)),
                ],
              ),
              const SizedBox(height: 22),

              // Social buttons
              Row(
                children: [
                  Expanded(
                    child: _SocialButton(
                      label: 'Google',
                      icon: Icons.g_mobiledata_rounded,
                      onTap: _signIn,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _SocialButton(
                      label: 'Apple',
                      icon: Icons.apple_rounded,
                      onTap: _signIn,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Footer
              Center(
                child: GestureDetector(
                  onTap: () {},
                  child: RichText(
                    text: TextSpan(
                      text: 'No account? ',
                      style: AppTextStyles.inter(12, FontWeight.w400, color: AppColors.textMuted),
                      children: [
                        TextSpan(
                          text: 'Sign Up',
                          style: AppTextStyles.link.copyWith(fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    bool obscure = false,
    Widget? suffix,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.fieldBg,
        borderRadius: BorderRadius.circular(AppDimensions.radiusField),
        border: Border.all(color: AppColors.fieldBorder),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Icon(icon, color: AppColors.textMuted, size: 18),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: controller,
              obscureText: obscure,
              style: AppTextStyles.bodyMedium,
              decoration: InputDecoration(
                hintText: hint,
                hintStyle: AppTextStyles.bodyMedium.copyWith(color: AppColors.textMuted),
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
          if (suffix != null) suffix,
        ],
      ),
    );
  }
}

class _RoleToggleItem extends StatelessWidget {
  const _RoleToggleItem({required this.label, required this.isActive, required this.onTap});
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 11),
          decoration: BoxDecoration(
            color: isActive ? AppColors.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(11),
          ),
          child: Center(
            child: Text(
              label,
              style: AppTextStyles.inter(13, FontWeight.w600,
                  color: isActive ? Colors.white : AppColors.textInactive),
            ),
          ),
        ),
      ),
    );
  }
}

class _SocialButton extends StatelessWidget {
  const _SocialButton({required this.label, required this.icon, required this.onTap});
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.ghostBorder),
          borderRadius: BorderRadius.circular(AppDimensions.radiusButton),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: AppColors.textPrimary, size: 20),
            const SizedBox(width: 7),
            Text(label, style: AppTextStyles.inter(13, FontWeight.w500)),
          ],
        ),
      ),
    );
  }
}
