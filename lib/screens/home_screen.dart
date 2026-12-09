
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GACS 3.5'),
        centerTitle: true,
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
