import '../entities/menu_item.dart';

/// Abstraction over menu storage and retrieval.
abstract class MenuRepository {
  /// Emits the full menu, updating whenever items change.
  Stream<List<MenuItem>> watchMenu();

  Future<List<MenuItem>> fetchMenu();

  Future<MenuItem?> getItem(String id);

  Future<void> upsert(MenuItem item);

  Future<void> delete(String id);
}
