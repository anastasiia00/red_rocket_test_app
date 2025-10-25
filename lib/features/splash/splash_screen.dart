import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:redrocket_test_task/core/cubit/auth_cubit.dart';
import 'package:redrocket_test_task/core/di/injection.dart';
import 'package:redrocket_test_task/core/router/router.gr.dart';
import 'package:redrocket_test_task/core/theme/app_colors.dart';

@RoutePage()
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _checkAuthAndNavigate();
  }

  Future<void> _checkAuthAndNavigate() async {
    final authCubit = getIt<AuthCubit>();

    await Future.delayed(const Duration(seconds: 1));

    if (!mounted) return;

    if (authCubit.state.isAuthenticated) {
      AutoRouter.of(context).replace(const MainScreen());
    } else {
      AutoRouter.of(context).replace(const LoginScreen());
    }
  }

  @override
  Widget build(BuildContext context) {
    final authCubit = getIt<AuthCubit>();

    return BlocProvider.value(
      value: authCubit,
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset('assets/redrocket_logo.png', width: 200.r),
              40.verticalSpace,
              CircularProgressIndicator(color: AppColors.primary),
            ],
          ),
        ),
      ),
    );
  }
}
