import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_restaurant/core/constants/app_constants.dart';
import 'package:smart_restaurant/domain/entities/menu_item.dart';
import 'package:smart_restaurant/providers/cart_controller.dart';

const _burger = MenuItem(
  id: 'm1',
  name: 'Burger',
  description: 'Beef burger',
  price: 50,
  category: MenuCategory.lunch,
);

const _juice = MenuItem(
  id: 'm2',
  name: 'Juice',
  description: 'Fresh juice',
  price: 20,
  category: MenuCategory.drinks,
);

void main() {
  late ProviderContainer container;
  CartController controller() =>
      container.read(cartControllerProvider.notifier);
  CartState state() => container.read(cartControllerProvider);

  setUp(() => container = ProviderContainer());
  tearDown(() => container.dispose());

  test(
    'adding the same item twice increases its quantity, not the line count',
    () {
      controller().addItem(_burger);
      controller().addItem(_burger);

      expect(state().items.length, 1);
      expect(state().items.first.quantity, 2);
      expect(state().itemCount, 2);
    },
  );

  test('subtotal, tax and total are computed correctly', () {
    controller().addItem(_burger, quantity: 2); // 100
    controller().addItem(_juice); // 20

    final cart = state();
    expect(cart.subtotal, 120);
    expect(cart.tax, closeTo(120 * AppConstants.taxRate, 0.0001));
    expect(cart.total, closeTo(120 + 120 * AppConstants.taxRate, 0.0001));
  });

  test('discount reduces the total and never goes below zero', () {
    controller().addItem(_juice); // subtotal 20
    controller().applyDiscount(1000);
    expect(state().total, 0);
  });

  test('decrement removes a line when quantity reaches zero', () {
    controller().addItem(_juice);
    controller().decrement(_juice.id);
    expect(state().isEmpty, isTrue);
  });

  test('clear empties the cart', () {
    controller().addItem(_burger);
    controller().clear();
    expect(state().isEmpty, isTrue);
  });
}
