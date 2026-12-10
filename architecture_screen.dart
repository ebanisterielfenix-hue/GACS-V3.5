import 'package:flutter/material.dart';

class ArchitectureScreen extends StatelessWidget {
  const ArchitectureScreen({super.key});

  static const _tools = <({String name, IconData icon})>[
    (name: 'Diseño arquitectónico', icon: Icons.architecture),
    (name: 'Planos 2D', icon: Icons.grid_on),
    (name: 'Modelado 3D', icon: Icons.view_in_ar),
    (name: 'Distribución de espacios', icon: Icons.home_work),
    (name: 'Planos constructivos', icon: Icons.foundation),
    (name: 'Cálculo de áreas', icon: Icons.square_foot),
    (name: 'Renders arquitectónicos', icon: Icons.image),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GACS | ARQUITECTURA'),
        centerTitle: true,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final columns = constraints.maxWidth >= 900
              ? 3
              : constraints.maxWidth >= 600
                  ? 2
                  : 1;
          return GridView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: _tools.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: columns,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: columns == 1 ? 3.2 : 2.2,
            ),
            itemBuilder: (context, index) {
              final tool = _tools[index];
              return Card(
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () => _showPending(context, tool.name),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        Icon(tool.icon, color: Colors.amber, size: 30),
                        const SizedBox(width: 12),
                        Expanded(child: Text(tool.name)),
                        const Icon(Icons.arrow_forward_ios, size: 16),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  void _showPending(BuildContext context, String name) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text('$name: herramienta en desarrollo.')));
  }
}
