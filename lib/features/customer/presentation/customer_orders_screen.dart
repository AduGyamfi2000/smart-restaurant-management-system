import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/utils/formatters.dart';
import '../../../core/widgets/async_value_view.dart';
import '../../../domain/entities/order.dart';
import '../../../providers/data_providers.dart';
import '../../../providers/session_controller.dart';
import 'widgets/order_status_chip.dart';

/// List of the current customer's orders.
class CustomerOrdersScreen extends ConsumerWidget {
  const CustomerOrdersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    if (user == null) {
      return const EmptyView(message: 'Please sign in.');
    }
    final orders = ref.watch(customerOrdersStreamProvider(user.id));

    return AsyncValueView<List<RestaurantOrder>>(
      value: orders,
      data: (list) {
        if (list.isEmpty) {
          return const EmptyView(
            message: 'You have no orders yet.',
            icon: Icons.receipt_long_outlined,
          );
        }
        return ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: list.length,
          separatorBuilder: (_, _) => const SizedBox(height: 8),
          itemBuilder: (context, index) {
            final order = list[index];
            return Card(
              child: ListTile(
                title: Text(
                  'Order #${order.id.substring(order.id.length - 5)}',
                ),
                subtitle: Text(
                  '${order.itemCount} items • ${Formatters.dateTime(order.createdAt)}',
                ),
                trailing: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(Formatters.money(order.total)),
                    const SizedBox(height: 4),
                    OrderStatusChip(status: order.status),
                  ],
                ),
                onTap: () => context.push('/track/${order.id}'),
              ),
            );
          },
        );
      },
    );
  }
}
