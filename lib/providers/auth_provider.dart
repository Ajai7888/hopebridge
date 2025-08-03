import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/auth_service.dart';
import '../models/auth_state.dart';

/// StateNotifierProvider to manage authentication state
final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier();
});

class AuthNotifier extends StateNotifier<AuthState> {
  final AuthService _authService = AuthService();

  AuthNotifier() : super(AuthState.initial()) {
    FirebaseAuth.instance.authStateChanges().listen((user) {
      state = state.copyWith(user: user);
    });
  }

  /// Admin or citizen login
  Future<void> loginAdmin(String email, String password) async {
    try {
      state = state.copyWith(isLoading: true);
      await _authService.signIn(email: email, password: password);
    } catch (e) {
      rethrow;
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  /// General sign up for any role
  Future<void> signUp({
    required String email,
    required String password,
    required String role,
    required String name,
  }) async {
    try {
      state = state.copyWith(isLoading: true);
      await _authService.signUp(
        email: email,
        password: password,
        role: role,
        name: name,
      );
    } catch (e) {
      rethrow;
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  /// Explicit signup for admin (for easier use in UI)
  Future<bool> signupAdmin({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      state = state.copyWith(isLoading: true);
      await _authService.signUp(
        email: email,
        password: password,
        role: 'admin',
        name: name,
      );
      return true;
    } catch (e) {
      return false;
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  /// Sign out user
  Future<void> signOut() async {
    try {
      state = state.copyWith(isLoading: true);
      await _authService.signOut();
    } catch (e) {
      rethrow;
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }
}
