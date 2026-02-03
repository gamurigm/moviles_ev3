import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'routes/app_routes.dart';
import 'screens/home_screen.dart';
import 'features/travel_cost/view/travel_cost_screen.dart';
import 'features/palindrome/view/palindrome_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Evaluación Parcial 3',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.getTheme(),
      initialRoute: AppRoutes.home,
      routes: {
        AppRoutes.home: (context) => const HomeScreen(),
        AppRoutes.travelCost: (context) => const TravelCostScreen(),
        AppRoutes.palindrome: (context) => const PalindromeScreen(),
      },
    );
  }
}
