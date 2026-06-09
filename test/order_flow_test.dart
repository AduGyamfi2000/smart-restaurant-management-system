import 'package:flutter_test/flutter_test.dart';
import 'package:smart_restaurant/data/mock/in_memory_auth_repository.dart';
import 'package:smart_restaurant/data/mock/in_memory_order_repository.dart';
import 'package:smart_restaurant/domain/entities/order.dart';
import 'package:smart_restaurant/domain/entities/user_role.dart';

RestaurantOrder _order(String id) {
  final now = DateTime.now();
  return RestaurantOrder(
    id: id,
    customerId: 'c1',
    customerName: 'Ama',
    lines: const [
      OrderLine(menuItemId: 'm1', name: 'Jollof', unitPrice: 55, quantity: 1),
    ],
    subtotal: 55,
    tax: 8.25,
    discount: 0,
    total: 63.25,
    createdAt: now,
    updatedAt: now,
  );
}

void main() {
  group('InMemoryOrderRepository', () {
    test('placed orders are emitted to watchers, newest first', () async {
      final repo = InMemoryOrderRepository();
      await repo.placeOrder(_order('o1'));
      await repo.placeOrder(_order('o2'));

      final orders = await repo.watchOrders().first;
      expect(orders.map((o) => o.id), ['o2', 'o1']);
    });

    test('updateStatus advances an order', () async {
      final repo = InMemoryOrderRepository();
      await repo.placeOrder(_order('o1'));
      await repo.updateStatus('o1', OrderStatus.preparing);

      final order = await repo.watchOrder('o1').first;
      expect(order?.status, OrderStatus.preparing);
    });

    test('customer orders are filtered by customer id', () async {
      final repo = InMemoryOrderRepository();
      await repo.placeOrder(_order('o1'));

      final mine = await repo.watchCustomerOrders('c1').first;
      final others = await repo.watchCustomerOrders('someone-else').first;
      expect(mine.length, 1);
      expect(others, isEmpty);
    });
  });

  group('OrderStatus.progress', () {
    test('is monotonic across the happy path', () {
      expect(
        OrderStatus.pending.progress,
        lessThan(OrderStatus.preparing.progress),
      );
      expect(
        OrderStatus.preparing.progress,
        lessThan(OrderStatus.completed.progress),
      );
      expect(OrderStatus.completed.progress, 1.0);
    });
  });

  group('InMemoryAuthRepository', () {
    test('seeded demo accounts sign in with their role', () async {
      final repo = InMemoryAuthRepository();
      final user = await repo.signIn(
        email: 'kitchen@demo.com',
        password: 'password',
      );
      expect(user.role, UserRole.kitchen);
      expect(repo.currentUser, isNotNull);
    });

    test('short passwords are rejected', () async {
      final repo = InMemoryAuthRepository();
      expect(
        () => repo.signIn(email: 'a@b.com', password: '123'),
        throwsA(isA<AuthException>()),
      );
    });

    test('sign out clears the current user', () async {
      final repo = InMemoryAuthRepository();
      await repo.signIn(email: 'customer@demo.com', password: 'password');
      await repo.signOut();
      expect(repo.currentUser, isNull);
    });
  });
}
