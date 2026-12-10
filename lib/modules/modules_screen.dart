
import 'package;flutter/material.dart';

class ModulesScreen extends StatelessWidget {
  const ModulesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final modules = [
      ('Arquitectura', Icons.architecture),
      ('Ingeniería civil', Icons.engineering),
      ('Diseño y modelado 3D', Icons.view_in_ar),
      ('Construcción', Icons.construction),
      ('Diseño multimedia', Icons.perm_media),
      ('Herramientas técnicas', Icons.build),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('GACS 3.5 - Módulos'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: modules.length,
        itemBuilder: (context, index) {
          final module = modules[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: Icon(
                module.$2,
                color: Colors.amber,
                size: 32,
              ),
              title: Text(module.$1),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      '${module.$1}: módulo seleccionado',
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
