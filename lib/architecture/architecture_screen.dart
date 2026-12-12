
import 'package:flutter/material_ui/material_ui.dart';

class ArchitectureScreen extends StatelessWidget {
  const ArchitectureScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GACS | ARQUITECTURA'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'MÓDULO DE ARQUITECTURA',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          _module('Diseño arquitectónico',
              Icons.architecture),
          _module('Planos 2D',
              Icons.grid_on),
          _module('Modelado 3D',
              Icons.view_in_ar),
          _module('Distribución de espacios',
              Icons.home_work),
          _module('Planos constructivos',
              Icons.foundation),
          _module('Cálculo de áreas',
              Icons.square_foot),
          _module('Renders arquitectónicos',
              Icons.image),
        ],
      ),
    );
  }

  Widget _module(String name, IconData icon) {
    return Card(
      child: ListTile(
        leading: Icon(icon, color: Colors.amber),
        title: Text(name),
        trailing: const Icon(Icons.arrow_forward_ios),
      ),
    );
  }
}
