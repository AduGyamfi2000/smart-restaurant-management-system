import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/constants/app_constants.dart';
import '../domain/entities/cart_item.dart';
import '../domain/entities/menu_item.dart';

/// The shopping cart contents and applied discount.
class CartState {
  const CartState({this.items = const [], this.discount = 0});

  final List<CartItem> items;
  final double discount;

  int get itemCount => items.fold(0, (sum, item) => sum + item.quantity);

  double get subtotal => items.fold(0, (sum, item) => sum + item.subtotal);

  double get tax => subtotal * AppConstants.taxRate;

  double get total {
    final value = subtotal + tax - discount;
    return value < 0 ? 0 : value;
  }

  bool get isEmpty => items.isEmpty;

  CartState copyWith({List<CartItem>? items, double? discount}) => CartState(
    items: items ?? this.items,
    discount: discount ?? this.discount,
  );
}

/// Manages add/remove/quantity operations on the cart.
class CartController extends Notifier<CartState> {
  @override
  CartState build() => const CartState();

  void addItem(MenuItem item, {int quantity = 1}) {
    final items = [...state.items];
    final index = items.indexWhere((line) => line.item.id == item.id);
    if (index >= 0) {
      items[index] = items[index].copyWith(
        quantity: items[index].quantity + quantity,
      );
    } else {
      items.add(CartItem(item: item, quantity: quantity));
    }
    state = state.copyWith(items: items);
  }

  void increment(String itemId) {
    final items = [
      for (final line in state.items)
        if (line.item.id == itemId)
          line.copyWith(quantity: line.quantity + 1)
        else
          line,
    ];
    state = state.copyWith(items: items);
  }

  void decrement(String itemId) {
    final items = <CartItem>[];
    for (final line in state.items) {
      if (line.item.id == itemId) {
        if (line.quantity > 1) {
          items.add(line.copyWith(quantity: line.quantity - 1));
        }
        // Quantity of 1 decremented removes the line.
      } else {
        items.add(line);
      }
    }
    state = state.copyWith(items: items);
  }

  void removeItem(String itemId) {
    state = state.copyWith(
      items: state.items.where((line) => line.item.id != itemId).toList(),
    );
  }

  void applyDiscount(double amount) {
    state = state.copyWith(discount: amount < 0 ? 0 : amount);
  }

  void clear() => state = const CartState();
}

final cartControllerProvider = NotifierProvider<CartController, CartState>(
  CartController.new,
);
