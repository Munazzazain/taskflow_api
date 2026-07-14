import 'package:flutter/material.dart';
import 'package:taskflow_api/models/user.dart';
import 'package:taskflow_api/screens/home/home_screen.dart';
import 'package:taskflow_api/screens/splash/splash_screen.dart';
import 'package:taskflow_api/screens/user_details/user_details_screen.dart';

class AppRouter {
  static const String splashRoute = '/';
  static const String homeRoute = '/home';
  static const String userDetailsRoute = '/userDetails';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splashRoute:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case homeRoute:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      case userDetailsRoute:
        final user = settings.arguments as User;
        return MaterialPageRoute(builder: (_) => UserDetailsScreen(user: user));
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
        );
    }
  }
}
