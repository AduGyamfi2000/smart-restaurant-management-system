import '../entities/order.dart';

/// Abstraction over order storage and retrieval.
abstract class OrderRepository {
  /// All orders, newest first. Used by kitchen and waiter dashboards.
  Stream<List<RestaurantOrder>> watchOrders();

  /// Orders belonging to a single customer.
  Stream<List<RestaurantOrder>> watchCustomerOrders(String customerId);

  /// A single order, for live status tracking.
  Stream<RestaurantOrder?> watchOrder(String id);

  Future<RestaurantOrder> placeOrder(RestaurantOrder order);

  Future<void> updateStatus(String id, OrderStatus status);
}
