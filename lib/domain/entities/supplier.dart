/// A supplier that provides ingredients or consumables to the restaurant.
class Supplier {
  const Supplier({
    required this.id,
    required this.name,
    required this.contact,
    this.email,
    this.products = const [],
  });

  final String id;
  final String name;
  final String contact;
  final String? email;
  final List<String> products;

  Supplier copyWith({
    String? id,
    String? name,
    String? contact,
    String? email,
    List<String>? products,
  }) {
    return Supplier(
      id: id ?? this.id,
      name: name ?? this.name,
      contact: contact ?? this.contact,
      email: email ?? this.email,
      products: products ?? this.products,
    );
  }

  Map<String, dynamic> toMap() => {
    'id': id,
    'name': name,
    'contact': contact,
    'email': email,
    'products': products,
  };

  factory Supplier.fromMap(Map<String, dynamic> map) => Supplier(
    id: map['id'] as String? ?? '',
    name: map['name'] as String? ?? '',
    contact: map['contact'] as String? ?? '',
    email: map['email'] as String?,
    products:
        (map['products'] as List?)?.map((e) => e.toString()).toList() ??
        const [],
  );
}
