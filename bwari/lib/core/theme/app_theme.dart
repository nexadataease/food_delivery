// lib/core/theme/app_theme.dart
import 'package:bwari/core/theme/app_colors.dart';
import 'package:bwari/core/theme/extensions/app_colors_extension.dart';
import 'package:flutter/material.dart';

class AppTheme {
 static const AppColorsExtension _lightColors = AppColorsExtension(
  primary: AppColors.primary,
  primaryDark: AppColors.primaryDark,
  primaryTint: AppColors.primaryTint,
  accent: AppColors.accent,
  ink: AppColors.secondary,
  success: AppColors.success,
  error: AppColors.error600,
  scaffoldBackgroundColor: AppColors.scaffoldBackground,
  grey50: AppColors.primaryTint,
  grey51: AppColors.primaryTint,
  grey200: AppColors.primaryTint,
  grey300: AppColors.primaryTint,
  grey500: AppColors.primaryTint,
  grey600: AppColors.primaryTint,
  grey800: AppColors.primaryTint,
  dashboardPrimary: AppColors.primary,
  avatarGreen: AppColors.primaryTint,
  kycGold: AppColors.accent,
  kycGoldDark: AppColors.accent,
  chartBlue: AppColors.background,
  chartYellow: AppColors.accent,
  chartRed: AppColors.primary,
  filterGreen: AppColors.primaryTint,
  holdingBackground: AppColors.primaryTint,
  neonGreen: AppColors.accent,
  paymentBg: AppColors.primaryTint,
  portfolioBannerBg: AppColors.secondary,
  white: AppColors.scaffoldBackground,
  black: AppColors.secondary,
  transparent: AppColors.textSecondary,
  textMuted: AppColors.textMuted,
  textPrimary: AppColors.textPrimary,
  success50: AppColors.success50,
);

  static ThemeData light = ThemeData(
  useMaterial3: true,
  fontFamily: 'Inter',
  scaffoldBackgroundColor: AppColors.scaffoldBackground,
  colorScheme: ColorScheme.light(
    primary: AppColors.primary,
    onPrimary: AppColors.onPrimary,
    primaryContainer: AppColors.primaryTint,
    onPrimaryContainer: AppColors.primaryDark,
    secondary: AppColors.secondary,
    onSecondary: AppColors.onSecondary,
    tertiary: AppColors.accent,
    surface: AppColors.surface,
    onSurface: AppColors.textPrimary,
    error: AppColors.error,
    onError: Colors.white,
  ),
  extensions: <ThemeExtension<dynamic>>[_lightColors],
  appBarTheme: const AppBarTheme(
    backgroundColor: AppColors.surface,
    foregroundColor: AppColors.textPrimary,
    elevation: 0,
    scrolledUnderElevation: 0,
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
      minimumSize: const Size.fromHeight(52),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
    ),
  ),
  chipTheme: ChipThemeData(
    selectedColor: AppColors.primaryTint,
    labelStyle: const TextStyle(color: AppColors.textPrimary),
    side: BorderSide(color: Colors.grey.shade300),
  ),
  navigationBarTheme: NavigationBarThemeData(
    indicatorColor: AppColors.primaryTint,
    iconTheme: WidgetStateProperty.resolveWith((s) => IconThemeData(
          color: s.contains(WidgetState.selected)
              ? AppColors.primary
              : AppColors.textMuted,
        )),
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: Colors.white,
    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: Colors.grey.shade300),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: Colors.grey.shade300),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: const BorderSide(color: AppColors.primary, width: 2),
    ),
  ),
);
}
