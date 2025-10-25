// ignore_for_file: public_member_api_docs, sort_constructors_first

part of 'login_cubit.dart';

class LoginState {
  final String email;
  final String password;
  final bool isLoading;
  final bool isError;
  final String? errorMessage;
  final bool isFormValid;

  LoginState({
    required this.email,
    required this.password,
    this.isLoading = false,
    this.isError = false,
    this.errorMessage,
    this.isFormValid = false,
  });

  LoginState copyWith({
    String? email,
    String? password,
    bool? isLoading,
    bool? isError,
    String? errorMessage,
    bool? isFormValid,
  }) {
    return LoginState(
      email: email ?? this.email,
      password: password ?? this.password,
      isLoading: isLoading ?? this.isLoading,
      isError: isError ?? this.isError,
      errorMessage: errorMessage ?? this.errorMessage,
      isFormValid: isFormValid ?? this.isFormValid,
    );
  }

  @override
  bool operator ==(covariant LoginState other) {
    if (identical(this, other)) return true;

    return other.email == email &&
        other.password == password &&
        other.isLoading == isLoading &&
        other.isError == isError &&
        other.errorMessage == errorMessage &&
        other.isFormValid == isFormValid;
  }

  @override
  int get hashCode {
    return email.hashCode ^
        password.hashCode ^
        isLoading.hashCode ^
        isError.hashCode ^
        errorMessage.hashCode ^
        isFormValid.hashCode;
  }

  @override
  String toString() {
    return 'LoginState(email: $email, password: $password, isLoading: $isLoading, isError: $isError, errorMessage: $errorMessage, isFormValid: $isFormValid)';
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'email': email,
      'password': password,
      'isLoading': isLoading,
      'isError': isError,
      'errorMessage': errorMessage,
      'isFormValid': isFormValid,
    };
  }

  factory LoginState.fromMap(Map<String, dynamic> map) {
    return LoginState(
      email: map['email'] as String,
      password: map['password'] as String,
      isLoading: map['isLoading'] as bool,
      isError: map['isError'] as bool,
      errorMessage: map['errorMessage'] != null
          ? map['errorMessage'] as String
          : null,
      isFormValid: map['isFormValid'] as bool,
    );
  }

  String toJson() => json.encode(toMap());

  factory LoginState.fromJson(String source) =>
      LoginState.fromMap(json.decode(source) as Map<String, dynamic>);
}
