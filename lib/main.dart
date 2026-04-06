import 'package:flutter/material.dart';
import 'package:space_app_task/planet_screen.dart';
import 'package:space_app_task/splash_screen.dart';
import 'explore_screen.dart';

void main() {
  runApp(const space());
}

class space extends StatelessWidget {
  const space({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        SplashScreen.routeName: (context) => SplashScreen(),
        ExploreScreen.routeName: (context) => ExploreScreen(),
        PlanetScreen.routeName: (context) => PlanetScreen(),
      },

      initialRoute: SplashScreen.routeName,
    );
  }
}
