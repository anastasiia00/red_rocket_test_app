import 'package:redrocket_test_task/features/auth/data/models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> login(String email, String password);
  Future<void> logout();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  static const Map<String, Map<String, String>> _mockUsers = {
    'test@example.com': {'password': '123456', 'username': 'Test User'},
    'user@test.com': {'password': 'password', 'username': 'John Doe'},
  };

  @override
  Future<UserModel> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));

    final user = _mockUsers[email];

    if (user == null) {
      throw Exception('User not found');
    }

    if (user['password'] != password) {
      throw Exception('Invalid password');
    }

    final token = _generateMockToken(email);

    return UserModel(
      email: email,
      username: user['username']!,
      token: token,
    );
  }

  @override
  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 500));
  }

  String _generateMockToken(String email) {
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    return 'mock_token_${email}_$timestamp';
  }
}

