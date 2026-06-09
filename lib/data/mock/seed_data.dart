import '../../domain/entities/app_user.dart';
import '../../domain/entities/inventory_item.dart';
import '../../domain/entities/menu_item.dart';
import '../../domain/entities/restaurant_table.dart';
import '../../domain/entities/user_role.dart';

/// Seed data used by the in-memory repositories so the app is fully usable
/// without any backend configuration.
class SeedData {
  const SeedData._();

  /// Demo accounts, keyed by email, so each role can be explored instantly.
  /// The password for every demo account is `password`.
  static List<AppUser> demoUsers() => const [
    AppUser(
      id: 'u-customer',
      name: 'Ama Customer',
      email: 'customer@demo.com',
      phone: '+233200000001',
      role: UserRole.customer,
      loyaltyPoints: 120,
    ),
    AppUser(
      id: 'u-waiter',
      name: 'Kofi Waiter',
      email: 'waiter@demo.com',
      phone: '+233200000002',
      role: UserRole.waiter,
    ),
    AppUser(
      id: 'u-kitchen',
      name: 'Esi Kitchen',
      email: 'kitchen@demo.com',
      phone: '+233200000003',
      role: UserRole.kitchen,
    ),
    AppUser(
      id: 'u-cashier',
      name: 'Yaw Cashier',
      email: 'cashier@demo.com',
      phone: '+233200000004',
      role: UserRole.cashier,
    ),
    AppUser(
      id: 'u-delivery',
      name: 'Kwame Driver',
      email: 'delivery@demo.com',
      phone: '+233200000005',
      role: UserRole.delivery,
    ),
    AppUser(
      id: 'u-manager',
      name: 'Adwoa Manager',
      email: 'manager@demo.com',
      phone: '+233200000006',
      role: UserRole.manager,
    ),
    AppUser(
      id: 'u-owner',
      name: 'Nana Owner',
      email: 'owner@demo.com',
      phone: '+233200000007',
      role: UserRole.owner,
    ),
    AppUser(
      id: 'u-admin',
      name: 'Kojo Admin',
      email: 'admin@demo.com',
      phone: '+233200000008',
      role: UserRole.admin,
    ),
  ];

  static List<MenuItem> menu() => const [
    MenuItem(
      id: 'm-jollof',
      name: 'Jollof Rice & Chicken',
      description:
          'Smoky party-style jollof rice served with grilled chicken and shito.',
      price: 55,
      category: MenuCategory.lunch,
      imageUrls: [
        'https://images.unsplash.com/photo-1604329760661-e71dc83f8f26?w=800',
      ],
      prepTimeMinutes: 20,
      ingredients: ['Rice', 'Chicken', 'Tomato', 'Pepper', 'Onion'],
      calories: 720,
      rating: 4.8,
      ratingCount: 214,
    ),
    MenuItem(
      id: 'm-waakye',
      name: 'Waakye Special',
      description:
          'Rice and beans with spaghetti, egg, gari, fish and the works.',
      price: 45,
      category: MenuCategory.lunch,
      imageUrls: [
        'https://images.unsplash.com/photo-1567620905732-2d1ec7ab7445?w=800',
      ],
      prepTimeMinutes: 18,
      ingredients: ['Rice', 'Beans', 'Egg', 'Fish', 'Gari'],
      calories: 810,
      rating: 4.7,
      ratingCount: 188,
    ),
    MenuItem(
      id: 'm-banku',
      name: 'Banku & Tilapia',
      description: 'Fermented corn dough with grilled tilapia and hot pepper.',
      price: 70,
      category: MenuCategory.dinner,
      imageUrls: [
        'https://images.unsplash.com/photo-1559847844-5315695dadae?w=800',
      ],
      prepTimeMinutes: 25,
      ingredients: ['Corn dough', 'Tilapia', 'Pepper', 'Onion', 'Tomato'],
      calories: 690,
      rating: 4.9,
      ratingCount: 301,
    ),
    MenuItem(
      id: 'm-omelette',
      name: 'Tea & Omelette',
      description: 'Classic breakfast omelette with bread and hot tea.',
      price: 25,
      category: MenuCategory.breakfast,
      imageUrls: [
        'https://images.unsplash.com/photo-1525351484163-7529414344d8?w=800',
      ],
      prepTimeMinutes: 10,
      ingredients: ['Eggs', 'Bread', 'Onion', 'Pepper'],
      calories: 430,
      rating: 4.4,
      ratingCount: 96,
    ),
    MenuItem(
      id: 'm-smoothie',
      name: 'Tropical Smoothie',
      description: 'Mango, pineapple and banana blended fresh.',
      price: 30,
      category: MenuCategory.drinks,
      imageUrls: [
        'https://images.unsplash.com/photo-1505252585461-04db1eb84625?w=800',
      ],
      prepTimeMinutes: 6,
      ingredients: ['Mango', 'Pineapple', 'Banana', 'Yoghurt'],
      calories: 240,
      rating: 4.6,
      ratingCount: 77,
    ),
    MenuItem(
      id: 'm-cake',
      name: 'Chocolate Cake',
      description: 'Moist chocolate cake slice with a fudge glaze.',
      price: 35,
      category: MenuCategory.desserts,
      imageUrls: [
        'https://images.unsplash.com/photo-1578985545062-69928b1d9587?w=800',
      ],
      prepTimeMinutes: 5,
      ingredients: ['Flour', 'Cocoa', 'Sugar', 'Egg'],
      calories: 520,
      rating: 4.5,
      ratingCount: 132,
    ),
    MenuItem(
      id: 'm-special',
      name: "Chef's Grill Platter",
      description:
          'Mixed grill of chicken, beef and sausage with kelewele and salad.',
      price: 120,
      category: MenuCategory.specials,
      imageUrls: [
        'https://images.unsplash.com/photo-1432139555190-58524dae6a55?w=800',
      ],
      prepTimeMinutes: 30,
      ingredients: ['Chicken', 'Beef', 'Sausage', 'Plantain', 'Salad'],
      calories: 980,
      rating: 5.0,
      ratingCount: 64,
    ),
  ];

  static List<RestaurantTable> tables() => List.generate(12, (index) {
    final number = index + 1;
    return RestaurantTable(
      id: 't-$number',
      number: number,
      seats: number.isEven ? 4 : 2,
      qrCode: 'smartresto://table/$number',
      section: number <= 6 ? 'Indoor' : 'Garden',
    );
  });

  static List<InventoryItem> inventory() => [
    InventoryItem(
      id: 'i-rice',
      name: 'Rice',
      unit: 'kg',
      quantity: 80,
      reorderLevel: 20,
      costPerUnit: 12,
    ),
    InventoryItem(
      id: 'i-chicken',
      name: 'Chicken',
      unit: 'kg',
      quantity: 14,
      reorderLevel: 15,
      costPerUnit: 30,
    ),
    InventoryItem(
      id: 'i-tomato',
      name: 'Tomato',
      unit: 'kg',
      quantity: 25,
      reorderLevel: 10,
      costPerUnit: 8,
    ),
    InventoryItem(
      id: 'i-tilapia',
      name: 'Tilapia',
      unit: 'pcs',
      quantity: 40,
      reorderLevel: 12,
      costPerUnit: 18,
    ),
    InventoryItem(
      id: 'i-cooking-oil',
      name: 'Cooking Oil',
      unit: 'litre',
      quantity: 6,
      reorderLevel: 8,
      costPerUnit: 22,
    ),
  ];
}
