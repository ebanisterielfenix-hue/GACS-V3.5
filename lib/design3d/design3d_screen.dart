
import 'package:flutter/material.dart';

class Design3DScreen extends StatelessWidget {
  const Design3DScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final modules = [
      ['Modelado 3D', Icons.view_in_ar],
      ['Diseño de interiores', Icons.chair],
      ['Diseño de mobiliario', Icons.table_restaurant],
      ['Renderizado', Icons.camera_alt],
      ['Modelado de terrenos', Icons.terrain],
      ['Visualización de proyectos', Icons.preview],
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('GACS | DISEÑO 3D'),
        centerTitle: true,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: modules.length,
        gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.2,
        ),
        itemBuilder: (context, index) {
          return Card(
            child: InkWell(
              onTap: () {},
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    modules[index][1] as IconData,
                    size: 38,
                    color: Colors.amber,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    modules[index][0] as String,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
