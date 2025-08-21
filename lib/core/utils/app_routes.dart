import 'package:flutter/material.dart';

import '../../presentation/screens/cart_screen.dart';
import '../../presentation/screens/home_screen.dart';
import '../../presentation/screens/sign_in_screen.dart';
import '../../presentation/screens/sign_up_screen.dart';
import '../../presentation/screens/welcome_screen.dart';

class FadePageRoute<T> extends PageRouteBuilder<T> {
  final Widget page;
  
  FadePageRoute({required this.page})
      : super(
          pageBuilder: (context, animation, secondaryAnimation) => page,
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(
              opacity: animation,
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 350),
        );
}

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
      
  static Route<dynamic> generateRoute(RouteSettings settings) {
    final args = settings.arguments as Map<String, dynamic>?;
    final animate = args != null && args['animate'] == true;
    
    Widget page;
    switch (settings.name) {
      case welcome:
        page = const WelcomeScreen();
        break;
      case signIn:
        page = const SignInScreen();
        break;
      case signUp:
        page = const SignUpScreen();
        break;
      case home:
        page = const HomeScreen();
        break;
      case cart:
        page = const CartScreen();
        break;
      default:
        page = const WelcomeScreen();
    }
    
    if (animate) {
      return FadePageRoute(page: page);
    } else {
      return MaterialPageRoute(builder: (_) => page);
    }
  }
}