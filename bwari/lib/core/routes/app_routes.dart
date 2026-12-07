class AppRoutes {
  static const String splash = '/splash';
  static const String onboarding = '/onboarding';
  static const String welcome = '/welcome';
  static const String login = '/login';
  static const String signup = '/signup';

  // Main app (bottom-nav tabs)
  static const String home = '/home';
  static const String dashboard = home; // auth screens already navigate here
  static const String cart = '/cart';
  static const String orders = '/orders';
  static const String profile = '/profile';

  // Full-screen routes
  static const String restaurant = '/restaurant/:id';
  static const String checkout = '/checkout';
  static const String tracking = '/order/:id';

  static String restaurantPath(String id) => '/restaurant/$id';
  static String trackingPath(String id) => '/order/$id';
}