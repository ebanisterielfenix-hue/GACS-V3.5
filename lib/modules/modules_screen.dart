
import 'package:flutter/material.dart';

class ModulesScreen extends StatelessWidget {
  const ModulesScreen({super.key});

  static const List<_ModuleItem> modules = [
    _ModuleItem('Arquitectura', Icons.architecture, '/architecture'),
    _ModuleItem('Ingeniería civil', Icons.engineering, '/engineering'),
    _ModuleItem('Diseño y modelado 3D', Icons.view_in_ar, '/design3d'),
    _ModuleItem('Diseño multimedia', Icons.perm_media, '/multimedia'),
    _ModuleItem('Construcción', Icons.construction, null),
    _ModuleItem('Herramientas técnicas', Icons.build, null),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GACS 3.5 | MÓDULOS'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'CENTRO DE MÓDULOS',
            style: TextStyle(
              color: Colors.amber,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text('Selecciona el área de trabajo.'),
          const SizedBox(height: 16),
          for (final module in modules)
            Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                leading: Icon(
                  module.icon,
                  color: Colors.amber,
                  size: 32,
                ),
                title: Text(module.title),
                trailing: const Icon(
                  Icons.arrow_forward_ios,
                  size: 18,
                ),
                onTap: () {
                  if (module.route != null) {
                    Navigator.pushNamed(context, module.route!);
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          '${module.title}: próximamente.',
                        ),
                      ),
                    );
                  }
                },
              ),
            ),
        ],
      ),
    );
  }
}

class _ModuleItem {
  final String title;
  final IconData icon;
  final String? route;

  const _ModuleItem(this.title, this.icon, this.route);
}
