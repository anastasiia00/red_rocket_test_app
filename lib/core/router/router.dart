import 'package:auto_route/auto_route.dart';
import 'package:redrocket_test_task/core/di/injection.dart';
import 'package:redrocket_test_task/core/cubit/auth_cubit.dart';
import 'package:redrocket_test_task/core/router/auth_guard.dart';
import 'package:redrocket_test_task/core/router/router.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'View,Route')
class AppRouter extends RootStackRouter {
  @override
  final List<AutoRoute> routes = [
    AutoRoute(path: '/', page: SplashScreen.page, initial: true),
    CupertinoRoute(path: '/login', page: LoginScreen.page),
    CupertinoRoute(
      path: '/main',
      page: MainScreen.page,
      guards: [AuthGuard(getIt<AuthCubit>())],
    ),
  ];
}
