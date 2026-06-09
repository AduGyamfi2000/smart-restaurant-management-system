import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/entities/inventory_item.dart';
import '../domain/entities/menu_item.dart';
import '../domain/entities/order.dart';
import '../domain/entities/reservation.dart';
import '../domain/entities/restaurant_table.dart';
import 'repository_providers.dart';

/// Live menu stream.
final menuStreamProvider = StreamProvider<List<MenuItem>>(
  (ref) => ref.watch(menuRepositoryProvider).watchMenu(),
);

/// All orders (kitchen / waiter dashboards).
final ordersStreamProvider = StreamProvider<List<RestaurantOrder>>(
  (ref) => ref.watch(orderRepositoryProvider).watchOrders(),
);

/// Orders belonging to a single customer.
final customerOrdersStreamProvider =
    StreamProvider.family<List<RestaurantOrder>, String>(
      (ref, customerId) =>
          ref.watch(orderRepositoryProvider).watchCustomerOrders(customerId),
    );

/// A single order for live tracking.
final orderStreamProvider = StreamProvider.family<RestaurantOrder?, String>(
  (ref, orderId) => ref.watch(orderRepositoryProvider).watchOrder(orderId),
);

/// Live dining tables.
final tablesStreamProvider = StreamProvider<List<RestaurantTable>>(
  (ref) => ref.watch(tableRepositoryProvider).watchTables(),
);

/// Live reservations.
final reservationsStreamProvider = StreamProvider<List<Reservation>>(
  (ref) => ref.watch(reservationRepositoryProvider).watchReservations(),
);

/// Live inventory.
final inventoryStreamProvider = StreamProvider<List<InventoryItem>>(
  (ref) => ref.watch(inventoryRepositoryProvider).watchInventory(),
);
