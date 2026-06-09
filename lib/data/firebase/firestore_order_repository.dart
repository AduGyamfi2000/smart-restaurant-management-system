import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/order.dart';
import '../../domain/repositories/order_repository.dart';
import 'firestore_refs.dart';

/// Firestore-backed [OrderRepository].
class FirestoreOrderRepository implements OrderRepository {
  FirestoreOrderRepository(this._firestore);

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _collection =>
      _firestore.collection(FirestoreCollections.orders);

  RestaurantOrder _fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) =>
      RestaurantOrder.fromMap({...?doc.data(), 'id': doc.id});

  @override
  Stream<List<RestaurantOrder>> watchOrders() => _collection
      .orderBy('createdAt', descending: true)
      .snapshots()
      .map((snapshot) => snapshot.docs.map(_fromDoc).toList());

  @override
  Stream<List<RestaurantOrder>> watchCustomerOrders(String customerId) =>
      _collection
          .where('customerId', isEqualTo: customerId)
          .orderBy('createdAt', descending: true)
          .snapshots()
          .map((snapshot) => snapshot.docs.map(_fromDoc).toList());

  @override
  Stream<RestaurantOrder?> watchOrder(String id) => _collection
      .doc(id)
      .snapshots()
      .map((doc) => doc.exists ? _fromDoc(doc) : null);

  @override
  Future<RestaurantOrder> placeOrder(RestaurantOrder order) async {
    await _collection.doc(order.id).set(order.toMap());
    return order;
  }

  @override
  Future<void> updateStatus(String id, OrderStatus status) =>
      _collection.doc(id).update({
        'status': status.name,
        'updatedAt': DateTime.now().toIso8601String(),
      });
}
