import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/widgets/async_value_view.dart';
import '../../../core/widgets/user_menu.dart';
import '../../../domain/entities/order.dart';
import '../../../domain/entities/restaurant_table.dart';
import '../../../providers/data_providers.dart';
import '../../../providers/repository_providers.dart';
import '../../customer/presentation/widgets/order_status_chip.dart';

/// Waiter dashboard: a tabbed view of tables and active orders, with the
/// ability to mark "ready" orders as served.
class WaiterDashboardScreen extends ConsumerWidget {
  const WaiterDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final tables = ref.watch(tablesStreamProvider);
    final orders = ref.watch(ordersStreamProvider);

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.waiterDashboard),
          actions: const [UserMenuActions()],
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Tables', icon: Icon(Icons.table_restaurant)),
              Tab(text: 'Active orders', icon: Icon(Icons.room_service)),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            AsyncValueView<List<RestaurantTable>>(
              value: tables,
              data: (list) => GridView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: list.length,
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 160,
                  childAspectRatio: 1,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemBuilder: (context, index) {
                  final table = list[index];
                  return Card(
                    child: Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.table_bar, size: 32),
                          const SizedBox(height: 8),
                          Text(
                            'Table ${table.number}',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          Text('${table.seats} seats'),
                          const SizedBox(height: 4),
                          Text(table.status.label),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            AsyncValueView<List<RestaurantOrder>>(
              value: orders,
              data: (list) {
                final active = list
                    .where(
                      (order) =>
                          order.status != OrderStatus.completed &&
                          order.status != OrderStatus.cancelled,
                    )
                    .toList();
                if (active.isEmpty) {
                  return const EmptyView(message: 'No active orders.');
                }
                return ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: active.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final order = active[index];
                    return Card(
                      child: ListTile(
                        title: Text(
                          '#${order.id.substring(order.id.length - 5)} • ${order.customerName}',
                        ),
                        subtitle: Text('${order.itemCount} items'),
                        trailing: order.status == OrderStatus.ready
                            ? FilledButton(
                                onPressed: () => ref
                                    .read(orderRepositoryProvider)
                                    .updateStatus(order.id, OrderStatus.served),
                                child: const Text('Serve'),
                              )
                            : OrderStatusChip(status: order.status),
                      ),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
