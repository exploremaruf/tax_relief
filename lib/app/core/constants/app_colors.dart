import 'package:material_ui/material_ui.dart';

/// TaxRelief GPT - color palette
/// Values are sampled from the Figma screenshot (User_aPP).
class AppColors {
  AppColors._();

  // ───────── Primary (brand / accent teal-blue) ─────────
  static const Color primary = Color(0xFF168CB2); // active nav, links, labels
  static const Color primaryDark = Color(0xFF084E65); // deep teal
  static const Color primaryDeep = Color(0xFF042029); // trial card background
  static const Color primaryLight = Color(
    0xFF82E0F4,
  ); // sky blue (top of gradient)
  static const Color primarySurface = Color(0xFFE1F6F6); // splash / soft tint
  static const Color primaryContainerBg = Color(0xFFE6F8FC); // container background

  // ───────── Button (dark CTA) ─────────
  static const Color buttonPrimary = Color(0xFF18191E);
  static const Color buttonPrimaryAlt = Color(0xFF1E1F24);
  static const Color buttonText = Color(0xFFFFFFFF);

  // ───────── Text ─────────
  static const Color textPrimary = Color(0xFF18191E);
  static const Color textSecondary = Color(0xFF525252);
  static const Color textHint = Color(0xFF93979F);
  static const Color textDisabled = Color(0xFF8F8F8F);
  static const Color textOnDark = Color(0xFFFFFFFF);
  static const Color textLink = Color(0xFF4255E2);

  // ───────── Background & Surface ─────────
  static const Color background = Color(0xFFFFFFFF);
  static const Color backgroundSoft = Color(0xFFF8FAFC);
  static const Color backgroundMuted = Color(0xFFF1F5F9);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color overlay = Color(0x99000000);

  // ───────── Border / Divider ─────────
  static const Color border = Color(0xFFE2E8F0);
  static const Color divider = Color(0xFFF1F5F9);

  // ───────── Status ─────────
  static const Color errorBackground = Color(0xFFFEF2F2);
  static const Color errorSoft = Color(0xFFFFF7F7);
  static const Color error = Color(0xFFE53935);
  static const Color success = Color(0xFF2E9E6B);
  static const Color successSurface = Color(0xFFE7F7EF);
  static const Color warning = Color(0xFFF5A623);
  static const Color warningSurface = Color(0xFFFEF6E4);
  static const Color purple = Color(0xFF7C3AED);
  static const Color purpleSurface = Color(0xFFF3ECFF);

  // ───────── Accents & Neutrals ─────────
  static const Color transparent = Color(0x00000000);
  static const Color shadow = Color(0x14042029);
  static const Color crownGoldLight = Color(0xFFFFE082);
  static const Color crownGold = Color(0xFFF5B731);
  static const Color crownGoldDark = Color(0xFFC88212);
  static const Color avatarBg = Color(0xFFD6EEF5);
  static const Color thumbnailWarmBg = Color(0xFFF3ECE4);
  static const Color thumbnailWarmAccent = Color(0xFF8C6D4F);
  static const Color thumbnailWarmDeep = Color(0xFF4B382A);

  // ───────── Gradients ─────────
  static const LinearGradient skyGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF82E0F4), Color(0xFFE1F6F6), Color(0xFFFFFFFF)],
  );

  static const LinearGradient premiumCardGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [Color(0xFF042029), Color(0xFF084E65)],
  );
}
