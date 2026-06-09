import '../../domain/entities/user_role.dart';

/// Route path constants and role-to-home mapping.
class AppRoutes {
  const AppRoutes._();

  static const String login = '/login';
  static const String signup = '/signup';
  static const String customer = '/customer';
  static const String kitchen = '/kitchen';
  static const String waiter = '/waiter';
  static const String dashboard = '/dashboard';

  /// The landing route for a given role after authentication.
  static String homeForRole(UserRole role) => switch (role) {
    UserRole.customer => customer,
    UserRole.kitchen => kitchen,
    UserRole.waiter => waiter,
    UserRole.cashier ||
    UserRole.delivery ||
    UserRole.manager ||
    UserRole.owner ||
    UserRole.admin => dashboard,
  };
}
