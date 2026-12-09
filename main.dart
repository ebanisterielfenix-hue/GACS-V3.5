
import 'package:flutter/material.dart';

void main() {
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
      ),
      home: const GACSHOME(),
    );
  }
}

class GACSHOME extends StatelessWidget {
  const GACSHOME({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GACS 3.5'),
      ),
      body: const Center(
        child: Text(
          'GLOBAL ARCHITECTURE & CONSTRUCTION SYSTEM',
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
