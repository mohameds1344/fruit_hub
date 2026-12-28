import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruit_hub/core/helper_functions/build_show_message.dart';
import 'package:fruit_hub/core/widgets/custom_Progress_hub.dart';
import 'package:fruit_hub/features/auth/presentation/cubits/Login_cubit/login_cubit.dart';
import 'package:fruit_hub/features/auth/presentation/views/widgets/login_view_body.dart';
import 'package:fruit_hub/features/home/presentation/views/home_view.dart';

class LoginVewBodyBlocConsumer extends StatelessWidget {
  const LoginVewBodyBlocConsumer({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LoginCubit, LoginState>(
      listener: (context, state) {
        if (state is LoginSuccess) {
          showSuccessMessage(context, 'تم تسجيل الدخول بنجاح');
          Navigator.pushNamedAndRemoveUntil(context, HomeView.routeName,(route)=>false);
        }
        if (state is LoginFailure) {
          showErrorMessage(context, state.message);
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
