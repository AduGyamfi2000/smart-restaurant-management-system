import 'dart:async';

import '../../domain/entities/menu_item.dart';
import '../../domain/repositories/menu_repository.dart';
import 'seed_data.dart';

/// In-memory [MenuRepository] backed by [SeedData].
class InMemoryMenuRepository implements MenuRepository {
  InMemoryMenuRepository() {
    _items = [...SeedData.menu()];
  }

  late List<MenuItem> _items;
  final StreamController<List<MenuItem>> _controller =
      StreamController<List<MenuItem>>.broadcast();

  @override
  Stream<List<MenuItem>> watchMenu() async* {
    yield List.unmodifiable(_items);
    yield* _controller.stream;
  }

  @override
  Future<List<MenuItem>> fetchMenu() async => List.unmodifiable(_items);

  @override
  Future<MenuItem?> getItem(String id) async {
    for (final item in _items) {
      if (item.id == id) return item;
    }
    return null;
  }

  @override
  Future<void> upsert(MenuItem item) async {
    final index = _items.indexWhere((existing) => existing.id == item.id);
    if (index >= 0) {
      _items[index] = item;
    } else {
      _items.add(item);
    }
    _emit();
  }

  @override
  Future<void> delete(String id) async {
    _items.removeWhere((item) => item.id == id);
    _emit();
  }

  void _emit() => _controller.add(List.unmodifiable(_items));
}
