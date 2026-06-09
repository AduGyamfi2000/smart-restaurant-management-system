/// The lifecycle states an order moves through.
enum OrderStatus {
  pending,
  confirmed,
  preparing,
  ready,
  served,
  delivered,
  completed,
  cancelled;

  String get label => switch (this) {
    OrderStatus.pending => 'Pending',
    OrderStatus.confirmed => 'Confirmed',
    OrderStatus.preparing => 'Preparing',
    OrderStatus.ready => 'Ready',
    OrderStatus.served => 'Served',
    OrderStatus.delivered => 'Delivered',
    OrderStatus.completed => 'Completed',
    OrderStatus.cancelled => 'Cancelled',
  };

  /// Progress in the range 0..1, used by the order tracking progress bar.
  double get progress => switch (this) {
    OrderStatus.pending => 0.1,
    OrderStatus.confirmed => 0.25,
    OrderStatus.preparing => 0.5,
    OrderStatus.ready => 0.7,
    OrderStatus.served => 0.85,
    OrderStatus.delivered => 0.95,
    OrderStatus.completed => 1.0,
    OrderStatus.cancelled => 0.0,
  };

  static OrderStatus fromName(String? value) => OrderStatus.values.firstWhere(
    (status) => status.name == value,
    orElse: () => OrderStatus.pending,
  );
}

/// How the customer receives the order.
enum OrderType {
  dineIn,
  takeaway,
  delivery;

  String get label => switch (this) {
    OrderType.dineIn => 'Dine in',
    OrderType.takeaway => 'Takeaway',
    OrderType.delivery => 'Delivery',
  };

  static OrderType fromName(String? value) => OrderType.values.firstWhere(
    (type) => type.name == value,
    orElse: () => OrderType.dineIn,
  );
}

/// A single line within an order.
class OrderLine {
  const OrderLine({
    required this.menuItemId,
    required this.name,
    required this.unitPrice,
    required this.quantity,
    this.notes,
  });

  final String menuItemId;
  final String name;
  final double unitPrice;
  final int quantity;
  final String? notes;

  double get total => unitPrice * quantity;

  Map<String, dynamic> toMap() => {
    'menuItemId': menuItemId,
    'name': name,
    'unitPrice': unitPrice,
    'quantity': quantity,
    'notes': notes,
  };

  factory OrderLine.fromMap(Map<String, dynamic> map) => OrderLine(
    menuItemId: map['menuItemId'] as String? ?? '',
    name: map['name'] as String? ?? '',
    unitPrice: (map['unitPrice'] as num?)?.toDouble() ?? 0,
    quantity: (map['quantity'] as num?)?.toInt() ?? 1,
    notes: map['notes'] as String?,
  );
}

/// A customer order. Named [RestaurantOrder] to avoid confusion with the many
/// `Order` types found in UI libraries.
class RestaurantOrder {
  const RestaurantOrder({
    required this.id,
    required this.customerId,
    required this.customerName,
    required this.lines,
    required this.subtotal,
    required this.tax,
    required this.discount,
    required this.total,
    required this.createdAt,
    required this.updatedAt,
    this.tableId,
    this.type = OrderType.dineIn,
    this.status = OrderStatus.pending,
    this.paymentId,
  });

  final String id;
  final String customerId;
  final String customerName;
  final String? tableId;
  final OrderType type;
  final List<OrderLine> lines;
  final OrderStatus status;
  final double subtotal;
  final double tax;
  final double discount;
  final double total;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String? paymentId;

  int get itemCount => lines.fold(0, (sum, line) => sum + line.quantity);

  RestaurantOrder copyWith({
    String? id,
    String? customerId,
    String? customerName,
    String? tableId,
    OrderType? type,
    List<OrderLine>? lines,
    OrderStatus? status,
    double? subtotal,
    double? tax,
    double? discount,
    double? total,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? paymentId,
  }) {
    return RestaurantOrder(
      id: id ?? this.id,
      customerId: customerId ?? this.customerId,
      customerName: customerName ?? this.customerName,
      tableId: tableId ?? this.tableId,
      type: type ?? this.type,
      lines: lines ?? this.lines,
      status: status ?? this.status,
      subtotal: subtotal ?? this.subtotal,
      tax: tax ?? this.tax,
      discount: discount ?? this.discount,
      total: total ?? this.total,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      paymentId: paymentId ?? this.paymentId,
    );
  }

  Map<String, dynamic> toMap() => {
    'id': id,
    'customerId': customerId,
    'customerName': customerName,
    'tableId': tableId,
    'type': type.name,
    'lines': lines.map((line) => line.toMap()).toList(),
    'status': status.name,
    'subtotal': subtotal,
    'tax': tax,
    'discount': discount,
    'total': total,
    'createdAt': createdAt.toIso8601String(),
    'updatedAt': updatedAt.toIso8601String(),
    'paymentId': paymentId,
  };

  factory RestaurantOrder.fromMap(Map<String, dynamic> map) => RestaurantOrder(
    id: map['id'] as String? ?? '',
    customerId: map['customerId'] as String? ?? '',
    customerName: map['customerName'] as String? ?? '',
    tableId: map['tableId'] as String?,
    type: OrderType.fromName(map['type'] as String?),
    lines:
        (map['lines'] as List?)
            ?.map((e) => OrderLine.fromMap(Map<String, dynamic>.from(e as Map)))
            .toList() ??
        const [],
    status: OrderStatus.fromName(map['status'] as String?),
    subtotal: (map['subtotal'] as num?)?.toDouble() ?? 0,
    tax: (map['tax'] as num?)?.toDouble() ?? 0,
    discount: (map['discount'] as num?)?.toDouble() ?? 0,
    total: (map['total'] as num?)?.toDouble() ?? 0,
    createdAt:
        DateTime.tryParse(map['createdAt'] as String? ?? '') ?? DateTime.now(),
    updatedAt:
        DateTime.tryParse(map['updatedAt'] as String? ?? '') ?? DateTime.now(),
    paymentId: map['paymentId'] as String?,
  );
}
