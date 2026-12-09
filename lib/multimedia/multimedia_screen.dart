
import 'package:flutter/material.dart';

class MultimediaScreen extends StatelessWidget {
  const MultimediaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final modules = [
      ['Editor de imágenes', Icons.image],
      ['Editor de video', Icons.video_library],
      ['Editor de audio', Icons.audiotrack],
      ['Animación', Icons.animation],
      ['Galería multimedia', Icons.photo_library],
      ['Exportar proyectos', Icons.file_download],
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('GACS | MULTIMEDIA'),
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
