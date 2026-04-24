import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

class LOAvatar extends StatelessWidget {
  const LOAvatar({super.key, required this.initials, required this.size, this.borderWidth = 0, this.borderColor});

  final String initials;
  final double size;
  final double borderWidth;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: AppColors.avatarGradient,
        border: borderWidth > 0 ? Border.all(color: borderColor ?? AppColors.surface, width: borderWidth) : null,
      ),
      child: Center(
        child: Text(
          initials,
          style: AppTextStyles.sora(size * 0.35, FontWeight.w700, color: Colors.white),
        ),
      ),
    );
  }
}
