import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:redrocket_test_task/core/cubit/auth_cubit.dart';
import 'package:redrocket_test_task/core/di/injection.dart';
import 'package:redrocket_test_task/core/router/router.gr.dart';
import 'package:redrocket_test_task/core/theme/app_colors.dart';
import 'package:redrocket_test_task/features/login/presentation/cubit/login_cubit.dart';
import 'package:redrocket_test_task/shared/widgets/input_widget.dart';
import 'package:redrocket_test_task/shared/widgets/filled_button_widget.dart';

@RoutePage()
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  late final LoginCubit _loginCubit;

  @override
  void initState() {
    super.initState();
    _loginCubit = getIt<LoginCubit>();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _loginCubit.close();
    super.dispose();
  }

  void _handleLogin() async {
    final success = await _loginCubit.login();

    if (!mounted) return;

    if (success) {
      final authCubit = getIt<AuthCubit>();
      await authCubit.checkAuthStatus();

      if (!mounted) return;

      if (authCubit.state.isAuthenticated) {
        AutoRouter.of(context).replace(const MainScreen());
      }
    } else {
      final error = _loginCubit.state.errorMessage ?? 'Login failed';
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error), backgroundColor: Colors.red),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => _loginCubit,
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.r),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                62.verticalSpace,
                Image.asset('assets/redrocket_logo.png', width: 280.r),
                Text(
                  'Login'.toUpperCase(),
                  style: TextStyle(
                    fontSize: 52.r,
                    fontWeight: FontWeight.bold,
                    color: AppColors.black,
                  ),
                ),
                36.verticalSpace,
                BlocBuilder<LoginCubit, LoginState>(
                  builder: (context, state) {
                    return Column(
                      children: [
                        CustomInputField(
                          labelText: 'Email',
                          controller: _emailController,
                          onChanged: (value) =>
                              _loginCubit.updateEmail(value ?? ''),
                        ),
                        14.verticalSpace,
                        CustomInputField(
                          labelText: 'Password',
                          obscureText: true,
                          controller: _passwordController,
                          onChanged: (value) =>
                              _loginCubit.updatePassword(value ?? ''),
                        ),
                        if (state.isError && state.errorMessage != null) ...[
                          16.verticalSpace,
                          Text(
                            state.errorMessage!,
                            style: TextStyle(color: Colors.red, fontSize: 14.r),
                          ),
                        ],
                        52.verticalSpace,
                        FilledButtonWidget(
                          text: state.isLoading ? 'Loading...' : 'Login',
                          onPressed: state.isFormValid && !state.isLoading
                              ? _handleLogin
                              : null,
                          backgroundColor: state.isFormValid && !state.isLoading
                              ? AppColors.primary
                              : AppColors.border,
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
