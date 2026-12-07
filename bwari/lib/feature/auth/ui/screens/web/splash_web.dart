
import 'package:bwari/core/extensions/responsive_size_extension.dart';
import 'package:bwari/core/theme/extensions/context_theme_extension.dart';
import 'package:bwari/feature/auth/ui/screens/mobile/splash_mobile.dart';
import 'package:flutter/material.dart';

class SplashWeb extends StatelessWidget {
  const SplashWeb({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.grey200,
      body: Center(
        child: Container(
          width: 450.resW,
          margin:  EdgeInsets.symmetric(vertical: 24.resW),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          clipBehavior: Clip.antiAlias,
          child: const SplashMobile(),
        ),
      ),
    );
  }
}
