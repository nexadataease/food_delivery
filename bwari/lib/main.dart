import 'package:bwari/core/di/initialize_providers.dart';
import 'package:bwari/core/routes/app_router.dart';
import 'package:bwari/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final container = ProviderContainer();
  await initializeProviders(container);
  runApp(ProviderScope(child: const BwariApp()));
}

class BwariApp extends ConsumerWidget {
  const BwariApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ResponsiveApp(
      builder: (context) {
        return ScreenUtilInit(
          designSize: const Size(390, 852),
          minTextAdapt: true,
          splitScreenMode: true,
          useInheritedMediaQuery: true,
          child: MaterialApp.router(
            routerConfig: ref.watch(routerProvider),
            debugShowCheckedModeBanner: false,
            locale: const Locale('en'),
            theme: AppTheme.light,
          ),
        );
      },
    );
  }
}
