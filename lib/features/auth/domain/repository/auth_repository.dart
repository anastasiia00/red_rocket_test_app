import 'package:redrocket_test_task/core/data/app_response.dart';
import 'package:redrocket_test_task/features/auth/domain/entities/user_entity.dart';

abstract class AuthRepository {
  Future<AppResponse<UserEntity>> login(String email, String password);
  Future<AppResponse<void>> logout();
  Future<AppResponse<UserEntity?>> getCurrentUser();
  Future<bool> hasToken();
}

