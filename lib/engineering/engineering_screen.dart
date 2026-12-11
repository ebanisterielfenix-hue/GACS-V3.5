
import 'package:flutter/material.dart';

class EngineeringScreen extends StatelessWidget {
  const EngineeringScreen({super.key});

  static const List<_EngineeringTool> tools = [
    _EngineeringTool(
      'Ingeniería estructural',
      Icons.account_tree,
    ),
    _EngineeringTool(
      'Mecánica de suelos',
      Icons.terrain,
    ),
    _EngineeringTool(
      'Cálculo de materiales',
      Icons.calculate,
    ),
    _EngineeringTool(
      'Diseño de cimentaciones',
      Icons.foundation,
    ),
    _EngineeringTool(
      'Instalaciones hidráulicas',
      Icons.water_drop,
    ),
    _EngineeringTool(
      'Instalaciones eléctricas',
      Icons.electrical_services,
    ),
    _EngineeringTool(
      'Presupuestos de obra',
      Icons.request_quote,
    ),
    _EngineeringTool(
      'Análisis de estructuras',
      Icons.analytics,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GACS | INGENIERÍA CIVIL'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Icon(
            Icons.engineering,
            color: Colors.amber,
            size: 65,
          ),
          const Text(
            'MÓDULO DE INGENIERÍA CIVIL',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.amber,
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          const SizedBox(height: 20),

          for (final tool in tools)
            Card(
              color: const Color(0xFF202020),
              child: ListTile(
                leading: Icon(
                  tool.icon,
                  color: Colors.amber,
                ),
                title: Text(tool.title),
                trailing: const Icon(
                  Icons.arrow_forward_ios,
                  color: Colors.amber,
                  size: 16,
                ),
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        '${tool.title}: herramienta en desarrollo.',
                      ),
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}

class _EngineeringTool {
  final String title;
  final IconData icon;

  const _EngineeringTool(this.title, this.icon);
}
