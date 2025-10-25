import 'package:auto_route/auto_route.dart';
import 'package:redrocket_test_task/core/cubit/auth_cubit.dart';
import 'package:redrocket_test_task/core/router/router.gr.dart';

class AuthGuard extends AutoRouteGuard {
  final AuthCubit authCubit;

  AuthGuard(this.authCubit);

  @override
  void onNavigation(NavigationResolver resolver, StackRouter router) {
    if (authCubit.state.isAuthenticated) {
      resolver.next();
    } else {
      router.push(const LoginScreen());
    }
  }
}
