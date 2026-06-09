/// The lifecycle of a delivery.
enum DeliveryStatus {
  pending,
  assigned,
  pickedUp,
  enRoute,
  delivered,
  cancelled;

  String get label => switch (this) {
    DeliveryStatus.pending => 'Pending',
    DeliveryStatus.assigned => 'Assigned',
    DeliveryStatus.pickedUp => 'Picked up',
    DeliveryStatus.enRoute => 'En route',
    DeliveryStatus.delivered => 'Delivered',
    DeliveryStatus.cancelled => 'Cancelled',
  };

  static DeliveryStatus fromName(String? value) =>
      DeliveryStatus.values.firstWhere(
        (status) => status.name == value,
        orElse: () => DeliveryStatus.pending,
      );
}

/// A delivery job linked to an order.
class Delivery {
  const Delivery({
    required this.id,
    required this.orderId,
    required this.address,
    this.driverId,
    this.status = DeliveryStatus.pending,
    this.etaMinutes,
    this.latitude,
    this.longitude,
  });

  final String id;
  final String orderId;
  final String address;
  final String? driverId;
  final DeliveryStatus status;
  final int? etaMinutes;
  final double? latitude;
  final double? longitude;

  Delivery copyWith({
    String? id,
    String? orderId,
    String? address,
    String? driverId,
    DeliveryStatus? status,
    int? etaMinutes,
    double? latitude,
    double? longitude,
  }) {
    return Delivery(
      id: id ?? this.id,
      orderId: orderId ?? this.orderId,
      address: address ?? this.address,
      driverId: driverId ?? this.driverId,
      status: status ?? this.status,
      etaMinutes: etaMinutes ?? this.etaMinutes,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
    );
  }

  Map<String, dynamic> toMap() => {
    'id': id,
    'orderId': orderId,
    'address': address,
    'driverId': driverId,
    'status': status.name,
    'etaMinutes': etaMinutes,
    'latitude': latitude,
    'longitude': longitude,
  };

  factory Delivery.fromMap(Map<String, dynamic> map) => Delivery(
    id: map['id'] as String? ?? '',
    orderId: map['orderId'] as String? ?? '',
    address: map['address'] as String? ?? '',
    driverId: map['driverId'] as String?,
    status: DeliveryStatus.fromName(map['status'] as String?),
    etaMinutes: (map['etaMinutes'] as num?)?.toInt(),
    latitude: (map['latitude'] as num?)?.toDouble(),
    longitude: (map['longitude'] as num?)?.toDouble(),
  );
}
