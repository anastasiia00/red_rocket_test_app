import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:redrocket_test_task/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:redrocket_test_task/features/auth/data/models/user_model.dart';
import 'package:redrocket_test_task/features/login/domain/models/login_model.dart';
import 'package:redrocket_test_task/features/login/domain/repository/login_repository.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  final LoginRepository _loginRepository;
  final AuthLocalDataSource _authLocalDataSource;

  LoginCubit(this._loginRepository, this._authLocalDataSource)
    : super(LoginState(email: '', password: ''));

  void updateEmail(String email) {
    emit(state.copyWith(email: email, errorMessage: null));
    _validateForm();
  }

  void updatePassword(String password) {
    emit(state.copyWith(password: password, errorMessage: null));
    _validateForm();
  }

  void _validateForm() {
    final isEmailValid = _isEmailValid(state.email);
    final isPasswordValid = state.password.length >= 6;
    final isFormValid = isEmailValid && isPasswordValid;

    emit(state.copyWith(isFormValid: isFormValid));
  }

  bool _isEmailValid(String email) {
    if (email.isEmpty) return false;
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return emailRegex.hasMatch(email);
  }

  Future<bool> login() async {
    emit(state.copyWith(isLoading: true, isError: false, errorMessage: null));

    final loginModel = LoginModel(email: state.email, password: state.password);

    final response = await _loginRepository.login(loginModel);

    if (response.success && response.data != null) {
      final loginResponse = response.data!;

      final userModel = UserModel(
        email: loginResponse.email,
        username: loginResponse.username,
        token: loginResponse.token,
      );

      await _authLocalDataSource.cacheUser(userModel);

      emit(state.copyWith(isLoading: false, isError: false));
      return true;
    } else {
      emit(
        state.copyWith(
          isLoading: false,
          isError: true,
          errorMessage: response.error ?? 'Login failed',
        ),
      );
      return false;
    }
  }

  void clearError() {
    emit(state.copyWith(isError: false, errorMessage: null));
  }
}
