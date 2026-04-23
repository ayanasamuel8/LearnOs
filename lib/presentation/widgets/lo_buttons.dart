import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_dimensions.dart';
import '../../core/theme/app_text_styles.dart';

class LOButtonLime extends StatelessWidget {
  const LOButtonLime({super.key, required this.label, required this.onTap, this.pulse = false, this.icon});

  final String label;
  final VoidCallback? onTap;
  final bool pulse;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    Widget btn = GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(AppDimensions.xl),
        decoration: BoxDecoration(
          color: AppColors.accent,
          borderRadius: BorderRadius.circular(AppDimensions.radiusButton),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              Icon(icon, color: AppColors.canvas, size: 18),
              const SizedBox(width: 8),
            ],
            Text(label, style: AppTextStyles.buttonPrimary.copyWith(color: AppColors.canvas)),
          ],
        ),
      ),
    );

    if (pulse) {
      btn = btn
          .animate(onPlay: (c) => c.repeat())
          .boxShadow(
            duration: 1000.ms,
            begin: const BoxShadow(color: Color(0x00A3E635), blurRadius: 0, spreadRadius: 0),
            end: const BoxShadow(color: Color(0x4DA3E635), blurRadius: 12, spreadRadius: 2),
            curve: Curves.easeInOut,
          )
          .then()
          .boxShadow(
            duration: 1000.ms,
            end: const BoxShadow(color: Color(0x00A3E635), blurRadius: 0, spreadRadius: 0),
          );
    }

    return btn;
  }
}

class LOButtonViolet extends StatelessWidget {
  const LOButtonViolet({super.key, required this.label, required this.onTap, this.icon});

  final String label;
  final VoidCallback? onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(AppDimensions.lg),
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(AppDimensions.radiusButton),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              Icon(icon, color: Colors.white, size: 18),
              const SizedBox(width: 8),
            ],
            Text(label, style: AppTextStyles.buttonSecondary.copyWith(color: Colors.white)),
          ],
        ),
      ),
    );
  }
}

class LOButtonGhost extends StatelessWidget {
  const LOButtonGhost({super.key, required this.label, required this.onTap, this.icon});

  final String label;
  final VoidCallback? onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(AppDimensions.lg),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.ghostBorder),
          borderRadius: BorderRadius.circular(AppDimensions.radiusButton),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              Icon(icon, color: AppColors.textPrimary, size: 18),
              const SizedBox(width: 8),
            ],
            Text(label, style: AppTextStyles.buttonGhost),
          ],
        ),
      ),
    );
  }
}
