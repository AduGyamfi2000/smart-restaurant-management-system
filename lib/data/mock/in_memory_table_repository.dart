import 'dart:async';

import '../../domain/entities/restaurant_table.dart';
import '../../domain/repositories/table_repository.dart';
import 'seed_data.dart';

/// In-memory [TableRepository] backed by [SeedData].
class InMemoryTableRepository implements TableRepository {
  InMemoryTableRepository() {
    _tables = [...SeedData.tables()];
  }

  late List<RestaurantTable> _tables;
  final StreamController<List<RestaurantTable>> _controller =
      StreamController<List<RestaurantTable>>.broadcast();

  @override
  Stream<List<RestaurantTable>> watchTables() async* {
    yield List.unmodifiable(_tables);
    yield* _controller.stream;
  }

  @override
  Future<List<RestaurantTable>> fetchTables() async =>
      List.unmodifiable(_tables);

  @override
  Future<void> updateStatus(String id, TableStatus status) async {
    final index = _tables.indexWhere((table) => table.id == id);
    if (index < 0) return;
    _tables[index] = _tables[index].copyWith(status: status);
    _controller.add(List.unmodifiable(_tables));
  }
}
