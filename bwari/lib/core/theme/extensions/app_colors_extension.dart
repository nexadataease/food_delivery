import 'package:flutter/material.dart';

class AppColorsExtension extends ThemeExtension<AppColorsExtension> {
  // Brand
  final Color primary;
  final Color primaryDark;
  final Color primaryTint;
  final Color accent;
  final Color ink;

  // Semantic
  final Color success;
  final Color error;

  // Background
  final Color scaffoldBackgroundColor;

  // Greys
  final Color grey50;
  final Color grey51;
  final Color grey200;
  final Color grey300;
  final Color grey500;
  final Color grey600;
  final Color grey800;

  // Legacy (kept so existing screens compile; delete when unused)
  final Color dashboardPrimary;
  final Color avatarGreen;
  final Color kycGold;
  final Color kycGoldDark;
  final Color chartBlue;
  final Color chartYellow;
  final Color chartRed;
  final Color filterGreen;
  final Color holdingBackground;
  final Color neonGreen;
  final Color paymentBg;
  final Color portfolioBannerBg;

  // Base
  final Color white;
  final Color black;
  final Color transparent;
  final Color textMuted;
  final Color textPrimary;
  final Color success50;

  const AppColorsExtension({
    required this.primary,
    required this.primaryDark,
    required this.primaryTint,
    required this.accent,
    required this.ink,
    required this.success,
    required this.error,
    required this.scaffoldBackgroundColor,
    required this.grey50,
    required this.grey51,
    required this.grey200,
    required this.grey300,
    required this.grey500,
    required this.grey600,
    required this.grey800,
    required this.dashboardPrimary,
    required this.avatarGreen,
    required this.kycGold,
    required this.kycGoldDark,
    required this.chartBlue,
    required this.chartYellow,
    required this.chartRed,
    required this.filterGreen,
    required this.holdingBackground,
    required this.neonGreen,
    required this.paymentBg,
    required this.portfolioBannerBg,
    required this.white,
    required this.black,
    required this.transparent,
    required this.textMuted,
    required this.textPrimary,
    required this.success50,
  });

  @override
  AppColorsExtension copyWith({
    Color? primary,
    Color? primaryDark,
    Color? primaryTint,
    Color? accent,
    Color? ink,
    Color? success,
    Color? error,
    Color? scaffoldBackgroundColor,
    Color? grey50,
    Color? grey51,
    Color? grey200,
    Color? grey300,
    Color? grey500,
    Color? grey600,
    Color? grey800,
    Color? dashboardPrimary,
    Color? avatarGreen,
    Color? kycGold,
    Color? kycGoldDark,
    Color? chartBlue,
    Color? chartYellow,
    Color? chartRed,
    Color? filterGreen,
    Color? holdingBackground,
    Color? neonGreen,
    Color? paymentBg,
    Color? portfolioBannerBg,
    Color? white,
    Color? black,
    Color? transparent,
    Color? textMuted,
    Color? textPrimary,
    Color? success50,
  }) {
    return AppColorsExtension(
      primary: primary ?? this.primary,
      primaryDark: primaryDark ?? this.primaryDark,
      primaryTint: primaryTint ?? this.primaryTint,
      accent: accent ?? this.accent,
      ink: ink ?? this.ink,
      success: success ?? this.success,
      error: error ?? this.error,
      scaffoldBackgroundColor:
          scaffoldBackgroundColor ?? this.scaffoldBackgroundColor,
      grey50: grey50 ?? this.grey50,
      grey51: grey51 ?? this.grey51,
      grey200: grey200 ?? this.grey200,
      grey300: grey300 ?? this.grey300,
      grey500: grey500 ?? this.grey500,
      grey600: grey600 ?? this.grey600,
      grey800: grey800 ?? this.grey800,
      dashboardPrimary: dashboardPrimary ?? this.dashboardPrimary,
      avatarGreen: avatarGreen ?? this.avatarGreen,
      kycGold: kycGold ?? this.kycGold,
      kycGoldDark: kycGoldDark ?? this.kycGoldDark,
      chartBlue: chartBlue ?? this.chartBlue,
      chartYellow: chartYellow ?? this.chartYellow,
      chartRed: chartRed ?? this.chartRed,
      filterGreen: filterGreen ?? this.filterGreen,
      holdingBackground: holdingBackground ?? this.holdingBackground,
      neonGreen: neonGreen ?? this.neonGreen,
      paymentBg: paymentBg ?? this.paymentBg,
      portfolioBannerBg: portfolioBannerBg ?? this.portfolioBannerBg,
      white: white ?? this.white,
      black: black ?? this.black,
      transparent: transparent ?? this.transparent,
      textMuted: textMuted ?? this.textMuted,
      textPrimary: textPrimary ?? this.textPrimary,
      success50: success50 ?? this.success50,
    );
  }

  @override
  AppColorsExtension lerp(ThemeExtension<AppColorsExtension>? other, double t) {
    if (other is! AppColorsExtension) return this;
    Color l(Color a, Color b) => Color.lerp(a, b, t)!;

    return AppColorsExtension(
      primary: l(primary, other.primary),
      primaryDark: l(primaryDark, other.primaryDark),
      primaryTint: l(primaryTint, other.primaryTint),
      accent: l(accent, other.accent),
      ink: l(ink, other.ink),
      success: l(success, other.success),
      error: l(error, other.error),
      scaffoldBackgroundColor:
          l(scaffoldBackgroundColor, other.scaffoldBackgroundColor),
      grey50: l(grey50, other.grey50),
      grey51: l(grey51, other.grey51),
      grey200: l(grey200, other.grey200),
      grey300: l(grey300, other.grey300),
      grey500: l(grey500, other.grey500),
      grey600: l(grey600, other.grey600),
      grey800: l(grey800, other.grey800),
      dashboardPrimary: l(dashboardPrimary, other.dashboardPrimary),
      avatarGreen: l(avatarGreen, other.avatarGreen),
      kycGold: l(kycGold, other.kycGold),
      kycGoldDark: l(kycGoldDark, other.kycGoldDark),
      chartBlue: l(chartBlue, other.chartBlue),
      chartYellow: l(chartYellow, other.chartYellow),
      chartRed: l(chartRed, other.chartRed),
      filterGreen: l(filterGreen, other.filterGreen),
      holdingBackground: l(holdingBackground, other.holdingBackground),
      neonGreen: l(neonGreen, other.neonGreen),
      paymentBg: l(paymentBg, other.paymentBg),
      portfolioBannerBg: l(portfolioBannerBg, other.portfolioBannerBg),
      white: l(white, other.white),
      black: l(black, other.black),
      transparent: l(transparent, other.transparent),
      textMuted: l(textMuted, other.textMuted),
      textPrimary: l(textPrimary, other.textPrimary),
      success50: l(success50, other.success50),
    );
  }
}