import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/async_value_view.dart';
import '../../../core/widgets/user_menu.dart';
import '../../../domain/entities/order.dart';
import '../../../providers/data_providers.dart';
import '../../../providers/repository_providers.dart';
import '../../customer/presentation/widgets/order_status_chip.dart';

/// Kitchen Display System: shows active orders and lets staff advance them
/// through preparation in real time.
class KitchenDashboardScreen extends ConsumerWidget {
  const KitchenDashboardScreen({super.key});

  static const _active = [
    OrderStatus.pending,
    OrderStatus.confirmed,
    OrderStatus.preparing,
    OrderStatus.ready,
  ];

  (String, OrderStatus)? _nextAction(OrderStatus status) => switch (status) {
    OrderStatus.pending => ('Accept', OrderStatus.confirmed),
    OrderStatus.confirmed => ('Start preparing', OrderStatus.preparing),
    OrderStatus.preparing => ('Mark ready', OrderStatus.ready),
    OrderStatus.ready => ('Mark served', OrderStatus.served),
    _ => null,
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final orders = ref.watch(ordersStreamProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.kitchenDashboard),
        actions: const [UserMenuActions()],
      ),
      body: AsyncValueView<List<RestaurantOrder>>(
        value: orders,
        data: (list) {
          final active = list
              .where((order) => _active.contains(order.status))
              .toList();
          if (active.isEmpty) {
            return const EmptyView(
              message: 'No active orders. Enjoy the calm!',
              icon: Icons.soup_kitchen_outlined,
            );
          }
          return GridView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: active.length,
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 360,
              childAspectRatio: 0.85,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemBuilder: (context, index) {
              final order = active[index];
              final action = _nextAction(order.status);
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '#${order.id.substring(order.id.length - 5)}',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          OrderStatusChip(status: order.status),
                        ],
                      ),
                      Text(
                        '${order.customerName} • ${Formatters.time(order.createdAt)}',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      const Divider(),
                      Expanded(
                        child: ListView(
                          children: [
                            for (final line in order.lines)
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 2,
                                ),
                                child: Text('${line.quantity}× ${line.name}'),
                              ),
                          ],
                        ),
                      ),
                      if (action != null)
                        SizedBox(
                          width: double.infinity,
                          child: FilledButton(
                            onPressed: () => ref
                                .read(orderRepositoryProvider)
                                .updateStatus(order.id, action.$2),
                            child: Text(action.$1),
                          ),
                        ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
