import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/login_screen.dart';
import '../../features/auth/presentation/signup_screen.dart';
import '../../features/customer/presentation/customer_shell.dart';
import '../../features/customer/presentation/menu_item_detail_screen.dart';
import '../../features/customer/presentation/order_tracking_screen.dart';
import '../../features/kitchen/presentation/kitchen_dashboard_screen.dart';
import '../../features/shared/presentation/role_dashboard_screen.dart';
import '../../features/waiter/presentation/waiter_dashboard_screen.dart';
import '../../providers/session_controller.dart';
import 'routes.dart';

/// Provides the app's [GoRouter], wired to refresh on authentication changes
/// and to redirect users to the correct landing screen for their role.
final routerProvider = Provider<GoRouter>((ref) {
  final refresh = ValueNotifier<int>(0);
  ref.listen(sessionControllerProvider, (_, _) => refresh.value++);
  ref.onDispose(refresh.dispose);

  return GoRouter(
    initialLocation: AppRoutes.login,
    refreshListenable: refresh,
    redirect: (context, state) {
      final session = ref.read(sessionControllerProvider);
      final loggedIn = session.isAuthenticated;
      final location = state.matchedLocation;
      final onAuthRoute =
          location == AppRoutes.login || location == AppRoutes.signup;

      if (!loggedIn) {
        return onAuthRoute ? null : AppRoutes.login;
      }
      if (onAuthRoute) {
        return AppRoutes.homeForRole(session.user!.role);
      }
      return null;
    },
    routes: [
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.signup,
        builder: (context, state) => const SignupScreen(),
      ),
      GoRoute(
        path: AppRoutes.customer,
        builder: (context, state) => const CustomerShell(),
      ),
      GoRoute(
        path: '/item/:id',
        builder: (context, state) =>
            MenuItemDetailScreen(itemId: state.pathParameters['id']!),
      ),
      GoRoute(
        path: '/track/:orderId',
        builder: (context, state) =>
            OrderTrackingScreen(orderId: state.pathParameters['orderId']!),
      ),
      GoRoute(
        path: AppRoutes.kitchen,
        builder: (context, state) => const KitchenDashboardScreen(),
      ),
      GoRoute(
        path: AppRoutes.waiter,
        builder: (context, state) => const WaiterDashboardScreen(),
      ),
      GoRoute(
        path: AppRoutes.dashboard,
        builder: (context, state) => const RoleDashboardScreen(),
      ),
    ],
  );
});
