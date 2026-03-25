import 'package:flutter/material.dart';

abstract final class AppColors {
  // Core surfaces
  static const canvas = Color(0xFF06030F);
  static const surface = Color(0xFF0D0A1A);
  static const surfaceAlt = Color(0xFF0A0A14);

  // Brand
  static const primary = Color(0xFF7C3AED);
  static const accent = Color(0xFFA3E635);
  static const primaryLight = Color(0xFFA78BFA);
  static const primaryDeep = Color(0xFF4C1D95);
  static const primaryDark = Color(0xFF2D1B69);
  static const indigo = Color(0xFF4F46E5);
  static const deepPurpleStart = Color(0xFF1E0A40);

  // Text
  static const textPrimary = Color(0xFFE2E8F0);
  static const textSecondary = Color(0xFF94A3B8);
  static const textMuted = Color(0xFF64748B);
  static const textDim = Color(0xFF475569);
  static const textInactive = Color(0xFF3D3560);

  // Semantic
  static const amber = Color(0xFFF59E0B);
  static const green = Color(0xFF10B981);
  static const red = Color(0xFFEF4444);
  static const orange = Color(0xFFF97316);

  // Surface overlays (white alpha)
  static const cardBg = Color(0x0AFFFFFF);        // .04
  static const fieldBg = Color(0x0DFFFFFF);       // .05
  static const iconBg = Color(0x0FFFFFFF);        // .06
  static const border = Color(0x12FFFFFF);        // .07
  static const trackBg = Color(0x14FFFFFF);       // .08
  static const fieldBorder = Color(0x17FFFFFF);   // .09
  static const ringBg = Color(0x1AFFFFFF);        // .10
  static const overlay12 = Color(0x1FFFFFFF);     // .12
  static const ghostBorder = Color(0x21FFFFFF);   // .13
  static const overlay15 = Color(0x26FFFFFF);     // .15

  // Brand overlays (primary/accent alpha)
  static const primaryTint8 = Color(0x147C3AED);
  static const primaryTint10 = Color(0x197C3AED);
  static const primaryTint12 = Color(0x1F7C3AED);
  static const primaryTint20 = Color(0x337C3AED);
  static const primaryTint25 = Color(0x407C3AED);
  static const primaryTint30 = Color(0x4D7C3AED);
  static const accentTint7 = Color(0x12A3E635);
  static const accentTint10 = Color(0x1AA3E635);
  static const accentTint12 = Color(0x1FA3E635);
  static const accentTint15 = Color(0x26A3E635);
  static const accentTint20 = Color(0x33A3E635);
  static const accentTint30 = Color(0x4DA3E635);
  static const greenTint12 = Color(0x1F10B981);
  static const greenTint15 = Color(0x2610B981);
  static const redTint12 = Color(0x1FEF4444);
  static const amberTint12 = Color(0x1FF59E0B);
  static const navBg = Color(0xF70A071A);

  // Gradients
  static const logoGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, accent],
  );

  static const heroGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    transform: GradientRotation(130 * 3.14159 / 180),
    colors: [primaryDark, primaryDeep],
  );

  static const onboardingBg = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    stops: [0.0, 0.55, 1.0],
    colors: [surface, deepPurpleStart, surface],
  );

  static const onboardingCircle = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primaryDeep, primary, accent],
  );

  static const progressFill = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [primary, accent],
  );

  static const courseDetailHero = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [deepPurpleStart, primaryDeep],
  );

  static const certCard = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF1A1035), primaryDark],
  );

  static final profileHeader = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    transform: const GradientRotation(160 * 3.14159 / 180),
    colors: const [deepPurpleStart, primaryDark],
  );

  static const avatarGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, indigo],
  );

  static const videoControlsFade = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Colors.transparent, Color(0xD9000000)],
  );

  static const certFlutterGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF1A1035), primaryDark],
  );

  static const certReactGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF0A2010), Color(0xFF10B981)],
  );

  static const certUxGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF1A0A0A), Color(0xFF4C1D1D)],
  );
}
