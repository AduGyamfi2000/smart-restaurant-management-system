/// A customer's loyalty balance and tier.
class LoyaltyAccount {
  const LoyaltyAccount({
    required this.customerId,
    this.points = 0,
    this.tier = 'Bronze',
  });

  final String customerId;
  final int points;
  final String tier;

  LoyaltyAccount copyWith({String? customerId, int? points, String? tier}) =>
      LoyaltyAccount(
        customerId: customerId ?? this.customerId,
        points: points ?? this.points,
        tier: tier ?? this.tier,
      );

  Map<String, dynamic> toMap() => {
    'customerId': customerId,
    'points': points,
    'tier': tier,
  };

  factory LoyaltyAccount.fromMap(Map<String, dynamic> map) => LoyaltyAccount(
    customerId: map['customerId'] as String? ?? '',
    points: (map['points'] as num?)?.toInt() ?? 0,
    tier: map['tier'] as String? ?? 'Bronze',
  );
}

/// A single change to a loyalty balance (earned or redeemed).
class LoyaltyTransaction {
  const LoyaltyTransaction({
    required this.id,
    required this.customerId,
    required this.points,
    required this.reason,
    required this.createdAt,
  });

  final String id;
  final String customerId;

  /// Positive for points earned, negative for points redeemed.
  final int points;
  final String reason;
  final DateTime createdAt;

  Map<String, dynamic> toMap() => {
    'id': id,
    'customerId': customerId,
    'points': points,
    'reason': reason,
    'createdAt': createdAt.toIso8601String(),
  };

  factory LoyaltyTransaction.fromMap(Map<String, dynamic> map) =>
      LoyaltyTransaction(
        id: map['id'] as String? ?? '',
        customerId: map['customerId'] as String? ?? '',
        points: (map['points'] as num?)?.toInt() ?? 0,
        reason: map['reason'] as String? ?? '',
        createdAt:
            DateTime.tryParse(map['createdAt'] as String? ?? '') ??
            DateTime.now(),
      );
}
