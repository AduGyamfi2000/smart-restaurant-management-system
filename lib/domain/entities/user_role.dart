/// The roles a user can have in the platform.
///
/// Each role maps to a dedicated dashboard and a set of permissions. The
/// [wireName] is the stable identifier persisted in Firestore, while [label]
/// is a human friendly name shown in the UI.
enum UserRole {
  customer,
  waiter,
  kitchen,
  cashier,
  delivery,
  manager,
  owner,
  admin;

  /// Stable identifier persisted to the database.
  String get wireName => name;

  /// Human readable name shown in the UI.
  String get label => switch (this) {
    UserRole.customer => 'Customer',
    UserRole.waiter => 'Waiter',
    UserRole.kitchen => 'Kitchen Staff',
    UserRole.cashier => 'Cashier',
    UserRole.delivery => 'Delivery Driver',
    UserRole.manager => 'Restaurant Manager',
    UserRole.owner => 'Restaurant Owner',
    UserRole.admin => 'System Administrator',
  };

  /// Whether this role is part of the restaurant staff (vs. a customer).
  bool get isStaff => this != UserRole.customer;

  /// Parses a [UserRole] from its [wireName], defaulting to [UserRole.customer].
  static UserRole fromName(String? value) => UserRole.values.firstWhere(
    (role) => role.name == value,
    orElse: () => UserRole.customer,
  );
}
