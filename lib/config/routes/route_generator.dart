import 'package:flutter/material.dart';

class RouteGenerator {
  static Route<dynamic>? getRoute(RouteSettings routeSettings) {
   // final args = routeSettings.arguments;
    switch (routeSettings.name) {
      // case AppRoutes.homeScreen:
      //   return MaterialPageRoute(
      //     builder: (_) => const HomeScreen(),
      //   );
      default:
        return null;
    }
  }
}
