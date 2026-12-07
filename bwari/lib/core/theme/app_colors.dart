// lib/core/theme/app_colors.dart
// ignore_for_file: use_full_hex_values_for_flutter_colors

import 'package:flutter/material.dart';

@immutable
class AppColors {
  const AppColors._();
 // Brand
static const primary = Color(0xFFE41E26);
static const primaryDark = Color(0xFFB3121A);
static const primaryTint = Color(0xFFFFF1F0);
static const onPrimary = Color(0xFFFFFFFF);

static const secondary = Color(0xFF1C1C1E);   // ink
static const onSecondary = Color(0xFFFFFFFF);
static const accent = Color(0xFFFFB400);      // amber

// Backgrounds
static const background = Color(0xFFFAF7F5);
static const scaffoldBackground = Color(0xFFFAF7F5);
static const surface = Color(0xFFFFFFFF);
static const container = Color(0xFFFFF1F0);

// Text
static const textPrimary = Color(0xFF1C1C1E);
static const textSecondary = Color(0xFF4A4A4F);
static const textMuted = Color(0xFF8E8E93);

// Semantic
static const success = Color(0xFF16A34A);
static const success50 = Color(0xFFECFDF3);
static const warning = Color(0xFFFFB400);
static const error = Color(0xFFB42318);
static const error600 = Color(0xFFB42318);

// Splash (red background with white logo, or ink)
static const splashRed = Color(0xFFE41E26);
static const splashInk = Color(0xFF1C1C1E);
}
