part of 'auth_cubit.dart';

enum AuthStatus { initial, authenticated, unauthenticated }

class AuthState {
  final AuthStatus status;
  final String? username;
  final String? email;
  final bool isLoading;
  final String? error;

  AuthState({
    required this.status,
    this.username,
    this.email,
    this.isLoading = false,
    this.error,
  });

  factory AuthState.initial() {
    return AuthState(status: AuthStatus.initial, isLoading: true);
  }

  factory AuthState.authenticated({
    required String username,
    required String email,
  }) {
    return AuthState(
      status: AuthStatus.authenticated,
      username: username,
      email: email,
      isLoading: false,
    );
  }

  factory AuthState.unauthenticated() {
    return AuthState(status: AuthStatus.unauthenticated, isLoading: false);
  }

  AuthState copyWith({
    AuthStatus? status,
    String? username,
    String? email,
    bool? isLoading,
    String? error,
  }) {
    return AuthState(
      status: status ?? this.status,
      username: username ?? this.username,
      email: email ?? this.email,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }

  bool get isAuthenticated => status == AuthStatus.authenticated;
  bool get isUnauthenticated => status == AuthStatus.unauthenticated;
}
