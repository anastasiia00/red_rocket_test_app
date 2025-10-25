import 'package:redrocket_test_task/core/data/app_response.dart';
import 'package:redrocket_test_task/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:redrocket_test_task/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:redrocket_test_task/features/auth/domain/entities/user_entity.dart';
import 'package:redrocket_test_task/features/auth/domain/repository/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final AuthLocalDataSource localDataSource;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<AppResponse<UserEntity>> login(String email, String password) async {
    try {
      final userModel = await remoteDataSource.login(email, password);
      await localDataSource.cacheUser(userModel);
      
      return AppResponse(
        success: true,
        data: userModel,
      );
    } catch (e) {
      return AppResponse(
        success: false,
        error: e.toString().replaceAll('Exception: ', ''),
      );
    }
  }

  @override
  Future<AppResponse<void>> logout() async {
    try {
      await remoteDataSource.logout();
      await localDataSource.clearCache();
      
      return AppResponse(success: true);
    } catch (e) {
      return AppResponse(
        success: false,
        error: e.toString(),
      );
    }
  }

  @override
  Future<AppResponse<UserEntity?>> getCurrentUser() async {
    try {
      final user = await localDataSource.getCachedUser();
      
      return AppResponse(
        success: true,
        data: user,
      );
    } catch (e) {
      return AppResponse(
        success: false,
        error: e.toString(),
      );
    }
  }

  @override
  Future<bool> hasToken() async {
    return await localDataSource.hasToken();
  }
}

