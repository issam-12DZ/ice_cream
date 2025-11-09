import 'package:flutter/material.dart';
import 'views/onboarding/welcome_screen.dart';

class IceCreamWorldApp extends StatelessWidget {
  const IceCreamWorldApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'عالم آيس كريم السحري',
      theme: ThemeData(
        primarySwatch: Colors.pink,
        fontFamily: 'Cairo',
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const WelcomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}