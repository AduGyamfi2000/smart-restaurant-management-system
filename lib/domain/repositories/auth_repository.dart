import '../entities/app_user.dart';
import '../entities/user_role.dart';

/// Abstraction over the authentication backend.
///
/// The app ships with an in-memory implementation used for local development
/// and testing, and a Firebase-backed implementation used in production.
abstract class AuthRepository {
  /// Emits the currently signed-in user, or `null` when signed out.
  Stream<AppUser?> authStateChanges();

  /// The currently signed-in user, if any.
  AppUser? get currentUser;

  Future<AppUser> signIn({required String email, required String password});

  Future<AppUser> signUp({
    required String name,
    required String email,
    required String phone,
    required String password,
    required UserRole role,
  });

  Future<void> signOut();

  Future<void> sendPasswordReset(String email);
}
