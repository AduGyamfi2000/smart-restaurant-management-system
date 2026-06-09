/// Supported payment methods. Mobile Money is first-class for the Ghanaian and
/// wider African market, alongside cards and cash.
enum PaymentMethod {
  cash,
  mobileMoney,
  creditCard,
  debitCard;

  String get label => switch (this) {
    PaymentMethod.cash => 'Cash',
    PaymentMethod.mobileMoney => 'Mobile Money',
    PaymentMethod.creditCard => 'Credit Card',
    PaymentMethod.debitCard => 'Debit Card',
  };

  static PaymentMethod fromName(String? value) =>
      PaymentMethod.values.firstWhere(
        (method) => method.name == value,
        orElse: () => PaymentMethod.cash,
      );
}

enum PaymentStatus {
  pending,
  paid,
  failed,
  refunded;

  String get label => switch (this) {
    PaymentStatus.pending => 'Pending',
    PaymentStatus.paid => 'Paid',
    PaymentStatus.failed => 'Failed',
    PaymentStatus.refunded => 'Refunded',
  };

  static PaymentStatus fromName(String? value) =>
      PaymentStatus.values.firstWhere(
        (status) => status.name == value,
        orElse: () => PaymentStatus.pending,
      );
}

/// A payment against an order.
class Payment {
  const Payment({
    required this.id,
    required this.orderId,
    required this.amount,
    required this.method,
    required this.createdAt,
    this.status = PaymentStatus.pending,
    this.reference,
  });

  final String id;
  final String orderId;
  final double amount;
  final PaymentMethod method;
  final PaymentStatus status;
  final String? reference;
  final DateTime createdAt;

  Payment copyWith({
    String? id,
    String? orderId,
    double? amount,
    PaymentMethod? method,
    PaymentStatus? status,
    String? reference,
    DateTime? createdAt,
  }) {
    return Payment(
      id: id ?? this.id,
      orderId: orderId ?? this.orderId,
      amount: amount ?? this.amount,
      method: method ?? this.method,
      status: status ?? this.status,
      reference: reference ?? this.reference,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toMap() => {
    'id': id,
    'orderId': orderId,
    'amount': amount,
    'method': method.name,
    'status': status.name,
    'reference': reference,
    'createdAt': createdAt.toIso8601String(),
  };

  factory Payment.fromMap(Map<String, dynamic> map) => Payment(
    id: map['id'] as String? ?? '',
    orderId: map['orderId'] as String? ?? '',
    amount: (map['amount'] as num?)?.toDouble() ?? 0,
    method: PaymentMethod.fromName(map['method'] as String?),
    status: PaymentStatus.fromName(map['status'] as String?),
    reference: map['reference'] as String?,
    createdAt:
        DateTime.tryParse(map['createdAt'] as String? ?? '') ?? DateTime.now(),
  );
}
