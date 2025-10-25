import 'dart:convert';

class LoginResponseModel {
  final String email;
  final String username;
  final String token;

  LoginResponseModel({
    required this.email,
    required this.username,
    required this.token,
  });

  LoginResponseModel copyWith({
    String? email,
    String? username,
    String? token,
  }) {
    return LoginResponseModel(
      email: email ?? this.email,
      username: username ?? this.username,
      token: token ?? this.token,
    );
  }

  @override
  String toString() =>
      'LoginResponseModel(email: $email, username: $username, token: $token)';

  @override
  bool operator ==(covariant LoginResponseModel other) {
    if (identical(this, other)) return true;

    return other.email == email &&
        other.username == username &&
        other.token == token;
  }

  @override
  int get hashCode => email.hashCode ^ username.hashCode ^ token.hashCode;

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'email': email,
      'username': username,
      'token': token,
    };
  }

  factory LoginResponseModel.fromMap(Map<String, dynamic> map) {
    return LoginResponseModel(
      email: map['email'] as String,
      username: map['username'] as String,
      token: map['token'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory LoginResponseModel.fromJson(String source) =>
      LoginResponseModel.fromMap(json.decode(source) as Map<String, dynamic>);
}
