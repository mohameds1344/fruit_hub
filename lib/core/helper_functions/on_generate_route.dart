import 'package:flutter/material.dart';
import 'package:fruit_hub/features/auth/presentation/views/login_view.dart';
import 'package:fruit_hub/features/auth/presentation/views/signup_view.dart';
import 'package:fruit_hub/features/best_selling_fruit.dart/presentation/views/best_selling_view.dart';
import 'package:fruit_hub/features/home/presentation/views/home_view.dart';
import 'package:fruit_hub/features/on_boarding/views/on_boarding_view.dart';
import 'package:fruit_hub/features/splash/views/splash_view.dart';

Route<dynamic> onGenerateRoute(RouteSettings settings) {
  switch (settings.name) {
    case SplashView.routeName:
      return MaterialPageRoute(builder: (context) => const SplashView());
    case LoginView.routeName:
      return fadeRoute(const LoginView(), settings);
    case OnBoardingView.routeName:
      return fadeRoute(const OnBoardingView(), settings);
    case SignupView.routeName:
      return MaterialPageRoute(builder: (constext) => const SignupView());
    case HomeView.routeName:
      return MaterialPageRoute(builder: (constext) => const HomeView());
    case BestSellingView.roueName:
      return MaterialPageRoute(builder: (constext) => const BestSellingView());  
    default:
      return MaterialPageRoute(builder: (context) => const Scaffold());
  }
}


Route<dynamic> fadeRoute(Widget page, RouteSettings settings) {
  return PageRouteBuilder(
    settings: settings,
    transitionDuration: const Duration(milliseconds: 500),
    pageBuilder: (context, animation, secondaryAnimation) => page,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return FadeTransition(opacity: animation, child: child);
    },
  );
}
