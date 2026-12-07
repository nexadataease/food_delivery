import 'package:bwari/core/routes/app_routes.dart';
import 'package:bwari/core/routes/router_observer.dart';
import 'package:bwari/feature/auth/ui/screens/login_screen.dart';
import 'package:bwari/feature/auth/ui/screens/onboarding_screen.dart';
import 'package:bwari/feature/auth/ui/screens/signup_screen.dart';
import 'package:bwari/feature/auth/ui/screens/splash_screen.dart';
import 'package:bwari/feature/cart/ui/screens/cart_screen.dart';
import 'package:bwari/feature/cart/ui/screens/checkout_screen.dart';
import 'package:bwari/feature/food/ui/screens/home_screen.dart';
import 'package:bwari/feature/food/ui/screens/restaurant_screen.dart';
import 'package:bwari/feature/main/ui/main_shell.dart';
import 'package:bwari/feature/orders/ui/screens/order_tracking_screen.dart';
import 'package:bwari/feature/orders/ui/screens/orders_screen.dart';
import 'package:bwari/feature/profile/ui/screens/profile_screen.dart';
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

      // Bottom-nav tabs
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => MainShell(navigationShell: shell),
        branches: [
          StatefulShellBranch(routes: [
            GoRoute(
              path: AppRoutes.home,
              builder: (context, state) => const HomeScreen(),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: AppRoutes.cart,
              builder: (context, state) => const CartScreen(),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: AppRoutes.orders,
              builder: (context, state) => const OrdersScreen(),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: AppRoutes.profile,
              builder: (context, state) => const ProfileScreen(),
            ),
          ]),
        ],
      ),

      // Full-screen routes (open above the bottom nav)
      GoRoute(
        path: AppRoutes.restaurant,
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) =>
            RestaurantScreen(restaurantId: state.pathParameters['id']!),
      ),
      GoRoute(
        path: AppRoutes.checkout,
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) => const CheckoutScreen(),
      ),
      GoRoute(
        path: AppRoutes.tracking,
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) =>
            OrderTrackingScreen(orderId: state.pathParameters['id']!),
      ),
    ],
  );
});