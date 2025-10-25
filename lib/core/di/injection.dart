import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:redrocket_test_task/core/cubit/auth_cubit.dart';
import 'package:redrocket_test_task/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:redrocket_test_task/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:redrocket_test_task/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:redrocket_test_task/features/auth/domain/repository/auth_repository.dart';
import 'package:redrocket_test_task/features/login/data/data_source/login_data_source.dart';
import 'package:redrocket_test_task/features/login/data/data_source/login_data_source_remote.dart';
import 'package:redrocket_test_task/features/login/data/repository/login_repository_implementation.dart';
import 'package:redrocket_test_task/features/login/domain/repository/login_repository.dart';
import 'package:redrocket_test_task/features/login/presentation/cubit/login_cubit.dart';

final getIt = GetIt.instance;

Future<void> setupDependencies() async {
  const secureStorage = FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
  );

  getIt.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSourceImpl(secureStorage),
  );

  getIt.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(),
  );

  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      remoteDataSource: getIt<AuthRemoteDataSource>(),
      localDataSource: getIt<AuthLocalDataSource>(),
    ),
  );

  getIt.registerLazySingleton<AuthCubit>(
    () => AuthCubit(getIt<AuthRepository>()),
  );

  getIt.registerLazySingleton<LoginDataSource>(() => LoginDataSourceRemote());

  getIt.registerLazySingleton<LoginRepository>(
    () => LoginRepositoryImplementation(
      loginDataSource: getIt<LoginDataSource>(),
    ),
  );

  getIt.registerFactory<LoginCubit>(
    () => LoginCubit(getIt<LoginRepository>(), getIt<AuthLocalDataSource>()),
  );
}
