import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/async_value_view.dart';
import '../../../domain/entities/order.dart';
import '../../../providers/data_providers.dart';

/// Live order tracking with a progress bar and status timeline.
class OrderTrackingScreen extends ConsumerWidget {
  const OrderTrackingScreen({super.key, required this.orderId});

  final String orderId;

  static const _timeline = [
    OrderStatus.pending,
    OrderStatus.confirmed,
    OrderStatus.preparing,
    OrderStatus.ready,
    OrderStatus.served,
    OrderStatus.completed,
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final order = ref.watch(orderStreamProvider(orderId));

    return Scaffold(
      appBar: AppBar(title: Text(l10n.trackOrder)),
      body: AsyncValueView<RestaurantOrder?>(
        value: order,
        data: (value) {
          if (value == null) {
            return const EmptyView(message: 'Order not found.');
          }
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                'Order #${value.id.substring(value.id.length - 5)}',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 4),
              Text(Formatters.dateTime(value.createdAt)),
              const SizedBox(height: 16),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: value.status.progress,
                  minHeight: 10,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                value.status.label,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 24),
              ..._timeline.map((step) {
                final reached =
                    step.progress <= value.status.progress &&
                    value.status != OrderStatus.cancelled;
                return ListTile(
                  leading: Icon(
                    reached ? Icons.check_circle : Icons.radio_button_unchecked,
                    color: reached
                        ? Theme.of(context).colorScheme.primary
                        : Theme.of(context).colorScheme.outline,
                  ),
                  title: Text(step.label),
                );
              }),
              const Divider(height: 32),
              ...value.lines.map(
                (line) => ListTile(
                  dense: true,
                  title: Text('${line.quantity}× ${line.name}'),
                  trailing: Text(Formatters.money(line.total)),
                ),
              ),
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  '${l10n.total}: ${Formatters.money(value.total)}',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
