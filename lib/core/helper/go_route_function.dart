import 'package:flutter/material.dart';
import 'package:market_hub/features/auth/presentation/views/login_view.dart';
import 'package:market_hub/features/auth/presentation/views/register_view.dart';
import 'package:market_hub/features/cart/presentation/views/cart_view.dart';
import 'package:market_hub/features/home/presentation/views/home_view.dart';
import 'package:market_hub/features/on_boarding/presentation/views/on_boarding_view.dart';
import 'package:market_hub/features/settings/presentation/views/setting_view.dart';
import 'package:market_hub/features/splash/presentation/views/splash_View.dart';

Route<dynamic> onGenerateRoute(RouteSettings settings){

  switch(settings.name){
    case SplashView.routName:
      return MaterialPageRoute(builder: (context)=> const SplashView());
    case OnBoardingView.routName:
      return MaterialPageRoute(builder: (context)=> const OnBoardingView());
    case RegisterView.routeName:
      return MaterialPageRoute(builder: (context)=> const RegisterView());
    case LoginView.routeName:
      return MaterialPageRoute(builder: (context)=> const LoginView());
    case SettingView.routeName:
      return MaterialPageRoute(builder: (context)=> const SettingView());
    case HomeView.routeName:
      return MaterialPageRoute(builder: (context)=> const HomeView());
    case CartView.routeName:
      return MaterialPageRoute(builder: (context)=> const CartView());
    default:
      return MaterialPageRoute(builder: (context)=> const Scaffold(
        body: Text("DE"),
      ));
  }
}
