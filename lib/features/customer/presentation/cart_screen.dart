import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/async_value_view.dart';
import '../../../core/widgets/food_image.dart';
import '../../../domain/entities/order.dart';
import '../../../providers/cart_controller.dart';
import '../../../providers/repository_providers.dart';
import '../../../providers/session_controller.dart';

/// Shopping cart with quantity controls, totals and checkout.
class CartScreen extends ConsumerStatefulWidget {
  const CartScreen({super.key});

  @override
  ConsumerState<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends ConsumerState<CartScreen> {
  static const _uuid = Uuid();
  bool _placing = false;

  Future<void> _placeOrder() async {
    final user = ref.read(currentUserProvider);
    final cart = ref.read(cartControllerProvider);
    if (user == null || cart.isEmpty) return;

    setState(() => _placing = true);
    final now = DateTime.now();
    final order = RestaurantOrder(
      id: 'o-${_uuid.v4()}',
      customerId: user.id,
      customerName: user.name,
      type: OrderType.dineIn,
      status: OrderStatus.pending,
      lines: [
        for (final line in cart.items)
          OrderLine(
            menuItemId: line.item.id,
            name: line.item.name,
            unitPrice: line.item.price,
            quantity: line.quantity,
            notes: line.notes,
          ),
      ],
      subtotal: cart.subtotal,
      tax: cart.tax,
      discount: cart.discount,
      total: cart.total,
      createdAt: now,
      updatedAt: now,
    );

    await ref.read(orderRepositoryProvider).placeOrder(order);
    ref.read(cartControllerProvider.notifier).clear();
    if (!mounted) return;
    setState(() => _placing = false);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(AppLocalizations.of(context).orderPlaced)),
    );
    context.push('/track/${order.id}');
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cart = ref.watch(cartControllerProvider);
    final notifier = ref.read(cartControllerProvider.notifier);

    if (cart.isEmpty) {
      return EmptyView(
        message: l10n.emptyCart,
        icon: Icons.shopping_cart_outlined,
      );
    }

    return Column(
      children: [
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: cart.items.length,
            separatorBuilder: (_, _) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final line = cart.items[index];
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: FoodImage(
                          url: line.item.imageUrls.firstOrNull,
                          width: 64,
                          height: 64,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              line.item.name,
                              style: Theme.of(context).textTheme.titleSmall,
                            ),
                            Text(Formatters.money(line.subtotal)),
                          ],
                        ),
                      ),
                      Row(
                        children: [
                          IconButton(
                            onPressed: () => notifier.decrement(line.item.id),
                            icon: const Icon(Icons.remove_circle_outline),
                          ),
                          Text('${line.quantity}'),
                          IconButton(
                            onPressed: () => notifier.increment(line.item.id),
                            icon: const Icon(Icons.add_circle_outline),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        _Summary(
          subtotal: cart.subtotal,
          tax: cart.tax,
          discount: cart.discount,
          total: cart.total,
          placing: _placing,
          onCheckout: _placeOrder,
        ),
      ],
    );
  }
}

class _Summary extends StatelessWidget {
  const _Summary({
    required this.subtotal,
    required this.tax,
    required this.discount,
    required this.total,
    required this.placing,
    required this.onCheckout,
  });

  final double subtotal;
  final double tax;
  final double discount;
  final double total;
  final bool placing;
  final VoidCallback onCheckout;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Material(
      elevation: 8,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _row(context, l10n.subtotal, subtotal),
              _row(context, l10n.tax, tax),
              if (discount > 0) _row(context, l10n.discount, -discount),
              const Divider(),
              _row(context, l10n.total, total, bold: true),
              const SizedBox(height: 12),
              FilledButton.icon(
                onPressed: placing ? null : onCheckout,
                icon: placing
                    ? const SizedBox(
                        height: 18,
                        width: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.check_circle_outline),
                label: Text(l10n.placeOrder),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _row(
    BuildContext context,
    String label,
    double value, {
    bool bold = false,
  }) {
    final style = bold
        ? Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)
        : Theme.of(context).textTheme.bodyMedium;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: style),
          Text(Formatters.money(value), style: style),
        ],
      ),
    );
  }
}
