/// The lifecycle of a table reservation request.
enum ReservationStatus {
  pending,
  approved,
  rejected,
  cancelled,
  seated,
  completed;

  String get label => switch (this) {
    ReservationStatus.pending => 'Pending',
    ReservationStatus.approved => 'Approved',
    ReservationStatus.rejected => 'Rejected',
    ReservationStatus.cancelled => 'Cancelled',
    ReservationStatus.seated => 'Seated',
    ReservationStatus.completed => 'Completed',
  };

  static ReservationStatus fromName(String? value) =>
      ReservationStatus.values.firstWhere(
        (status) => status.name == value,
        orElse: () => ReservationStatus.pending,
      );
}

/// A request by a customer to reserve a table at a specific time.
class Reservation {
  const Reservation({
    required this.id,
    required this.customerId,
    required this.customerName,
    required this.tableId,
    required this.partySize,
    required this.dateTime,
    this.status = ReservationStatus.pending,
    this.notes,
  });

  final String id;
  final String customerId;
  final String customerName;
  final String tableId;
  final int partySize;
  final DateTime dateTime;
  final ReservationStatus status;
  final String? notes;

  Reservation copyWith({
    String? id,
    String? customerId,
    String? customerName,
    String? tableId,
    int? partySize,
    DateTime? dateTime,
    ReservationStatus? status,
    String? notes,
  }) {
    return Reservation(
      id: id ?? this.id,
      customerId: customerId ?? this.customerId,
      customerName: customerName ?? this.customerName,
      tableId: tableId ?? this.tableId,
      partySize: partySize ?? this.partySize,
      dateTime: dateTime ?? this.dateTime,
      status: status ?? this.status,
      notes: notes ?? this.notes,
    );
  }

  Map<String, dynamic> toMap() => {
    'id': id,
    'customerId': customerId,
    'customerName': customerName,
    'tableId': tableId,
    'partySize': partySize,
    'dateTime': dateTime.toIso8601String(),
    'status': status.name,
    'notes': notes,
  };

  factory Reservation.fromMap(Map<String, dynamic> map) => Reservation(
    id: map['id'] as String? ?? '',
    customerId: map['customerId'] as String? ?? '',
    customerName: map['customerName'] as String? ?? '',
    tableId: map['tableId'] as String? ?? '',
    partySize: (map['partySize'] as num?)?.toInt() ?? 1,
    dateTime:
        DateTime.tryParse(map['dateTime'] as String? ?? '') ?? DateTime.now(),
    status: ReservationStatus.fromName(map['status'] as String?),
    notes: map['notes'] as String?,
  );
}
