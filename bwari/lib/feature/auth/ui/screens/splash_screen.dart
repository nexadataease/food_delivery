
import 'package:bwari/feature/auth/ui/screens/mobile/splash_mobile.dart';
import 'package:bwari/feature/auth/ui/screens/web/splash_web.dart';
import 'package:flutter/material.dart';
import 'package:responsive_builder/responsive_builder.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenTypeLayout.builder(
      mobile: (context) => const SplashMobile(),
      tablet: (context) => const SplashWeb(),
      desktop: (context) => const SplashWeb(),
    );
  }
}
