/// A tracked stock item (an ingredient or consumable).
class InventoryItem {
  const InventoryItem({
    required this.id,
    required this.name,
    required this.unit,
    required this.quantity,
    required this.reorderLevel,
    this.costPerUnit = 0,
    this.supplierId,
    this.expiryDate,
  });

  final String id;
  final String name;

  /// Unit of measure, e.g. `kg`, `litre`, `pcs`.
  final String unit;
  final double quantity;

  /// When [quantity] drops to or below this level a low-stock alert is raised.
  final double reorderLevel;
  final double costPerUnit;
  final String? supplierId;
  final DateTime? expiryDate;

  bool get isLow => quantity <= reorderLevel;

  bool get isExpired =>
      expiryDate != null && expiryDate!.isBefore(DateTime.now());

  InventoryItem copyWith({
    String? id,
    String? name,
    String? unit,
    double? quantity,
    double? reorderLevel,
    double? costPerUnit,
    String? supplierId,
    DateTime? expiryDate,
  }) {
    return InventoryItem(
      id: id ?? this.id,
      name: name ?? this.name,
      unit: unit ?? this.unit,
      quantity: quantity ?? this.quantity,
      reorderLevel: reorderLevel ?? this.reorderLevel,
      costPerUnit: costPerUnit ?? this.costPerUnit,
      supplierId: supplierId ?? this.supplierId,
      expiryDate: expiryDate ?? this.expiryDate,
    );
  }

  Map<String, dynamic> toMap() => {
    'id': id,
    'name': name,
    'unit': unit,
    'quantity': quantity,
    'reorderLevel': reorderLevel,
    'costPerUnit': costPerUnit,
    'supplierId': supplierId,
    'expiryDate': expiryDate?.toIso8601String(),
  };

  factory InventoryItem.fromMap(Map<String, dynamic> map) => InventoryItem(
    id: map['id'] as String? ?? '',
    name: map['name'] as String? ?? '',
    unit: map['unit'] as String? ?? 'pcs',
    quantity: (map['quantity'] as num?)?.toDouble() ?? 0,
    reorderLevel: (map['reorderLevel'] as num?)?.toDouble() ?? 0,
    costPerUnit: (map['costPerUnit'] as num?)?.toDouble() ?? 0,
    supplierId: map['supplierId'] as String?,
    expiryDate: DateTime.tryParse(map['expiryDate'] as String? ?? ''),
  );
}
