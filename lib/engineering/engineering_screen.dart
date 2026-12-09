
import 'package:flutter/material.dart';

class EngineeringScreen extends StatelessWidget {
  const EngineeringScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final modules = [
      'Ingeniería estructural',
      'Mecánica de suelos',
      'Cálculo de materiales',
      'Diseño de cimentaciones',
      'Instalaciones hidráulicas',
      'Instalaciones eléctricas',
      'Presupuestos de obra',
      'Análisis de estructuras',
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('GACS | INGENIERÍA'),
        centerTitle: true,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.2,
        ),
        itemCount: modules.length,
        itemBuilder: (context, index) {
          return Card(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Text(
                  modules[index],
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
