import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/menu_item.dart';
import '../../domain/repositories/menu_repository.dart';
import 'firestore_refs.dart';

/// Firestore-backed [MenuRepository]. Active when the app is configured with
/// Firebase (`--dart-define=USE_FIREBASE=true`).
class FirestoreMenuRepository implements MenuRepository {
  FirestoreMenuRepository(this._firestore);

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _collection =>
      _firestore.collection(FirestoreCollections.menuItems);

  @override
  Stream<List<MenuItem>> watchMenu() => _collection.snapshots().map(
    (snapshot) => snapshot.docs
        .map((doc) => MenuItem.fromMap({...doc.data(), 'id': doc.id}))
        .toList(),
  );

  @override
  Future<List<MenuItem>> fetchMenu() async {
    final snapshot = await _collection.get();
    return snapshot.docs
        .map((doc) => MenuItem.fromMap({...doc.data(), 'id': doc.id}))
        .toList();
  }

  @override
  Future<MenuItem?> getItem(String id) async {
    final doc = await _collection.doc(id).get();
    final data = doc.data();
    if (data == null) return null;
    return MenuItem.fromMap({...data, 'id': doc.id});
  }

  @override
  Future<void> upsert(MenuItem item) =>
      _collection.doc(item.id).set(item.toMap());

  @override
  Future<void> delete(String id) => _collection.doc(id).delete();
}
