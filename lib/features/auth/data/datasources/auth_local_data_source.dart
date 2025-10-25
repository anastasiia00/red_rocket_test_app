import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:redrocket_test_task/features/auth/data/models/user_model.dart';

abstract class AuthLocalDataSource {
  Future<void> cacheUser(UserModel user);
  Future<UserModel?> getCachedUser();
  Future<void> clearCache();
  Future<bool> hasToken();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final FlutterSecureStorage storage;

  static const String _tokenKey = 'auth_token';
  static const String _emailKey = 'user_email';
  static const String _usernameKey = 'user_username';

  AuthLocalDataSourceImpl(this.storage);

  @override
  Future<void> cacheUser(UserModel user) async {
    await storage.write(key: _tokenKey, value: user.token);
    await storage.write(key: _emailKey, value: user.email);
    await storage.write(key: _usernameKey, value: user.username);
  }

  @override
  Future<UserModel?> getCachedUser() async {
    final token = await storage.read(key: _tokenKey);
    final email = await storage.read(key: _emailKey);
    final username = await storage.read(key: _usernameKey);

    if (token == null || email == null || username == null) {
      return null;
    }

    return UserModel(
      token: token,
      email: email,
      username: username,
    );
  }

  @override
  Future<void> clearCache() async {
    await storage.deleteAll();
  }

  @override
  Future<bool> hasToken() async {
    final token = await storage.read(key: _tokenKey);
    return token != null && token.isNotEmpty;
  }
}

