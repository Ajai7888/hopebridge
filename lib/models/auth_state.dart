import 'package:firebase_auth/firebase_auth.dart';

class AuthState {
  final bool isLoading;
  final User? user;

  AuthState({required this.isLoading, required this.user});

  factory AuthState.initial() =>
      AuthState(isLoading: false, user: FirebaseAuth.instance.currentUser);

  AuthState copyWith({bool? isLoading, User? user}) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      user: user ?? this.user,
    );
  }
}
