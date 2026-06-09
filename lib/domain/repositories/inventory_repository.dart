import '../entities/inventory_item.dart';

/// Abstraction over inventory storage.
abstract class InventoryRepository {
  Stream<List<InventoryItem>> watchInventory();

  Future<List<InventoryItem>> fetchInventory();

  Future<void> upsert(InventoryItem item);

  /// Adjusts the quantity of an item by [delta] (negative to deduct stock).
  Future<void> adjustQuantity(String id, double delta);
}
