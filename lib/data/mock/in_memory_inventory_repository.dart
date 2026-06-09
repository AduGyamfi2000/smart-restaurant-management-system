import 'dart:async';

import '../../domain/entities/inventory_item.dart';
import '../../domain/repositories/inventory_repository.dart';
import 'seed_data.dart';

/// In-memory [InventoryRepository] backed by [SeedData].
class InMemoryInventoryRepository implements InventoryRepository {
  InMemoryInventoryRepository() {
    _items = [...SeedData.inventory()];
  }

  late List<InventoryItem> _items;
  final StreamController<List<InventoryItem>> _controller =
      StreamController<List<InventoryItem>>.broadcast();

  @override
  Stream<List<InventoryItem>> watchInventory() async* {
    yield List.unmodifiable(_items);
    yield* _controller.stream;
  }

  @override
  Future<List<InventoryItem>> fetchInventory() async =>
      List.unmodifiable(_items);

  @override
  Future<void> upsert(InventoryItem item) async {
    final index = _items.indexWhere((existing) => existing.id == item.id);
    if (index >= 0) {
      _items[index] = item;
    } else {
      _items.add(item);
    }
    _emit();
  }

  @override
  Future<void> adjustQuantity(String id, double delta) async {
    final index = _items.indexWhere((item) => item.id == id);
    if (index < 0) return;
    final updated = _items[index].quantity + delta;
    _items[index] = _items[index].copyWith(quantity: updated < 0 ? 0 : updated);
    _emit();
  }

  void _emit() => _controller.add(List.unmodifiable(_items));
}
