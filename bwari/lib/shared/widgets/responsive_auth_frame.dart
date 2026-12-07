import 'package:bwari/core/extensions/responsive_size_extension.dart';
import 'package:bwari/core/theme/extensions/context_theme_extension.dart';
import 'package:flutter/material.dart';
import 'package:responsive_builder/responsive_builder.dart';

class ResponsiveAuthFrame extends StatelessWidget {
  const ResponsiveAuthFrame({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ScreenTypeLayout.builder(
      mobile: (_) => child,
      tablet: (_) => _WebCard(child: child),
      desktop: (_) => _WebCard(child: child),
    );
  }
}

class _WebCard extends StatelessWidget {
  const _WebCard({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.grey200,
      body: Center(
        child: Container(
          width: 450.resW,
          margin: EdgeInsets.symmetric(vertical: 24.resW),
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
          child: child,
        ),
      ),
    );
  }
}