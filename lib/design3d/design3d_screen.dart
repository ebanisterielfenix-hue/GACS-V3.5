
import 'package:flutter/material.dart';

class Design3DScreen extends StatelessWidget {
  const Design3DScreen({super.key});

  static const List<_DesignTool> tools = [
    _DesignTool('Modelado 3D', Icons.view_in_ar),
    _DesignTool('Diseño de interiores', Icons.chair),
    _DesignTool('Diseño de exteriores', Icons.landscape),
    _DesignTool('Render arquitectónico', Icons.image),
    _DesignTool('Modelado de estructuras', Icons.account_tree),
    _DesignTool('Diseño de mobiliario', Icons.weekend),
    _DesignTool('Visualización de proyectos', Icons.threed_rotation),
    _DesignTool('Exportación de modelos', Icons.file_download),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GACS | DISEÑO 3D'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Icon(
            Icons.view_in_ar,
            color: Colors.amber,
            size: 65,
          ),
          const Text(
            'DISEÑO Y MODELADO 3D',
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

class _DesignTool {
  final String title;
  final IconData icon;

  const _DesignTool(this.title, this.icon);
}
