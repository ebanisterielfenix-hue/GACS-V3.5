
import 'package:flutter/material.dart';

import 'modules/modules_screen.dart';
import 'screens/home_screen.dart';
import 'screens/modules_screen.dart';

import 'architecture/architecture_screen.dart';
import 'engineering/engineering_screen.dart';
import 'design3d/design3d_screen.dart';
import 'multimedia/multimedia_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const GACSApp());
}

class GACSApp extends StatelessWidget {
  const GACSApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GACS 3.5',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.amber,
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF101010),
      ),
      home: const SplashScreen(),
      routes: {
        '/home': (context) => const HomeScreen(),
        '/modules': (context) => const ModulesScreen(),
        '/architecture': (context) => const ArchitectureScreen(),
        '/engineering': (context) => const EngineeringScreen(),
        '/design3d': (context) => const Design3DScreen(),
        '/multimedia': (context) => const MultimediaScreen(),
      },
    );
  }
}
