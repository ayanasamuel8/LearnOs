import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

abstract final class AppTextStyles {
  // Sora — headings
  static TextStyle sora(double size, FontWeight weight, {Color? color, double? height}) =>
      GoogleFonts.sora(fontSize: size, fontWeight: weight, color: color ?? AppColors.textPrimary, height: height);

  // Inter — body
  static TextStyle inter(double size, FontWeight weight, {Color? color, double? height, double? letterSpacing}) =>
      GoogleFonts.inter(fontSize: size, fontWeight: weight, color: color ?? AppColors.textPrimary, height: height, letterSpacing: letterSpacing);

  // JetBrains Mono — numbers
  static TextStyle mono(double size, FontWeight weight, {Color? color}) =>
      GoogleFonts.jetBrainsMono(fontSize: size, fontWeight: weight, color: color ?? AppColors.textPrimary);

  // --- Sora named styles ---
  static TextStyle get displayLarge => sora(30, FontWeight.w800, height: 1.15);
  static TextStyle get displayMedium => sora(26, FontWeight.w700);
  static TextStyle get headlineLarge => sora(22, FontWeight.w700);
  static TextStyle get headlineMedium => sora(20, FontWeight.w700);
  static TextStyle get headlineSmall => sora(19, FontWeight.w700);
  static TextStyle get titleLarge => sora(18, FontWeight.w700);
  static TextStyle get titleMedium => sora(16, FontWeight.w700);
  static TextStyle get titleSmall => sora(14, FontWeight.w700);
  static TextStyle get labelLarge => sora(14, FontWeight.w600);
  static TextStyle get labelMedium => sora(13, FontWeight.w600);
  static TextStyle get labelSmall => sora(12, FontWeight.w600);
  static TextStyle get labelXs => sora(11, FontWeight.w600);
  static TextStyle get labelXxs => sora(9, FontWeight.w600);

  // --- Inter named styles ---
  static TextStyle get bodyLarge => inter(14, FontWeight.w400, height: 1.65);
  static TextStyle get bodyMedium => inter(13, FontWeight.w400);
  static TextStyle get bodySmall => inter(12, FontWeight.w400);
  static TextStyle get captionLarge => inter(11, FontWeight.w400, height: 1.4);
  static TextStyle get captionSmall => inter(10, FontWeight.w400);
  static TextStyle get captionXs => inter(8, FontWeight.w400);
  static TextStyle get buttonPrimary => inter(14, FontWeight.w700);
  static TextStyle get buttonSecondary => inter(13, FontWeight.w700);
  static TextStyle get buttonGhost => inter(13, FontWeight.w600);
  static TextStyle get chipLabel => inter(12, FontWeight.w500);
  static TextStyle get navLabel => inter(9, FontWeight.w500);
  static TextStyle get tabLabel => inter(11, FontWeight.w500);
  static TextStyle get link => inter(12, FontWeight.w500, color: AppColors.primaryLight);
  static TextStyle get sectionLabel => sora(14, FontWeight.w600);
  static TextStyle get muted => inter(11, FontWeight.w400, color: AppColors.textMuted);
  static TextStyle get badge => inter(10, FontWeight.w600);
  static TextStyle get badgeXs => inter(9, FontWeight.w600);
  static TextStyle get overline => inter(10, FontWeight.w500, letterSpacing: 0.8);
  static TextStyle get notifSection => inter(11, FontWeight.w600, letterSpacing: 0.5);
  static TextStyle get notifTitle => inter(12, FontWeight.w600);
  static TextStyle get notifBody => inter(11, FontWeight.w400, height: 1.4, color: AppColors.textMuted);
  static TextStyle get notifTime => inter(10, FontWeight.w500, color: AppColors.textMuted);
  static TextStyle get notifTimeUnread => inter(10, FontWeight.w500, color: AppColors.primaryLight);
  static TextStyle get settingsRow => inter(12, FontWeight.w500);
  static TextStyle get chatName => inter(10, FontWeight.w600);
  static TextStyle get chatBody => inter(11, FontWeight.w400);
  static TextStyle get controlLabel => inter(9, FontWeight.w500);

  // --- JetBrains Mono named styles ---
  static TextStyle get numLarge => mono(22, FontWeight.w700);
  static TextStyle get numMedium => mono(20, FontWeight.w700);
  static TextStyle get numSmall => mono(17, FontWeight.w700);
  static TextStyle get numTiny => mono(15, FontWeight.w700);
  static TextStyle get numXs => mono(13, FontWeight.w700);
  static TextStyle get numXxs => mono(13, FontWeight.w600);
  static TextStyle get timer => mono(13, FontWeight.w600, color: AppColors.amber);
  static TextStyle get statusBarTime => mono(13, FontWeight.w600);
  static TextStyle get certDate => mono(11, FontWeight.w600);
  static TextStyle get notifBadge => mono(8, FontWeight.w700);
  static TextStyle get chartTooltip => mono(9, FontWeight.w600, color: AppColors.accent);
  static TextStyle get speedLabel => mono(11, FontWeight.w500);
  static TextStyle get ringPercent => mono(15, FontWeight.w700);
}
