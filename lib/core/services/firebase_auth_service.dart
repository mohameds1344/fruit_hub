import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:fruit_hub/core/errors/exceptions.dart';
import 'package:google_sign_in/google_sign_in.dart';

class FirebaseAuthService {
  Future deleteUser() async {
    await FirebaseAuth.instance.currentUser!.delete();
  }

  Future<User> createUserWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);
      return credential.user!;
    } on FirebaseAuthException catch (e) {
      log(
        "Excpetion is FirebasAuthSetvice.createUserWithEmailAndPassword${e.toString()}and code is ${e.code}",
      );
      if (e.code == 'weak-password') {
        throw CustomException(message: 'الرقم السري ضعيف جدا');
      } else if (e.code == 'email-already-in-use') {
        throw CustomException(
          message: 'لقد قمت بالتسجيل مسبقا،الرجاء تسجيل الدخول',
        );
      } else if (e.code == 'network-request-failed') {
        throw CustomException(message: 'تاكد من الاتصال من الانترنت');
      } else {
        throw CustomException(
          message: 'لقد حدث خطأ ما، الرجاء المحاولة مرة اخرى',
        );
      }
    } catch (e) {
      log(
        "Excpetion is FirebasAuthSetvice.createUserWithEmailAndPassword${e.toString()}",
      );
      throw CustomException(
        message: 'لقد حدث خطأ ما، الرجاء المحاولة مرة اخرى',
      );
    }
  }

  Future<User> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return credential.user!;
    } on FirebaseAuthException catch (e) {
      log(
        "Excpetion is FirebasAuthSetvice.SignInWithEmailAndPassword${e.toString()}and code is ${e.code}",
      );
      if (e.code == 'user-not-found') {
        throw CustomException(
          message: 'البريد الالكتروني او الرقم السري غير صحيح',
        );
      } else if (e.code == 'wrong-password') {
        throw CustomException(
          message: 'البريد الالكتروني او الرقم السري غير صحيح',
        );
      } else if (e.code == 'network-request-failed') {
        throw CustomException(message: 'تاكد من الاتصال من الانترنت');
      } else {
        throw CustomException(
          message: 'لقد حدث خطأ ما، الرجاء المحاولة مرة اخرى',
        );
      }
    } catch (e) {
      log(
        "Excpetion is FirebasAuthSetvice.signInWithEmailAndPassword${e.toString()}",
      );
      throw CustomException(
        message: 'لقد حدث خطأ ما، الرجاء المحاولة مرة اخرى',
      );
    }
  }

  Future<User> signInWithGoogle() async {
    final GoogleSignInAccount googleUser = await GoogleSignIn.instance
        .authenticate();

    final GoogleSignInAuthentication googleAuth = googleUser.authentication;

    final credential = GoogleAuthProvider.credential(
      idToken: googleAuth.idToken,
    );

    return (await FirebaseAuth.instance.signInWithCredential(credential)).user!;
  }

  Future<User> signInWithFacebook() async {
    final LoginResult loginResult = await FacebookAuth.instance.login();

    if (loginResult.status != LoginStatus.success) {
      throw CustomException(message: 'تم إلغاء تسجيل الدخول أو فشل');
    }

    final OAuthCredential facebookAuthCredential =
        FacebookAuthProvider.credential(loginResult.accessToken!.tokenString);

    try {
      return (await FirebaseAuth.instance.signInWithCredential(
        facebookAuthCredential,
      )).user!;
    } on FirebaseAuthException catch (e) {
      log('signInWithFacebook: ${e.code}');
      if (e.code == 'account-exists-with-different-credential') {
        throw CustomException(
          message:
              'الإيميل مسجل قبل كده، سجل الدخول بالطريقة اللي استخدمتها أول مرة',
        );
      } else if (e.code == 'network-request-failed') {
        throw CustomException(message: 'تاكد من الاتصال من الانترنت');
      }
      throw CustomException(
        message: 'لقد حدث خطأ ما، الرجاء المحاولة مرة اخرى',
      );
    }
  }

  Future<User> signInWithApple() async {
    final appleProvider = AppleAuthProvider()
      ..addScope('email')
      ..addScope('name');

    final UserCredential credential = kIsWeb
        ? await FirebaseAuth.instance.signInWithPopup(appleProvider)
        : await FirebaseAuth.instance.signInWithProvider(appleProvider);

    return credential.user!;
  }

  bool isLoggedIn(){
    return FirebaseAuth.instance.currentUser != null ;
  }
}
