import 'package:flutter/material.dart';
import 'app_colors.dart';

class LearnOSColors extends ThemeExtension<LearnOSColors> {
  const LearnOSColors({
    required this.canvas,
    required this.surface,
    required this.surfaceAlt,
    required this.primary,
    required this.accent,
    required this.primaryLight,
    required this.primaryDeep,
    required this.primaryDark,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.textDim,
    required this.textInactive,
    required this.amber,
    required this.green,
    required this.red,
    required this.orange,
    required this.cardBg,
    required this.fieldBg,
    required this.border,
    required this.trackBg,
    required this.fieldBorder,
    required this.ghostBorder,
    required this.navBg,
    required this.primaryTint8,
    required this.primaryTint10,
    required this.primaryTint20,
    required this.accentTint7,
    required this.accentTint12,
    required this.accentTint15,
    required this.accentTint20,
    required this.greenTint15,
    required this.redTint12,
    required this.amberTint12,
  });

  final Color canvas;
  final Color surface;
  final Color surfaceAlt;
  final Color primary;
  final Color accent;
  final Color primaryLight;
  final Color primaryDeep;
  final Color primaryDark;
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  final Color textDim;
  final Color textInactive;
  final Color amber;
  final Color green;
  final Color red;
  final Color orange;
  final Color cardBg;
  final Color fieldBg;
  final Color border;
  final Color trackBg;
  final Color fieldBorder;
  final Color ghostBorder;
  final Color navBg;
  final Color primaryTint8;
  final Color primaryTint10;
  final Color primaryTint20;
  final Color accentTint7;
  final Color accentTint12;
  final Color accentTint15;
  final Color accentTint20;
  final Color greenTint15;
  final Color redTint12;
  final Color amberTint12;

  static const dark = LearnOSColors(
    canvas: AppColors.canvas,
    surface: AppColors.surface,
    surfaceAlt: AppColors.surfaceAlt,
    primary: AppColors.primary,
    accent: AppColors.accent,
    primaryLight: AppColors.primaryLight,
    primaryDeep: AppColors.primaryDeep,
    primaryDark: AppColors.primaryDark,
    textPrimary: AppColors.textPrimary,
    textSecondary: AppColors.textSecondary,
    textMuted: AppColors.textMuted,
    textDim: AppColors.textDim,
    textInactive: AppColors.textInactive,
    amber: AppColors.amber,
    green: AppColors.green,
    red: AppColors.red,
    orange: AppColors.orange,
    cardBg: AppColors.cardBg,
    fieldBg: AppColors.fieldBg,
    border: AppColors.border,
    trackBg: AppColors.trackBg,
    fieldBorder: AppColors.fieldBorder,
    ghostBorder: AppColors.ghostBorder,
    navBg: AppColors.navBg,
    primaryTint8: AppColors.primaryTint8,
    primaryTint10: AppColors.primaryTint10,
    primaryTint20: AppColors.primaryTint20,
    accentTint7: AppColors.accentTint7,
    accentTint12: AppColors.accentTint12,
    accentTint15: AppColors.accentTint15,
    accentTint20: AppColors.accentTint20,
    greenTint15: AppColors.greenTint15,
    redTint12: AppColors.redTint12,
    amberTint12: AppColors.amberTint12,
  );

