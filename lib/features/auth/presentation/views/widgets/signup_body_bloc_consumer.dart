import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruit_hub/core/helper_functions/build_show_message.dart';
import 'package:fruit_hub/core/widgets/custom_Progress_hub.dart';
import 'package:fruit_hub/features/auth/presentation/cubits/singup_cubit/signup_cubit.dart';
import 'package:fruit_hub/features/auth/presentation/views/widgets/signup_view_body.dart';

class SignupBodyBlocConsumer extends StatelessWidget {
  const SignupBodyBlocConsumer({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SignUpCubit, SignUpState>(
      listener: (context, state) {
        if (state is SignUpSuccess) {
          showSuccessMessage(context, 'تم انشاء حسابك بنجاح');
          Navigator.pop(context);
        }
        if (state is SignUpFailure) {
          showErrorMessage(context, state.message);
        }
      },
      builder: (context, state) {
        return CustomProgressHud(
          isLoadin: state is SignUpLoading ? true : false,
          child: SignupViewBody(isChecked: true),
        );
      },
    );
  }
}
