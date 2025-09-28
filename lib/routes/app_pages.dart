import 'package:flutter/material.dart';
import 'package:realestateproject/routes/routes.dart';
import 'package:realestateproject/screens/home_page/detail_screen.dart';
import 'package:realestateproject/screens/home_page/home_screen.dart';
import 'package:realestateproject/screens/home_page/wishlist_screen.dart';
import 'package:realestateproject/screens/login/login_screen.dart';
import 'package:realestateproject/screens/login/signup_screen.dart';

class AppPages {
  static Map<String, WidgetBuilder> routes = {
    Routes.signup: (context) => SignupScreen(),
    Routes.login: (context) => LoginScreen(),
    Routes.home: (context) => HomeScreen(),
    Routes.detail: (context) => DetailScreen(),
    Routes.wishlist: (context) => WishListScreen(),
  };
}
