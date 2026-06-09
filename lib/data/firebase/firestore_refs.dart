/// Canonical Firestore collection names.
///
/// Centralising these avoids typos and documents the database layout in one
/// place. See `docs/DATABASE.md` for the full schema and relationships.
class FirestoreCollections {
  const FirestoreCollections._();

  static const String users = 'users';
  static const String menuItems = 'menu_items';
  static const String orders = 'orders';
  static const String tables = 'tables';
  static const String reservations = 'reservations';
  static const String inventory = 'inventory';
  static const String suppliers = 'suppliers';
  static const String payments = 'payments';
  static const String deliveries = 'deliveries';
  static const String loyaltyAccounts = 'loyalty_accounts';
  static const String loyaltyTransactions = 'loyalty_transactions';
  static const String reviews = 'reviews';
}
