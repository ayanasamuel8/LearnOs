import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_dimensions.dart';

class LOProgressBar extends StatelessWidget {
  const LOProgressBar({super.key, required this.value, this.height = AppDimensions.progressBarHeight});

  final double value;
  final double height;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (_, constraints) => Container(
        height: height,
        decoration: BoxDecoration(
          color: AppColors.trackBg,
          borderRadius: BorderRadius.circular(AppDimensions.radiusXs),
        ),
        child: FractionallySizedBox(
          widthFactor: value.clamp(0.0, 1.0),
          alignment: Alignment.centerLeft,
          child: Container(
            decoration: BoxDecoration(
              gradient: AppColors.progressFill,
              borderRadius: BorderRadius.circular(AppDimensions.radiusXs),
            ),
          ),
        ),
      ),
    );
  }
}
