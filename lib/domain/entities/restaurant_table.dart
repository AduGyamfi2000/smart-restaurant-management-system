/// The availability state of a dining table.
enum TableStatus {
  available,
  occupied,
  reserved,
  cleaning;

  String get label => switch (this) {
    TableStatus.available => 'Available',
    TableStatus.occupied => 'Occupied',
    TableStatus.reserved => 'Reserved',
    TableStatus.cleaning => 'Cleaning',
  };

  static TableStatus fromName(String? value) => TableStatus.values.firstWhere(
    (status) => status.name == value,
    orElse: () => TableStatus.available,
  );
}

/// A physical dining table. Each table carries a [qrCode] payload that, when
/// scanned, opens the digital menu scoped to that table.
class RestaurantTable {
  const RestaurantTable({
    required this.id,
    required this.number,
    required this.seats,
    required this.qrCode,
    this.status = TableStatus.available,
    this.section,
  });

  final String id;
  final int number;
  final int seats;
  final String qrCode;
  final TableStatus status;
  final String? section;

  RestaurantTable copyWith({
    String? id,
    int? number,
    int? seats,
    String? qrCode,
    TableStatus? status,
    String? section,
  }) {
    return RestaurantTable(
      id: id ?? this.id,
      number: number ?? this.number,
      seats: seats ?? this.seats,
      qrCode: qrCode ?? this.qrCode,
      status: status ?? this.status,
      section: section ?? this.section,
    );
  }

  Map<String, dynamic> toMap() => {
    'id': id,
    'number': number,
    'seats': seats,
    'qrCode': qrCode,
    'status': status.name,
    'section': section,
  };

  factory RestaurantTable.fromMap(Map<String, dynamic> map) => RestaurantTable(
    id: map['id'] as String? ?? '',
    number: (map['number'] as num?)?.toInt() ?? 0,
    seats: (map['seats'] as num?)?.toInt() ?? 2,
    qrCode: map['qrCode'] as String? ?? '',
    status: TableStatus.fromName(map['status'] as String?),
    section: map['section'] as String?,
  );
}
