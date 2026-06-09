import 'dart:async';

import '../../domain/entities/order.dart';
import '../../domain/repositories/order_repository.dart';

/// In-memory [OrderRepository]. Orders live for the lifetime of the app session.
class InMemoryOrderRepository implements OrderRepository {
  final List<RestaurantOrder> _orders = [];
  final StreamController<List<RestaurantOrder>> _controller =
      StreamController<List<RestaurantOrder>>.broadcast();

  List<RestaurantOrder> get _sorted {
    final copy = [..._orders];
    copy.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return List.unmodifiable(copy);
  }

  @override
  Stream<List<RestaurantOrder>> watchOrders() async* {
    yield _sorted;
    yield* _controller.stream;
  }

  @override
  Stream<List<RestaurantOrder>> watchCustomerOrders(String customerId) async* {
    yield* watchOrders().map(
      (orders) =>
          orders.where((order) => order.customerId == customerId).toList(),
    );
  }

  @override
  Stream<RestaurantOrder?> watchOrder(String id) async* {
    yield* watchOrders().map((orders) {
      for (final order in orders) {
        if (order.id == id) return order;
      }
      return null;
    });
  }

  @override
  Future<RestaurantOrder> placeOrder(RestaurantOrder order) async {
    _orders.add(order);
    _emit();
    return order;
  }

  @override
  Future<void> updateStatus(String id, OrderStatus status) async {
    final index = _orders.indexWhere((order) => order.id == id);
    if (index < 0) return;
    _orders[index] = _orders[index].copyWith(
      status: status,
      updatedAt: DateTime.now(),
    );
    _emit();
  }

  void _emit() => _controller.add(_sorted);
}
