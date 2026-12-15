
import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:image_picker/image_picker.dart';

class MultimediaModule extends StatefulWidget {
  const MultimediaModule({super.key});

  @override
  State<MultimediaModule> createState() => _MultimediaModuleState();
}

class _MultimediaModuleState extends State<MultimediaModule> {
  final ImagePicker _picker = ImagePicker();

  File? _selectedFile;
  bool _isVideo = false;

  Future<void> _selectImage() async {
    final XFile? file = await _picker.pickImage(
      source: ImageSource.gallery,
    );

    if (file == null) return;

    setState(() {
      _selectedFile = File(file.path);
      _isVideo = false;
    });
  }

  Future<void> _selectVideo() async {
    final XFile? file = await _picker.pickVideo(
      source: ImageSource.gallery,
    );

    if (file == null) return;

    setState(() {
      _selectedFile = File(file.path);
      _isVideo = true;
    });
  }

  void _clearFile() {
    setState(() {
      _selectedFile = null;
      _isVideo = false;
    });
  }

  Widget _toolCard(
    IconData icon,
    String title,
    VoidCallback action,
  ) {
    return Card(
      color: const Color(0xFF252525),
      child: InkWell(
        onTap: action,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: const Color(0xFFFFD700), size: 34),
              const SizedBox(height: 10),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF111111),
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: const Color(0xFFFFD700),
        title: const Text('GACS | MULTIMEDIA'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'CENTRO MULTIMEDIA',
              style: TextStyle(
                color: Color(0xFFFFD700),
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Importación y administración de archivos multimedia.',
              style: TextStyle(color: Colors.white70),
            ),
            const SizedBox(height: 20),

            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              childAspectRatio: 1.5,
              children: [
                _toolCard(
                  Icons.image,
                  'Importar imagen',
                  _selectImage,
                ),
                _toolCard(
                  Icons.video_library,
                  'Importar video',
                  _selectVideo,
                ),
                _toolCard(
                  Icons.photo_library,
                  'Galería',
                  _selectImage,
                ),
                _toolCard(
                  Icons.movie_edit,
                  'Editor de video',
                  _selectVideo,
                ),
              ],
            ),

            const SizedBox(height: 24),

            const Text(
              'ÁREA DE TRABAJO',
              style: TextStyle(
                color: Color(0xFFFFD700),
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Container(
              width: double.infinity,
              height: 280,
              decoration: BoxDecoration(
                color: const Color(0xFF252525),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: const Color(0xFFFFD700),
                ),
              ),
              child: _selectedFile == null
                  ? const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.perm_media,
                            color: Colors.white38,
                            size: 60,
                          ),
                          SizedBox(height: 12),
                          Text(
                            'Selecciona una imagen o video',
                            style: TextStyle(color: Colors.white70),
                          ),
                        ],
                      ),
                    )
                  : _isVideo
                      ? const Center(
                          child: Icon(
                            Icons.video_file,
                            color: Color(0xFFFFD700),
                            size: 80,
                          ),
                        )
                      : ClipRRect(
                          borderRadius: BorderRadius.circular(14),
                          child: Image.file(
                            _selectedFile!,
                            fit: BoxFit.contain,
                          ),
                        ),
            ),

            const SizedBox(height: 16),

            if (_selectedFile != null)
              Row(
                children: [
                  Expanded(
                    child: Text(
                      _isVideo ? 'Video seleccionado' : 'Imagen seleccionada',
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                  IconButton(
                    onPressed: _clearFile,
                    icon: const Icon(
                      Icons.delete,
                      color: Colors.redAccent,
                    ),
                  ),
                ],
              ),

            const SizedBox(height: 20),

            const Text(
              'HERRAMIENTAS DE EDICIÓN',
              style: TextStyle(
                color: Color(0xFFFFD700),
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            const ListTile(
              leading: Icon(Icons.crop, color: Color(0xFFFFD700)),
              title: Text('Recortar imagen',
                  style: TextStyle(color: Colors.white)),
              subtitle: Text('Preparado para integrar editor.',
                  style: TextStyle(color: Colors.white54)),
            ),
            const ListTile(
              leading: Icon(Icons.tune, color: Color(0xFFFFD700)),
              title: Text('Ajustes de imagen',
                  style: TextStyle(color: Colors.white)),
              subtitle: Text('Preparado para integrar filtros.',
                  style: TextStyle(color: Colors.white54)),
            ),
          ],
        ),
      ),
    );
  }
}
