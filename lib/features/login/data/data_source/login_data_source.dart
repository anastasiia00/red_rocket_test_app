import 'package:redrocket_test_task/core/data/app_response.dart';
import 'package:redrocket_test_task/features/login/domain/models/login_model.dart';
import 'package:redrocket_test_task/features/login/domain/models/login_response_model.dart';

abstract class LoginDataSource {
  Future<AppResponse<LoginResponseModel>> login(LoginModel loginModel);
}
