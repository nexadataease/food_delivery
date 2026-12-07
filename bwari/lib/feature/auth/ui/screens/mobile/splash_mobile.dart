import 'package:bwari/core/constant/secure_storage_keys.dart';
import 'package:bwari/core/extensions/responsive_size_extension.dart';
import 'package:bwari/core/routes/app_routes.dart';
import 'package:bwari/core/theme/app_colors.dart';
import 'package:bwari/shared/widgets/app_scaffold.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:go_router/go_router.dart';

class SplashMobile extends ConsumerStatefulWidget {
  const SplashMobile({super.key});

  @override
  ConsumerState<SplashMobile> createState() => _SplashMobileState();
}

class _SplashMobileState extends ConsumerState<SplashMobile> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), _decideNextRoute);
  }

  Future<void> _decideNextRoute() async {
    const storage = FlutterSecureStorage();
    final seen =
        await storage.read(key: SecureStorageKeys.hasSeenOnboarding) == 'true';
    if (!mounted) return;
    // TODO: if an access token exists, go straight to AppRoutes.dashboard.
    context.replace(seen ? AppRoutes.login : AppRoutes.onboarding);
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      body: Container(
        color: AppColors.primaryTint,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Center(
              child: Image.asset(
                'assets/images/logo.png',
                width: 344.resW,
                height: 100.resH,
                fit: BoxFit.contain,
              ),
            ),
          ],
        ),
      ),
    );
  }
}