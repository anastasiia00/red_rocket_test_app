import 'package:redrocket_test_task/core/data/app_response.dart';
import 'package:redrocket_test_task/features/login/data/data_source/login_data_source.dart';
import 'package:redrocket_test_task/features/login/domain/models/login_model.dart';
import 'package:redrocket_test_task/features/login/domain/models/login_response_model.dart';

class LoginDataSourceRemote implements LoginDataSource {
  static const Map<String, Map<String, String>> _mockUsers = {
    'test@example.com': {'password': '123456', 'username': 'Test User'},
    'user@test.com': {'password': 'password', 'username': 'John Doe'},
  };

  @override
  Future<AppResponse<LoginResponseModel>> login(LoginModel loginModel) async {
    await Future.delayed(const Duration(seconds: 1));

    final user = _mockUsers[loginModel.email];

    if (user == null) {
      return AppResponse(success: false, error: 'User not found');
    }

    if (user['password'] != loginModel.password) {
      return AppResponse(success: false, error: 'Invalid password');
    }

    final token = _generateMockToken(loginModel.email);

    final response = LoginResponseModel(
      email: loginModel.email,
      username: user['username']!,
      token: token,
    );

    return AppResponse(success: true, data: response);
  }

  String _generateMockToken(String email) {
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    return 'mock_token_${email}_$timestamp';
  }
}
