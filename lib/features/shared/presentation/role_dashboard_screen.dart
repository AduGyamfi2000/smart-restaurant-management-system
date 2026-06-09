import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/user_menu.dart';
import '../../../domain/entities/order.dart';
import '../../../domain/entities/user_role.dart';
import '../../../providers/data_providers.dart';
import '../../../providers/session_controller.dart';

/// A role-aware dashboard used for roles whose full feature set is on the
/// roadmap (cashier, delivery, manager, owner, admin).
///
/// Manager and owner additionally see live revenue metrics computed from the
/// order stream, so the screen is functional rather than a blank placeholder.
class RoleDashboardScreen extends ConsumerWidget {
  const RoleDashboardScreen({super.key});

  static const Map<UserRole, List<String>> _plannedFeatures = {
    UserRole.cashier: [
      'Process cash, Mobile Money and card payments',
      'Generate receipts and payment history',
      'Open/close till and shift reconciliation',
    ],
    UserRole.delivery: [
      'Accept delivery jobs',
      'Turn-by-turn navigation (Google Maps)',
      'Mark picked up / en route / delivered',
    ],
    UserRole.manager: [
      'Approve and reschedule reservations',
      'Inventory and supplier management',
      'Staff scheduling and performance',
    ],
    UserRole.owner: [
      'Multi-branch revenue analytics',
      'Best/worst selling items',
      'AI sales forecasting & demand prediction',
    ],
    UserRole.admin: [
      'Restaurant & subscription management',
      'User management and roles',
      'Audit logs and platform reports',
    ],
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final role = ref.watch(currentUserProvider)?.role ?? UserRole.manager;
    final showMetrics = role == UserRole.manager || role == UserRole.owner;
    final features = _plannedFeatures[role] ?? const [];

    return Scaffold(
      appBar: AppBar(
        title: Text(role.label),
        actions: const [UserMenuActions()],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (showMetrics) const _RevenueMetrics(),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.dashboard_customize_outlined,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          '${role.label} workspace',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                      ),
                      Chip(label: Text(l10n.comingSoon)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  for (final feature in features)
                    ListTile(
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.check_circle_outline),
                      title: Text(feature),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RevenueMetrics extends ConsumerWidget {
  const _RevenueMetrics();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final orders = ref.watch(ordersStreamProvider).value ?? const [];
    final today = DateTime.now();
    bool isToday(DateTime d) =>
        d.year == today.year && d.month == today.month && d.day == today.day;

    final paidToday = orders.where(
      (o) => isToday(o.createdAt) && o.status != OrderStatus.cancelled,
    );
    final revenueToday = paidToday.fold<double>(0, (sum, o) => sum + o.total);
    final activeCount = orders
        .where(
          (o) =>
              o.status != OrderStatus.completed &&
              o.status != OrderStatus.cancelled,
        )
        .length;

    final cards = [
      _MetricCard(
        label: "Today's revenue",
        value: Formatters.money(revenueToday),
        icon: Icons.payments_outlined,
      ),
      _MetricCard(
        label: 'Orders today',
        value: '${paidToday.length}',
        icon: Icons.receipt_long_outlined,
      ),
      _MetricCard(
        label: 'Active orders',
        value: '$activeCount',
        icon: Icons.timelapse_outlined,
      ),
    ];

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Wrap(
        spacing: 12,
        runSpacing: 12,
        children: [for (final card in cards) SizedBox(width: 170, child: card)],
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: scheme.primary),
            const SizedBox(height: 12),
            Text(value, style: Theme.of(context).textTheme.headlineSmall),
            Text(label, style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}
