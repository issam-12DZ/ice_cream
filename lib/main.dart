import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'services/audio_service.dart';
import 'services/storage_service.dart';
import 'services/animation_service.dart';
import 'controllers/audio_controller.dart';
import 'controllers/game_controller.dart';
import 'views/onboarding/welcome_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        Provider(create: (_) => StorageService()),
        ChangeNotifierProvider(create: (_) => AudioService()), // Changed this line
        Provider(create: (_) => AnimationService()),
        ChangeNotifierProvider(
          create: (context) => GameController(context.read<StorageService>()),
        ),
        ChangeNotifierProvider(
          create: (context) => AudioController(context.read<AudioService>()),
        ),
      ],
      child: const IceCreamWorldApp(),
    ),
  );
}

class IceCreamWorldApp extends StatelessWidget {
  const IceCreamWorldApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'عالم آيس كريم السحري',
      theme: ThemeData(
        primarySwatch: Colors.pink,
        fontFamily: 'Cairo', // Police Cairo
        visualDensity: VisualDensity.adaptivePlatformDensity,
        textTheme: const TextTheme(
          headlineLarge: TextStyle(fontFamily: 'Cairo'),
          bodyLarge: TextStyle(fontFamily: 'Cairo'),
          bodyMedium: TextStyle(fontFamily: 'Cairo'),
        ),
      ),
      home: const WelcomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}