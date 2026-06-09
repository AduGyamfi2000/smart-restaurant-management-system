import 'dart:async';

import 'package:uuid/uuid.dart';

import '../../domain/entities/app_user.dart';
import '../../domain/entities/user_role.dart';
import '../../domain/repositories/auth_repository.dart';
import 'seed_data.dart';

/// In-memory [AuthRepository] used for local development and tests.
///
/// Any of the seeded demo accounts can sign in with the password `password`.
/// Unknown emails are accepted and signed in as a new [UserRole.customer].
class InMemoryAuthRepository implements AuthRepository {
  InMemoryAuthRepository() {
    for (final user in SeedData.demoUsers()) {
      _usersByEmail[user.email.toLowerCase()] = user;
    }
  }

  static const _uuid = Uuid();
  final Map<String, AppUser> _usersByEmail = {};
  final StreamController<AppUser?> _controller =
      StreamController<AppUser?>.broadcast();
  AppUser? _current;

  @override
  AppUser? get currentUser => _current;

  @override
  Stream<AppUser?> authStateChanges() async* {
    yield _current;
    yield* _controller.stream;
  }

  @override
  Future<AppUser> signIn({
    required String email,
    required String password,
  }) async {
    await _simulateLatency();
    if (password.length < 6) {
      throw AuthException('Password must be at least 6 characters.');
    }
    final existing = _usersByEmail[email.toLowerCase()];
    final user =
        existing ??
        AppUser(
          id: 'u-${_uuid.v4()}',
          name: email.split('@').first,
          email: email,
          role: UserRole.customer,
        );
    _usersByEmail[email.toLowerCase()] = user;
    _setCurrent(user);
    return user;
  }

  @override
  Future<AppUser> signUp({
    required String name,
    required String email,
    required String phone,
    required String password,
    required UserRole role,
  }) async {
    await _simulateLatency();
    if (password.length < 6) {
      throw AuthException('Password must be at least 6 characters.');
    }
    if (_usersByEmail.containsKey(email.toLowerCase())) {
      throw AuthException('An account with this email already exists.');
    }
    final user = AppUser(
      id: 'u-${_uuid.v4()}',
      name: name,
      email: email,
      phone: phone,
      role: role,
    );
    _usersByEmail[email.toLowerCase()] = user;
    _setCurrent(user);
    return user;
  }

  @override
  Future<void> signOut() async {
    _setCurrent(null);
  }

  @override
  Future<void> sendPasswordReset(String email) async {
    await _simulateLatency();
    // No-op for the in-memory backend.
  }

  void _setCurrent(AppUser? user) {
    _current = user;
    _controller.add(user);
  }

  Future<void> _simulateLatency() =>
      Future<void>.delayed(const Duration(milliseconds: 250));
}

/// Thrown when authentication fails.
class AuthException implements Exception {
  AuthException(this.message);
  final String message;

  @override
  String toString() => message;
}
