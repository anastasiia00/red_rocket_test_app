import 'dart:convert';
import 'package:redrocket_test_task/features/auth/domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  UserModel({
    required super.email,
    required super.username,
    required super.token,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      email: json['email'] as String,
      username: json['username'] as String,
      token: json['token'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'username': username,
      'token': token,
    };
  }

  String toJsonString() => json.encode(toJson());

  factory UserModel.fromJsonString(String source) =>
      UserModel.fromJson(json.decode(source) as Map<String, dynamic>);

  factory UserModel.fromEntity(UserEntity entity) {
    return UserModel(
      email: entity.email,
      username: entity.username,
      token: entity.token,
    );
  }
}

