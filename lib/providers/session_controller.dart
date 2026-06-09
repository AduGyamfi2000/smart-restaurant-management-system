import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/entities/app_user.dart';
import '../domain/entities/user_role.dart';
import 'repository_providers.dart';

/// The authentication state of the current session.
class SessionState {
  const SessionState({this.user, this.isLoading = false, this.error});

  final AppUser? user;
  final bool isLoading;
  final String? error;

  bool get isAuthenticated => user != null;

  SessionState copyWith({
    AppUser? user,
    bool? isLoading,
    String? error,
    bool clearUser = false,
    bool clearError = false,
  }) {
    return SessionState(
      user: clearUser ? null : (user ?? this.user),
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

/// Owns sign in / sign up / sign out and exposes the current [AppUser].
class SessionController extends Notifier<SessionState> {
  @override
  SessionState build() => const SessionState();

  Future<bool> signIn({required String email, required String password}) async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final user = await ref
          .read(authRepositoryProvider)
          .signIn(email: email, password: password);
      state = SessionState(user: user);
      return true;
    } catch (error) {
      state = SessionState(error: error.toString());
      return false;
    }
  }

  Future<bool> signUp({
    required String name,
    required String email,
    required String phone,
    required String password,
    required UserRole role,
  }) async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final user = await ref
          .read(authRepositoryProvider)
          .signUp(
            name: name,
            email: email,
            phone: phone,
            password: password,
            role: role,
          );
      state = SessionState(user: user);
      return true;
    } catch (error) {
      state = SessionState(error: error.toString());
      return false;
    }
  }

  Future<void> signOut() async {
    await ref.read(authRepositoryProvider).signOut();
    state = const SessionState();
  }
}

final sessionControllerProvider =
    NotifierProvider<SessionController, SessionState>(SessionController.new);

/// Convenience provider for the current user.
final currentUserProvider = Provider<AppUser?>(
  (ref) => ref.watch(sessionControllerProvider).user,
);
