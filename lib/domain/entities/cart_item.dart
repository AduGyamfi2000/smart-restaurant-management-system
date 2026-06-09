import 'menu_item.dart';

/// A line in the shopping cart: a [MenuItem] together with a quantity.
class CartItem {
  const CartItem({required this.item, this.quantity = 1, this.notes});

  final MenuItem item;
  final int quantity;
  final String? notes;

  /// Price for this line (unit price multiplied by quantity).
  double get subtotal => item.price * quantity;

  CartItem copyWith({MenuItem? item, int? quantity, String? notes}) => CartItem(
    item: item ?? this.item,
    quantity: quantity ?? this.quantity,
    notes: notes ?? this.notes,
  );
}
