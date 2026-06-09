/// A customer review of a menu item.
class Review {
  const Review({
    required this.id,
    required this.menuItemId,
    required this.customerId,
    required this.customerName,
    required this.rating,
    required this.createdAt,
    this.comment = '',
    this.photoUrls = const [],
  });

  final String id;
  final String menuItemId;
  final String customerId;
  final String customerName;

  /// Star rating, 1..5.
  final int rating;
  final String comment;
  final List<String> photoUrls;
  final DateTime createdAt;

  Review copyWith({
    String? id,
    String? menuItemId,
    String? customerId,
    String? customerName,
    int? rating,
    String? comment,
    List<String>? photoUrls,
    DateTime? createdAt,
  }) {
    return Review(
      id: id ?? this.id,
      menuItemId: menuItemId ?? this.menuItemId,
      customerId: customerId ?? this.customerId,
      customerName: customerName ?? this.customerName,
      rating: rating ?? this.rating,
      comment: comment ?? this.comment,
      photoUrls: photoUrls ?? this.photoUrls,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toMap() => {
    'id': id,
    'menuItemId': menuItemId,
    'customerId': customerId,
    'customerName': customerName,
    'rating': rating,
    'comment': comment,
    'photoUrls': photoUrls,
    'createdAt': createdAt.toIso8601String(),
  };

  factory Review.fromMap(Map<String, dynamic> map) => Review(
    id: map['id'] as String? ?? '',
    menuItemId: map['menuItemId'] as String? ?? '',
    customerId: map['customerId'] as String? ?? '',
    customerName: map['customerName'] as String? ?? '',
    rating: (map['rating'] as num?)?.toInt() ?? 5,
    comment: map['comment'] as String? ?? '',
    photoUrls:
        (map['photoUrls'] as List?)?.map((e) => e.toString()).toList() ??
        const [],
    createdAt:
        DateTime.tryParse(map['createdAt'] as String? ?? '') ?? DateTime.now(),
  );
}
