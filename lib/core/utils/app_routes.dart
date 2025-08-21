import 'package:flutter/material.dart';

import '../../presentation/screens/cart_screen.dart';
import '../../presentation/screens/home_screen.dart';
import '../../presentation/screens/sign_in_screen.dart';
import '../../presentation/screens/sign_up_screen.dart';
import '../../presentation/screens/welcome_screen.dart';

class AppRoutes {
  static const String welcome = '/';
  static const String signIn = '/sign-in';
  static const String signUp = '/sign-up';
  static const String home = '/home';
  static const String cart = '/cart';

  static Map<String, WidgetBuilder> get routes => {
        welcome: (context) => const WelcomeScreen(),
        signIn: (context) => const SignInScreen(),
        signUp: (context) => const SignUpScreen(),
        home: (context) => const HomeScreen(),
        cart: (context) => const CartScreen(),
      };
}