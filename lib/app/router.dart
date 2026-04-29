import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:store_mobile/core/auth/session_controller.dart';
import 'package:store_mobile/features/account/presentation/account_screen.dart';
import 'package:store_mobile/features/auth/presentation/forgot_password_screen.dart';
import 'package:store_mobile/features/auth/presentation/login_screen.dart';
import 'package:store_mobile/features/auth/presentation/signup_screen.dart';
import 'package:store_mobile/features/auth/presentation/splash_screen.dart';
import 'package:store_mobile/features/cart/presentation/cart_screen.dart';
import 'package:store_mobile/features/catalog/presentation/catalog_screen.dart';
import 'package:store_mobile/features/catalog/presentation/home_shell.dart';
import 'package:store_mobile/features/catalog/presentation/product_detail_screen.dart';
import 'package:store_mobile/features/checkout/presentation/checkout_screen.dart';
import 'package:store_mobile/features/orders/presentation/order_detail_screen.dart';
import 'package:store_mobile/features/orders/presentation/orders_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final navKey = GlobalKey<NavigatorState>();
  return GoRouter(
    navigatorKey: navKey,
    initialLocation: AppRoute.splash,
    refreshListenable: _SessionListenable(ref),
    redirect: (context, state) {
      final session = ref.read(sessionControllerProvider);
      final loc = state.matchedLocation;

      // Splash always shows while session is unknown.
      if (session is SessionUnknown) {
        return loc == AppRoute.splash ? null : AppRoute.splash;
      }

      final onAuthRoute = _authRoutes.contains(loc);
      final onSplash = loc == AppRoute.splash;

      if (session is SessionUnauthenticated) {
        if (onAuthRoute) return null;
        return AppRoute.login;
      }
      if (session is SessionAuthenticated) {
        if (onAuthRoute || onSplash) return AppRoute.home;
        return null;
      }
      return null;
    },
    routes: [
      GoRoute(
        path: AppRoute.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoute.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoute.signup,
        builder: (context, state) => const SignupScreen(),
      ),
      GoRoute(
        path: AppRoute.forgotPassword,
        builder: (context, state) => const ForgotPasswordScreen(),
      ),
      ShellRoute(
        builder: (context, state, child) => HomeShell(child: child),
        routes: [
          GoRoute(
            path: AppRoute.home,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: CatalogScreen(),
            ),
          ),
          GoRoute(
            path: AppRoute.cart,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: CartScreen(),
            ),
          ),
          GoRoute(
            path: AppRoute.orders,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: OrdersScreen(),
            ),
          ),
          GoRoute(
            path: AppRoute.account,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: AccountScreen(),
            ),
          ),
        ],
      ),
      GoRoute(
        path: '${AppRoute.product}/:id',
        builder: (context, state) =>
            ProductDetailScreen(productId: state.pathParameters['id']!),
      ),
      GoRoute(
        path: AppRoute.checkout,
        builder: (context, state) => const CheckoutScreen(),
      ),
      GoRoute(
        path: '${AppRoute.order}/:id',
        builder: (context, state) =>
            OrderDetailScreen(orderId: state.pathParameters['id']!),
      ),
    ],
  );
});

class AppRoute {
  const AppRoute._();
  static const splash = '/';
  static const login = '/login';
  static const signup = '/signup';
  static const forgotPassword = '/forgot-password';
  static const home = '/home';
  static const cart = '/cart';
  static const orders = '/orders';
  static const account = '/account';
  static const product = '/product';
  static const order = '/order';
  static const checkout = '/checkout';
}

const _authRoutes = {
  AppRoute.login,
  AppRoute.signup,
  AppRoute.forgotPassword,
};

class _SessionListenable extends ChangeNotifier {
  _SessionListenable(this._ref) {
    _ref.listen<SessionState>(sessionControllerProvider, (_, __) {
      notifyListeners();
    });
  }
  final Ref _ref;
}
