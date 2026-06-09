import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart' as fb;

import '../../domain/entities/app_user.dart';
import '../../domain/entities/user_role.dart';
import '../../domain/repositories/auth_repository.dart';
import '../mock/in_memory_auth_repository.dart' show AuthException;
import 'firestore_refs.dart';

/// Firebase-backed [AuthRepository].
///
/// Authentication is handled by Firebase Auth while the user profile (name,
/// phone, role, loyalty points) is stored in the `users` Firestore collection.
class FirebaseAuthRepository implements AuthRepository {
  FirebaseAuthRepository(this._auth, this._firestore);

  final fb.FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  AppUser? _cached;

  DocumentReference<Map<String, dynamic>> _userDoc(String uid) =>
      _firestore.collection(FirestoreCollections.users).doc(uid);

  @override
  AppUser? get currentUser => _cached;

  @override
  Stream<AppUser?> authStateChanges() =>
      _auth.authStateChanges().asyncMap((user) async {
        if (user == null) {
          _cached = null;
          return null;
        }
        _cached = await _loadProfile(user);
        return _cached;
      });

  Future<AppUser> _loadProfile(fb.User user) async {
    final snapshot = await _userDoc(user.uid).get();
    final data = snapshot.data();
    if (data != null) {
      return AppUser.fromMap({...data, 'id': user.uid});
    }
    // Fall back to a minimal profile if the document is missing.
    return AppUser(
      id: user.uid,
      name: user.displayName ?? user.email?.split('@').first ?? 'User',
      email: user.email ?? '',
      role: UserRole.customer,
    );
  }

  @override
  Future<AppUser> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      _cached = await _loadProfile(credential.user!);
      return _cached!;
    } on fb.FirebaseAuthException catch (error) {
      throw AuthException(error.message ?? 'Sign in failed.');
    }
  }

  @override
  Future<AppUser> signUp({
    required String name,
    required String email,
    required String phone,
    required String password,
    required UserRole role,
  }) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      final user = AppUser(
        id: credential.user!.uid,
        name: name,
        email: email,
        phone: phone,
        role: role,
      );
      await _userDoc(user.id).set(user.toMap());
      _cached = user;
      return user;
    } on fb.FirebaseAuthException catch (error) {
      throw AuthException(error.message ?? 'Sign up failed.');
    }
  }

  @override
  Future<void> signOut() => _auth.signOut();

  @override
  Future<void> sendPasswordReset(String email) =>
      _auth.sendPasswordResetEmail(email: email);
}
