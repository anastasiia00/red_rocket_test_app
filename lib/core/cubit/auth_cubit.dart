import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:redrocket_test_task/features/auth/domain/repository/auth_repository.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepository _authRepository;

  AuthCubit(this._authRepository) : super(AuthState.initial());

  Future<void> checkAuthStatus() async {
    emit(state.copyWith(isLoading: true));

    final hasToken = await _authRepository.hasToken();

    if (hasToken) {
      final response = await _authRepository.getCurrentUser();

      if (response.success && response.data != null) {
        final user = response.data!;
        emit(
          AuthState.authenticated(username: user.username, email: user.email),
        );
      } else {
        emit(AuthState.unauthenticated());
      }
    } else {
      emit(AuthState.unauthenticated());
    }
  }

  Future<void> login(String email, String password) async {
    emit(state.copyWith(isLoading: true, error: null));

    final response = await _authRepository.login(email, password);

    if (response.success && response.data != null) {
      final user = response.data!;
      emit(
        AuthState.authenticated(
          username: user.username,
          email: user.email,
        ),
      );
    } else {
      emit(
        state.copyWith(
          isLoading: false,
          error: response.error ?? 'Login failed',
        ),
      );
    }
  }

  Future<void> logout() async {
    emit(state.copyWith(isLoading: true));

    final response = await _authRepository.logout();

    if (response.success) {
      emit(AuthState.unauthenticated());
    } else {
      emit(
        state.copyWith(
          isLoading: false,
          error: response.error ?? 'Logout failed',
        ),
      );
    }
  }
}
