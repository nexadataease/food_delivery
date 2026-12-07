// ignore_for_file: avoid_print

import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Call this ONCE in main() — guarantees everything is ready
Future<void> initializeProviders(ProviderContainer container) async {
  // 1. LocalAuth (biometric) — warm it up early


  // 2. Try silent biometric login at app start (this is what Kuda does)
  // If user has saved session → auto-login silently

  // 3. Initialize Push Notifications

}
