import 'package:bwari/core/constant/secure_storage_keys.dart';
import 'package:bwari/core/routes/app_routes.dart';
import 'package:bwari/core/theme/app_colors.dart';
import 'package:bwari/core/theme/extensions/context_theme_extension.dart';
import 'package:bwari/shared/widgets/app_button.dart';
import 'package:bwari/shared/widgets/app_scaffold.dart';
import 'package:bwari/shared/widgets/responsive_auth_frame.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:go_router/go_router.dart';

class _OnboardingPage {
  const _OnboardingPage(this.icon, this.title, this.subtitle);
  final IconData icon;
  final String title;
  final String subtitle;
}

const _pages = <_OnboardingPage>[
  _OnboardingPage(
    Icons.restaurant_menu_rounded,
    'Your favourite meals,\none tap away',
    'Browse local restaurants and street-food favourites around Bwari and order in seconds.',
  ),
  _OnboardingPage(
    Icons.delivery_dining_rounded,
    'Fast, tracked delivery',
    'Watch your rider move in real time from the kitchen to your doorstep.',
  ),
  _OnboardingPage(
    Icons.payments_rounded,
    'Pay your way',
    'Pay securely with card or bank transfer. No stress, no stories.',
  ),
];

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _controller = PageController();
  int _index = 0;

  bool get _isLast => _index == _pages.length - 1;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _finish(String route) async {
    await const FlutterSecureStorage()
        .write(key: SecureStorageKeys.hasSeenOnboarding, value: 'true');
    if (!mounted) return;
    context.go(route);
  }

  void _next() => _controller.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );

  @override
  Widget build(BuildContext context) {
    return ResponsiveAuthFrame(
      child: AppScaffold(
        backgroundColor: AppColors.background,
        body: Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: AnimatedOpacity(
                  duration: const Duration(milliseconds: 200),
                  opacity: _isLast ? 0 : 1,
                  child: TextButton(
                    onPressed: _isLast ? null : () => _finish(AppRoutes.login),
                    child: Text(
                      'Skip',
                      style: context.bodyMedium
                          .copyWith(color: AppColors.textSecondary),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: PageView.builder(
                  controller: _controller,
                  itemCount: _pages.length,
                  onPageChanged: (i) => setState(() => _index = i),
                  itemBuilder: (_, i) => _PageContent(page: _pages[i]),
                ),
              ),
              _Dots(count: _pages.length, index: _index),
              const SizedBox(height: 32),
              if (_isLast) ...[
                AppButton(
                  label: 'Create account',
                  onPressed: () => _finish(AppRoutes.signup),
                ),
                const SizedBox(height: 12),
                AppButton(
                  label: 'I already have an account',
                  outlined: true,
                  onPressed: () => _finish(AppRoutes.login),
                ),
              ] else
                AppButton(label: 'Next', onPressed: _next),
            ],
          ),
        ),
      ),
    );
  }
}

class _PageContent extends StatelessWidget {
  const _PageContent({required this.page});
  final _OnboardingPage page;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 200,
          height: 200,
          decoration: const BoxDecoration(
            color: AppColors.primaryTint,
            shape: BoxShape.circle,
          ),
          child: Icon(page.icon, size: 96, color: AppColors.primary),
        ),
        const SizedBox(height: 48),
        Text(page.title, textAlign: TextAlign.center, style: context.h2),
        const SizedBox(height: 12),
        Text(page.subtitle, textAlign: TextAlign.center, style: context.bodySmall),
      ],
    );
  }
}

class _Dots extends StatelessWidget {
  const _Dots({required this.count, required this.index});
  final int count;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(count, (i) {
        final active = i == index;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: active ? 24 : 8,
          height: 8,
          decoration: BoxDecoration(
            color: active ? AppColors.primary : Colors.grey.shade300,
            borderRadius: BorderRadius.circular(4),
          ),
        );
      }),
    );
  }
}