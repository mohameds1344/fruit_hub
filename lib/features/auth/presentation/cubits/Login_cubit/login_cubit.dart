import 'package:bloc/bloc.dart';
import 'package:fruit_hub/features/auth/domain/auth_repo.dart';
import 'package:fruit_hub/features/auth/entites/user_entity.dart';
import 'package:meta/meta.dart';

part 'Login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit(this.authRepo) : super(LoginInitial());

  final AuthRepo authRepo;

  Future<void> singInWithEmailAndPassword(String email, String password) async {
    emit(LoginLoading());
    final result = await authRepo.signInWithEmailAndPassword(email, password);
    result.fold(
      (failure) => emit(LoginFailure(message: failure.message)),
      (userEntity) => emit(LoginSuccess(userEntity: userEntity)),
    );
  }

  Future<void> siginWithGoogle() async {
    emit(LoginLoading());
    var result = await authRepo.siginWithGoogle();
    result.fold(
      (failure) => emit(LoginFailure(message: failure.message)),
      (userEntity) => emit(LoginSuccess(userEntity: userEntity)),
    );
  }

  Future<void> signinWithFacebook() async {
    emit(LoginLoading());
    var result = await authRepo.siginWithFacebook();
    result.fold(
      (failure) => emit(LoginFailure(message: failure.message)),
      (userEntity) => emit(LoginSuccess(userEntity: userEntity)),
    );
  }

   Future<void> signinWithApple() async {
    emit(LoginLoading());
    var result = await authRepo.siginWithApple();
    result.fold(
      (failure) => emit(LoginFailure(message: failure.message)),
      (userEntity) => emit(LoginSuccess(userEntity: userEntity)),
    );
  }
}
