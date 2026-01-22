import 'package:flutter/material.dart';
import '../screens/home/home_screen.dart';
import '../screens/sedari/sedari_screen.dart';
import '../screens/gabarit/gabarit_screen.dart';
import '../screens/matelas/matelas_screen.dart';

/// App Routes - Centralized routing configuration
/// Defines all named routes and navigation logic
class AppRoutes {
  // Route Names
  static const String home = '/';
  static const String sedari = '/sedari';
  static const String gabarit = '/gabarit';
  static const String matelas = '/matelas';

  // Route Generator
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return _buildRoute(const HomeScreen());
      case sedari:
        return _buildRoute(const SedariScreen());
      case gabarit:
        return _buildRoute(const GabaritScreen());
      case matelas:
        return _buildRoute(const MatelasScreen());
      default:
        return _buildRoute(
          const Scaffold(body: Center(child: Text('Route not found'))),
        );
    }
  }

  // Helper to build MaterialPageRoute with consistent transition
  static MaterialPageRoute _buildRoute(Widget page) {
    return MaterialPageRoute(builder: (_) => page);
  }
}
