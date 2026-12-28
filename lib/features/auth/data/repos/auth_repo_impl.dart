import 'dart:convert';
import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:fruit_hub/constants.dart';
import 'package:fruit_hub/core/errors/exceptions.dart';
import 'package:fruit_hub/core/errors/failures.dart';
import 'package:fruit_hub/core/services/database_service.dart';
import 'package:fruit_hub/core/services/firebase_auth_service.dart';
import 'package:fruit_hub/core/services/shared_preferences_singleton.dart';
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
    User? user;
    try {
      user = await firebaseAuthService.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      var userEntity = UserEntity(name: name, email: email, uId: user.uid);
      await addUserData(user: userEntity);
      return right(userEntity);
    } on CustomException catch (e) {
      await deleteUser(user);
      return left(ServerFailure(e.message));
    } catch (e) {
      await deleteUser(user);
      log(
        'Exception is AuthRepoImpl createUserAndWithEmailAndPassword: ${e.toString()}',
      );
      return left(ServerFailure('لقد حدث خطأ ما، الرجاء المحاولة مرة اخرى'));
    }
  }

  Future<void> deleteUser(User? user) async {
    if (user != null) {
      await firebaseAuthService.deleteUser();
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
      var userEntity = await getUserData(documentId: user.uid);
      await saveUserData(user: userEntity);
      return right(userEntity);
    } on CustomException catch (e) {
      return left(ServerFailure(e.message));
    } catch (e) {
      log(
        'Exception is AuthRepoImpl signInWithEmailAndPassword: ${e.toString()}',
      );
      return left(ServerFailure('لقد حدث خطأ ما، الرجاء المحاولة مرة اخرى'));
    }
  }

  @override
  Future<Either<Failures, UserEntity>> signinWithGoogle() async {
    try {
      var user = await firebaseAuthService.signInWithGoogle();
      var userEntity = UserModel.fromFirebaseUser(user);
      var isUserExist = await databaseService.checkDataExists(
        path: BackendEndpoint.isUserExist,
        documentId: user.uid,
      );
      if (isUserExist) {
        return right(await getUserData(documentId: user.uid));
      } else {
        await addUserData(user: userEntity);
      }
      return right(userEntity);
    } catch (e) {
      log('Exception is AuthRepoImpl signInWithGoogle: ${e.toString()}');
      return left(ServerFailure('لقد حدث خطأ ما، الرجاء المحاولة مرة اخرى'));
    }
  }

  @override
  Future<Either<Failures, UserEntity>> signinWithFacebook() async {
    try {
      var user = await firebaseAuthService.signInWithFacebook();
      var userEntity = UserModel.fromFirebaseUser(user);
      var isUserExist = await databaseService.checkDataExists(
        path: BackendEndpoint.isUserExist,
        documentId: user.uid,
      );
      if (isUserExist) {
        return right(await getUserData(documentId: user.uid));
      } else {
        await addUserData(user: userEntity);
      }
      return right(userEntity);
    } catch (e) {
      log('Exception is AuthRepoImpl signInWithFacebook: ${e.toString()}');
      return left(ServerFailure('لقد حدث خطأ ما، الرجاء المحاولة مرة اخرى'));
    }
  }

  @override
  Future<Either<Failures, UserEntity>> signinWithApple() async {
    try {
      var user = await firebaseAuthService.signInWithApple();
      var userEntity = UserModel.fromFirebaseUser(user);
      var isUserExist = await databaseService.checkDataExists(
        path: BackendEndpoint.isUserExist,
        documentId: user.uid,
      );
      if (isUserExist) {
        return right(await getUserData(documentId: user.uid));
      } else {
        await addUserData(user: userEntity);
      }
      return right(userEntity);
    } catch (e) {
      log('Exception is AuthRepoImpl signInWithFacebook: ${e.toString()}');
      return left(ServerFailure('لقد حدث خطأ ما، الرجاء المحاولة مرة اخرى'));
    }
  }

  @override
  Future addUserData({required UserEntity user}) async {
    await databaseService.addData(
      path: BackendEndpoint.addUserData,
      data: UserModel.fromEnitiy(user).toMap(),
      documentId: user.uId,
    );
  }

  @override
  Future<UserEntity> getUserData({required String documentId}) async {
    var userData = await databaseService.getData(
      path: BackendEndpoint.getUserData,
      uId: documentId,
    );

    return UserModel.fromJson(userData);
  }

  @override
  Future saveUserData({required UserEntity user}) async {
    var jsonData = jsonEncode(UserModel.fromEnitiy(user).toMap());
    await Prefs.setString(KUserData, jsonData);
  }
}
