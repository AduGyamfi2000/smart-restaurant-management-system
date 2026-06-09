import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/config/app_config.dart';
import '../data/firebase/firebase_auth_repository.dart';
import '../data/firebase/firestore_menu_repository.dart';
import '../data/firebase/firestore_order_repository.dart';
import '../data/mock/in_memory_auth_repository.dart';
import '../data/mock/in_memory_inventory_repository.dart';
import '../data/mock/in_memory_menu_repository.dart';
import '../data/mock/in_memory_order_repository.dart';
import '../data/mock/in_memory_reservation_repository.dart';
import '../data/mock/in_memory_table_repository.dart';
import '../domain/repositories/auth_repository.dart';
import '../domain/repositories/inventory_repository.dart';
import '../domain/repositories/menu_repository.dart';
import '../domain/repositories/order_repository.dart';
import '../domain/repositories/reservation_repository.dart';
import '../domain/repositories/table_repository.dart';

/// Each repository provider returns a Firebase-backed implementation when
/// [AppConfig.useFirebase] is enabled, and an in-memory implementation
/// otherwise. Screens depend only on the abstract interfaces, so swapping
/// backends never touches the UI.

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  if (AppConfig.useFirebase) {
    return FirebaseAuthRepository(
      FirebaseAuth.instance,
      FirebaseFirestore.instance,
    );
  }
  return InMemoryAuthRepository();
});

final menuRepositoryProvider = Provider<MenuRepository>((ref) {
  if (AppConfig.useFirebase) {
    return FirestoreMenuRepository(FirebaseFirestore.instance);
  }
  return InMemoryMenuRepository();
});

final orderRepositoryProvider = Provider<OrderRepository>((ref) {
  if (AppConfig.useFirebase) {
    return FirestoreOrderRepository(FirebaseFirestore.instance);
  }
  return InMemoryOrderRepository();
});

final tableRepositoryProvider = Provider<TableRepository>((ref) {
  return InMemoryTableRepository();
});

final reservationRepositoryProvider = Provider<ReservationRepository>((ref) {
  return InMemoryReservationRepository();
});

final inventoryRepositoryProvider = Provider<InventoryRepository>((ref) {
  return InMemoryInventoryRepository();
});
