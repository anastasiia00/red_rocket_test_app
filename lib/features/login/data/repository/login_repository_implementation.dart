import 'package:redrocket_test_task/core/data/app_response.dart';
import 'package:redrocket_test_task/features/login/data/data_source/login_data_source.dart';
import 'package:redrocket_test_task/features/login/domain/models/login_model.dart';
import 'package:redrocket_test_task/features/login/domain/models/login_response_model.dart';
import 'package:redrocket_test_task/features/login/domain/repository/login_repository.dart';

class LoginRepositoryImplementation implements LoginRepository {
  final LoginDataSource loginDataSource;

  LoginRepositoryImplementation({required this.loginDataSource});

  @override
  Future<AppResponse<LoginResponseModel>> login(LoginModel loginModel) {
    return loginDataSource.login(loginModel);
  }
}
