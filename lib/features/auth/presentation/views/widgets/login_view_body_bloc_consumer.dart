import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruit_hub/core/helper_functions/build_error_bar.dart';
import 'package:fruit_hub/core/widgets/custom_Progress_hub.dart';
import 'package:fruit_hub/features/auth/presentation/cubits/Login_cubit/login_cubit.dart';
import 'package:fruit_hub/features/auth/presentation/views/widgets/login_view_body.dart';

class LoginVewBodyBlocConsumer extends StatelessWidget {
  const LoginVewBodyBlocConsumer({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LoginCubit, LoginState>(
      listener: (context, state) {
        if (state is LoginSuccess) {
          BuildErrorBar(context, 'تم تسجيل الدخول بنجاح');
        }
        if (state is LoginFailure) {
          BuildErrorBar(context, state.message);
        }
      },
      builder: (context, state) {
        return CustomProgressHud(
          isLoadin: state is LoginLoading ? true : false,
          child: LoginViewBody(),
        );
      },
    );
  }
}
