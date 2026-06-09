import '../entities/restaurant_table.dart';

/// Abstraction over dining-table storage.
abstract class TableRepository {
  Stream<List<RestaurantTable>> watchTables();

  Future<List<RestaurantTable>> fetchTables();

  Future<void> updateStatus(String id, TableStatus status);
}
