
import 'package:flutter/material.dart';
import 'package:thakker_housing/screens/AddSellerScreen.dart';
import 'package:thakker_housing/screens/DashboardScreen.dart';
import 'package:thakker_housing/screens/LocationScreen.dart';
import 'package:thakker_housing/screens/MainTabScreen.dart';
import 'package:thakker_housing/screens/Residentail/ResidentailSellerScreen.dart';
import 'package:thakker_housing/screens/login_screen.dart';
import 'package:thakker_housing/screens/splash_screen.dart';

class Routers {
  // Create a static method to configure the router
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case SplashScreen.route:
        return MaterialPageRoute(
          builder: (_) => SplashScreen(),
        );
 case LoginScreen.route:
        return MaterialPageRoute(
          builder: (_) => LoginScreen(),
        );
 case DashboardScreen.route:
        return MaterialPageRoute(
          builder: (_) => DashboardScreen(),
        );

       case MainTabScreen.route:
        return MaterialPageRoute(
          builder: (_) => MainTabScreen(),
        );
 case LocationScreen.route:
        return MaterialPageRoute(
          builder: (_) => LocationScreen(),
        );
        case ResidentailSellerScreen.route:
        return MaterialPageRoute(
          builder: (_) => ResidentailSellerScreen(),
        );
        case AddsellerScreen.route:
  final args = settings.arguments as Map<String, dynamic>?; // use dynamic

  return MaterialPageRoute(
    builder: (_) => AddsellerScreen(
      title: args?['title'] ?? '',
      LabelTitle: args?['LabelTitle'] ?? '',
      isEdit: args?['isEdit'] == true || args?['isEdit'] == 'true', 
      id: args?['id'] ?? '',
    ),
  );

      default:
        return MaterialPageRoute(builder: (_) => SplashScreen());
    }
  }

}
