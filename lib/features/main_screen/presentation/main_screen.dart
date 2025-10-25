import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:redrocket_test_task/core/cubit/auth_cubit.dart';
import 'package:redrocket_test_task/core/di/injection.dart';
import 'package:redrocket_test_task/core/router/router.gr.dart';
import 'package:redrocket_test_task/core/theme/app_colors.dart';
import 'package:redrocket_test_task/shared/widgets/filled_button_widget.dart';

@RoutePage()
class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  void _handleLogout(BuildContext context) async {
    final authCubit = getIt<AuthCubit>();
    await authCubit.logout();

    if (context.mounted) {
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
        appBar: AppBar(
          backgroundColor: AppColors.primary,
          title: const Text('Home', style: TextStyle(color: Colors.white)),
          centerTitle: true,
        ),
        body: BlocBuilder<AuthCubit, AuthState>(
          builder: (context, state) {
            return Padding(
              padding: EdgeInsets.all(24.r),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      'assets/red_rocket_white_logo.png',
                      width: 120.r,
                    ),
                    40.verticalSpace,
                    Text(
                      'Welcome, ${state.username ?? 'User'}!',
                      style: TextStyle(
                        fontSize: 28.r,
                        fontWeight: FontWeight.bold,
                        color: AppColors.black,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    16.verticalSpace,
                    Text(
                      state.email ?? '',
                      style: TextStyle(fontSize: 16.r, color: AppColors.border),
                    ),
                    60.verticalSpace,
                    FilledButtonWidget(
                      text: state.isLoading ? 'Logging out...' : 'Logout',
                      onPressed: state.isLoading
                          ? null
                          : () => _handleLogout(context),
                      backgroundColor: state.isLoading
                          ? AppColors.border
                          : AppColors.primary,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
