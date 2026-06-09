/// The categories meals are grouped under in the menu.
enum MenuCategory {
  breakfast,
  lunch,
  dinner,
  drinks,
  desserts,
  specials;

  String get label => switch (this) {
    MenuCategory.breakfast => 'Breakfast',
    MenuCategory.lunch => 'Lunch',
    MenuCategory.dinner => 'Dinner',
    MenuCategory.drinks => 'Drinks',
    MenuCategory.desserts => 'Desserts',
    MenuCategory.specials => 'Specials',
  };

  static MenuCategory fromName(String? value) => MenuCategory.values.firstWhere(
    (category) => category.name == value,
    orElse: () => MenuCategory.lunch,
  );
}

/// A single item that can be ordered from the menu.
class MenuItem {
  const MenuItem({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.category,
    this.imageUrls = const [],
    this.prepTimeMinutes = 15,
    this.available = true,
    this.ingredients = const [],
    this.calories = 0,
    this.rating = 0,
    this.ratingCount = 0,
  });

  final String id;
  final String name;
  final String description;

  /// Price in Ghana Cedis (GHS).
  final double price;
  final MenuCategory category;
  final List<String> imageUrls;
  final int prepTimeMinutes;
  final bool available;
  final List<String> ingredients;
  final int calories;
  final double rating;
  final int ratingCount;

  MenuItem copyWith({
    String? id,
    String? name,
    String? description,
    double? price,
    MenuCategory? category,
    List<String>? imageUrls,
    int? prepTimeMinutes,
    bool? available,
    List<String>? ingredients,
    int? calories,
    double? rating,
    int? ratingCount,
  }) {
    return MenuItem(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      category: category ?? this.category,
      imageUrls: imageUrls ?? this.imageUrls,
      prepTimeMinutes: prepTimeMinutes ?? this.prepTimeMinutes,
      available: available ?? this.available,
      ingredients: ingredients ?? this.ingredients,
      calories: calories ?? this.calories,
      rating: rating ?? this.rating,
      ratingCount: ratingCount ?? this.ratingCount,
    );
  }

  Map<String, dynamic> toMap() => {
    'id': id,
    'name': name,
    'description': description,
    'price': price,
    'category': category.name,
    'imageUrls': imageUrls,
    'prepTimeMinutes': prepTimeMinutes,
    'available': available,
    'ingredients': ingredients,
    'calories': calories,
    'rating': rating,
    'ratingCount': ratingCount,
  };

  factory MenuItem.fromMap(Map<String, dynamic> map) => MenuItem(
    id: map['id'] as String? ?? '',
    name: map['name'] as String? ?? '',
    description: map['description'] as String? ?? '',
    price: (map['price'] as num?)?.toDouble() ?? 0,
    category: MenuCategory.fromName(map['category'] as String?),
    imageUrls:
        (map['imageUrls'] as List?)?.map((e) => e.toString()).toList() ??
        const [],
    prepTimeMinutes: (map['prepTimeMinutes'] as num?)?.toInt() ?? 15,
    available: map['available'] as bool? ?? true,
    ingredients:
        (map['ingredients'] as List?)?.map((e) => e.toString()).toList() ??
        const [],
    calories: (map['calories'] as num?)?.toInt() ?? 0,
    rating: (map['rating'] as num?)?.toDouble() ?? 0,
    ratingCount: (map['ratingCount'] as num?)?.toInt() ?? 0,
  );
}
