import 'package:flutter/material.dart';

import '../../../../domain/entities/order.dart';

/// A colored chip representing an [OrderStatus].
class OrderStatusChip extends StatelessWidget {
  const OrderStatusChip({super.key, required this.status});

  final OrderStatus status;

  Color _color() => switch (status) {
    OrderStatus.pending => Colors.orange,
    OrderStatus.confirmed => Colors.blue,
    OrderStatus.preparing => Colors.indigo,
    OrderStatus.ready => Colors.teal,
    OrderStatus.served => Colors.green,
    OrderStatus.delivered => Colors.green,
    OrderStatus.completed => Colors.green.shade800,
    OrderStatus.cancelled => Colors.red,
  };

  @override
  Widget build(BuildContext context) {
    final color = _color();
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.5)),
      ),
      child: Text(
        status.label,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
      ),
    );
  }
}
