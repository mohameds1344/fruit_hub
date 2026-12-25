import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:fruit_hub/core/errors/exceptions.dart';
import 'package:fruit_hub/core/errors/failures.dart';
import 'package:fruit_hub/core/services/database_service.dart';
import 'package:fruit_hub/core/services/firebase_auth_service.dart';
import 'package:fruit_hub/core/utils/backend_endpoint.dart';
import 'package:fruit_hub/features/auth/data/models/user_model.dart';
import 'package:fruit_hub/features/auth/domain/auth_repo.dart';
import 'package:fruit_hub/features/auth/entites/user_entity.dart';

class AuthRepoImpl extends AuthRepo {
  final FirebaseAuthService firebaseAuthService;
  final DatabaseService databaseService;

  AuthRepoImpl({
    required this.databaseService,
    required this.firebaseAuthService,
  });
  @override
  Future<Either<Failures, UserEntity>> createUserWithEmailAndPassword(
    String email,
    String password,
    String name,
  ) async {
    try {
      var user = await firebaseAuthService.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      var userEntity = UserModel.fromFirebaseUser(user);
      await addUserData(user: userEntity);
      return right(userEntity);
    } on CustomExcepation catch (e) {
      return left(ServerFailure(e.message));
    } catch (e) {
      log(
        'Excepation is AuthRepoImpl createUserAndWithEmailAndPassword: ${e.toString()}',
      );
      return left(ServerFailure('لقد حدث خطأ ما، الرجاء المحاولة مرة اخرى'));
    }
  }

  @override
  Future<Either<Failures, UserEntity>> signInWithEmailAndPassword(
    String email,
    String password,
  ) async {
    try {
      var user = await firebaseAuthService.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return right(UserModel.fromFirebaseUser(user));
    } on CustomExcepation catch (e) {
      return left(ServerFailure(e.message));
    } catch (e) {
      log(
        'Excepation is AuthRepoImpl signInWithEmailAndPassword: ${e.toString()}',
      );
      return left(ServerFailure('لقد حدث خطأ ما، الرجاء المحاولة مرة اخرى'));
    }
  }

  @override
  Future<Either<Failures, UserEntity>> siginWithGoogle() async {
    try {
      var user = await firebaseAuthService.signInWithGoogle();
      return right(UserModel.fromFirebaseUser(user));
    } catch (e) {
      log('Excepation is AuthRepoImpl signInWithGoogle: ${e.toString()}');
      return left(ServerFailure('لقد حدث خطأ ما، الرجاء المحاولة مرة اخرى'));
    }
  }

  @override
  Future<Either<Failures, UserEntity>> siginWithFacebook() async {
    try {
      var user = await firebaseAuthService.signInWithFacebook();
      return right(UserModel.fromFirebaseUser(user));
    } catch (e) {
      log('Excepation is AuthRepoImpl signInWithFacebook: ${e.toString()}');
      return left(ServerFailure('لقد حدث خطأ ما، الرجاء المحاولة مرة اخرى'));
    }
  }

  @override
  Future<Either<Failures, UserEntity>> siginWithApple() async {
    try {
      var user = await firebaseAuthService.signInWithApple();
      return right(UserModel.fromFirebaseUser(user));
    } catch (e) {
      log('Excepation is AuthRepoImpl signInWithFacebook: ${e.toString()}');
      return left(ServerFailure('لقد حدث خطأ ما، الرجاء المحاولة مرة اخرى'));
    }
  }

  @override
  Future addUserData({required UserEntity user}) async {
    await databaseService.addData(
      path: BackendEndpoint.addUserData,
      data: user.toMap(),
    );
  }
}
