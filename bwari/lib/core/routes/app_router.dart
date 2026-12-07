import 'package:bwari/core/routes/app_routes.dart';
import 'package:bwari/core/routes/router_observer.dart';
import 'package:bwari/feature/auth/ui/screens/login_screen.dart';
import 'package:bwari/feature/auth/ui/screens/onboarding_screen.dart';
import 'package:bwari/feature/auth/ui/screens/signup_screen.dart';
import 'package:bwari/feature/auth/ui/screens/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey(
  debugLabel: 'root',
);

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    restorationScopeId: 'router',
    navigatorKey: rootNavigatorKey,
    observers: [AppRouterObserver()],
    initialLocation: AppRoutes.splash,
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        pageBuilder: (context, state) =>
            const NoTransitionPage(child: SplashScreen()),
      ),
      GoRoute(
        path: AppRoutes.onboarding,
        pageBuilder: (context, state) =>
            const NoTransitionPage(child: OnboardingScreen()),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.signup,
        builder: (context, state) => const SignupScreen(),
      ),
      // Placeholder so the auth flow has somewhere to land. Replace later.
      GoRoute(
        path: AppRoutes.dashboard,
        builder: (context, state) => const Scaffold(
          body: Center(child: Text('Dashboard')),
        ),
      ),
    ],
  );
});