  @override
  LearnOSColors copyWith({
    Color? canvas,
    Color? surface,
    Color? surfaceAlt,
    Color? primary,
    Color? accent,
    Color? primaryLight,
    Color? primaryDeep,
    Color? primaryDark,
    Color? textPrimary,
    Color? textSecondary,
    Color? textMuted,
    Color? textDim,
    Color? textInactive,
    Color? amber,
    Color? green,
    Color? red,
    Color? orange,
    Color? cardBg,
    Color? fieldBg,
    Color? border,
    Color? trackBg,
    Color? fieldBorder,
    Color? ghostBorder,
    Color? navBg,
    Color? primaryTint8,
    Color? primaryTint10,
    Color? primaryTint20,
    Color? accentTint7,
    Color? accentTint12,
    Color? accentTint15,
    Color? accentTint20,
    Color? greenTint15,
    Color? redTint12,
    Color? amberTint12,
  }) =>
      LearnOSColors(
        canvas: canvas ?? this.canvas,
        surface: surface ?? this.surface,
        surfaceAlt: surfaceAlt ?? this.surfaceAlt,
        primary: primary ?? this.primary,
        accent: accent ?? this.accent,
        primaryLight: primaryLight ?? this.primaryLight,
        primaryDeep: primaryDeep ?? this.primaryDeep,
        primaryDark: primaryDark ?? this.primaryDark,
        textPrimary: textPrimary ?? this.textPrimary,
        textSecondary: textSecondary ?? this.textSecondary,
        textMuted: textMuted ?? this.textMuted,
        textDim: textDim ?? this.textDim,
        textInactive: textInactive ?? this.textInactive,
        amber: amber ?? this.amber,
        green: green ?? this.green,
        red: red ?? this.red,
        orange: orange ?? this.orange,
        cardBg: cardBg ?? this.cardBg,
        fieldBg: fieldBg ?? this.fieldBg,
        border: border ?? this.border,
        trackBg: trackBg ?? this.trackBg,
        fieldBorder: fieldBorder ?? this.fieldBorder,
        ghostBorder: ghostBorder ?? this.ghostBorder,
        navBg: navBg ?? this.navBg,
        primaryTint8: primaryTint8 ?? this.primaryTint8,
        primaryTint10: primaryTint10 ?? this.primaryTint10,
        primaryTint20: primaryTint20 ?? this.primaryTint20,
        accentTint7: accentTint7 ?? this.accentTint7,
        accentTint12: accentTint12 ?? this.accentTint12,
        accentTint15: accentTint15 ?? this.accentTint15,
        accentTint20: accentTint20 ?? this.accentTint20,
        greenTint15: greenTint15 ?? this.greenTint15,
        redTint12: redTint12 ?? this.redTint12,
        amberTint12: amberTint12 ?? this.amberTint12,
      );

  @override
  LearnOSColors lerp(LearnOSColors? other, double t) {
    if (other is! LearnOSColors) return this;
    return LearnOSColors(
      canvas: Color.lerp(canvas, other.canvas, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceAlt: Color.lerp(surfaceAlt, other.surfaceAlt, t)!,
      primary: Color.lerp(primary, other.primary, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      primaryLight: Color.lerp(primaryLight, other.primaryLight, t)!,
      primaryDeep: Color.lerp(primaryDeep, other.primaryDeep, t)!,
      primaryDark: Color.lerp(primaryDark, other.primaryDark, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      textDim: Color.lerp(textDim, other.textDim, t)!,
      textInactive: Color.lerp(textInactive, other.textInactive, t)!,
      amber: Color.lerp(amber, other.amber, t)!,
      green: Color.lerp(green, other.green, t)!,
      red: Color.lerp(red, other.red, t)!,
      orange: Color.lerp(orange, other.orange, t)!,
      cardBg: Color.lerp(cardBg, other.cardBg, t)!,
      fieldBg: Color.lerp(fieldBg, other.fieldBg, t)!,
      border: Color.lerp(border, other.border, t)!,
      trackBg: Color.lerp(trackBg, other.trackBg, t)!,
      fieldBorder: Color.lerp(fieldBorder, other.fieldBorder, t)!,
      ghostBorder: Color.lerp(ghostBorder, other.ghostBorder, t)!,
      navBg: Color.lerp(navBg, other.navBg, t)!,
      primaryTint8: Color.lerp(primaryTint8, other.primaryTint8, t)!,
      primaryTint10: Color.lerp(primaryTint10, other.primaryTint10, t)!,
      primaryTint20: Color.lerp(primaryTint20, other.primaryTint20, t)!,
      accentTint7: Color.lerp(accentTint7, other.accentTint7, t)!,
      accentTint12: Color.lerp(accentTint12, other.accentTint12, t)!,
      accentTint15: Color.lerp(accentTint15, other.accentTint15, t)!,
      accentTint20: Color.lerp(accentTint20, other.accentTint20, t)!,
      greenTint15: Color.lerp(greenTint15, other.greenTint15, t)!,
      redTint12: Color.lerp(redTint12, other.redTint12, t)!,
      amberTint12: Color.lerp(amberTint12, other.amberTint12, t)!,
    );
  }
}

extension LearnOSColorsX on BuildContext {
  LearnOSColors get lc => Theme.of(this).extension<LearnOSColors>()!;
}
