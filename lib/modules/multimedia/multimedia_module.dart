
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:file_picker/file_picker.dart';
import 'package:video_player/video_player.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:image/image.dart' as img;
import 'package:path/path.dart' as p;

class MultimediaModule extends StatefulWidget {
  const MultimediaModule({super.key});

  @override
  State<MultimediaModule> createState() => _MultimediaModuleState();
}

enum MediaType { image, video, audio, other }

class MediaItem {
  final File file;
  final MediaType type;

  const MediaItem({
    required this.file,
    required this.type,
  });

  String get name => p.basename(file.path);
}

class _MultimediaModuleState extends State<MultimediaModule> {
  final ImagePicker _picker = ImagePicker();
  final AudioPlayer _audioPlayer = AudioPlayer();

  final List<MediaItem> _library = [];

  MediaItem? _selected;
  VideoPlayerController? _videoController;

  bool _busy = false;
  bool _playingAudio = false;

  double _brightness = 0;
  double _contrast = 1;
  double _saturation = 1;

  Uint8List? _editedImage;

  static const Color gold = Color(0xFFD4AF37);
  static const Color background = Color(0xFF111111);
  static const Color panel = Color(0xFF252525);

  @override
  void dispose() {
    _videoController?.dispose();
    _audioPlayer.dispose();
    super.dispose();
  }

  Future<void> _importImage() async {
    try {
      final files = await _picker.pickMultiImage(imageQuality: 100);
      if (files.isEmpty) return;

      for (final item in files) {
        _addMedia(File(item.path), MediaType.image);
      }
    } catch (e) {
      _message('Error importando imágenes: $e');
    }
  }

  Future<void> _importVideo() async {
    try {
      final item = await _picker.pickVideo(
        source: ImageSource.gallery,
      );

      if (item != null) {
        await _addMedia(File(item.path), MediaType.video);
      }
    } catch (e) {
      _message('Error importando video: $e');
    }
  }

  Future<void> _importAudio() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.audio,
      );

      final path = result?.files.single.path;
      if (path != null) {
        await _addMedia(File(path), MediaType.audio);
      }
    } catch (e) {
      _message('Error importando audio: $e');
    }
  }

  Future<void> _importAnyFile() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        allowMultiple: true,
      );

      if (result == null) return;

      for (final item in result.files) {
        final path = item.path;
        if (path == null) continue;

        final extension = p.extension(path).toLowerCase();

        final type = _mediaType(extension);
        await _addMedia(File(path), type);
      }
    } catch (e) {
      _message('Error importando archivos: $e');
    }
  }

  MediaType _mediaType(String extension) {
    if (['.jpg', '.jpeg', '.png', '.webp', '.bmp']
        .contains(extension)) {
      return MediaType.image;
    }

    if (['.mp4', '.mov', '.mkv', '.avi', '.webm']
        .contains(extension)) {
      return MediaType.video;
    }

    if (['.mp3', '.wav', '.aac', '.m4a', '.ogg']
        .contains(extension)) {
      return MediaType.audio;
    }

    return MediaType.other;
  }

  Future<void> _addMedia(File file, MediaType type) async {
    if (!await file.exists()) return;

    final item = MediaItem(file: file, type: type);

    if (_library.any((m) => m.file.path == file.path)) return;

    setState(() {
      _library.add(item);
    });

    await _selectMedia(item);
  }

  Future<void> _selectMedia(MediaItem item) async {
    await _videoController?.dispose();
    _videoController = null;

    await _audioPlayer.stop();
    _playingAudio = false;

    setState(() {
      _selected = item;
      _editedImage = null;
      _brightness = 0;
      _contrast = 1;
      _saturation = 1;
    });

    if (item.type == MediaType.video) {
      try {
        final controller = VideoPlayerController.file(item.file);
        await controller.initialize();

        if (!mounted) {
          await controller.dispose();
          return;
        }

        setState(() {
          _videoController = controller;
        });
      } catch (e) {
        _message('No se pudo abrir el video: $e');
      }
    }
  }

  Future<void> _toggleVideo() async {
    final controller = _videoController;
    if (controller == null || !controller.value.isInitialized) return;

    if (controller.value.isPlaying) {
      await controller.pause();
    } else {
      await controller.play();
    }

    if (mounted) setState(() {});
  }

  Future<void> _toggleAudio() async {
    final item = _selected;
    if (item == null || item.type != MediaType.audio) return;

    try {
      if (_playingAudio) {
        await _audioPlayer.pause();
      } else {
        await _audioPlayer.play(DeviceFileSource(item.file.path));
      }

      setState(() {
        _playingAudio = !_playingAudio;
      });
    } catch (e) {
      _message('Error reproduciendo audio: $e');
    }
  }

  Future<void> _applyImageAdjustments() async {
    final item = _selected;
    if (item == null || item.type != MediaType.image) return;

    setState(() => _busy = true);

    try {
      final bytes = await item.file.readAsBytes();
      final decoded = img.decodeImage(bytes);

      if (decoded == null) {
        throw Exception('Formato de imagen no compatible');
      }

      final adjusted = img.adjustColor(
        decoded,
        brightness: _brightness,
        contrast: _contrast,
        saturation: _saturation,
      );

      final output = img.encodePng(adjusted);

      if (!mounted) return;

      setState(() {
        _editedImage = Uint8List.fromList(output);
      });
    } catch (e) {
      _message('Error ajustando imagen: $e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _exportImage() async {
    final bytes = _editedImage;
    if (bytes == null) {
      _message('Primero aplicá los ajustes de imagen.');
      return;
    }

    try {
      final result = await FilePicker.platform.saveFile(
        dialogTitle: 'Guardar imagen editada',
        fileName: 'gacs_imagen_editada.png',
        type: FileType.image,
        allowedExtensions: ['png'],
        bytes: bytes,
      );

      if (result != null) {
        _message('Imagen exportada correctamente.');
      }
    } catch (e) {
      _message('Error exportando imagen: $e');
    }
  }

  Future<void> _deleteSelected() async {
    final item = _selected;
    if (item == null) return;

    await _videoController?.dispose();
    _videoController = null;
    await _audioPlayer.stop();

    setState(() {
      _library.removeWhere((m) => m.file.path == item.file.path);
      _selected = null;
      _editedImage = null;
      _playingAudio = false;
    });
  }

  void _message(String text) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(text)),
    );
  }

  Widget _tool(
    IconData icon,
    String title,
    VoidCallback action,
  ) {
    return Card(
      color: panel,
      child: InkWell(
        onTap: action,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: gold, size: 30),
              const SizedBox(height: 8),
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

  Widget _imagePreview() {
    final image = _editedImage;

    return InteractiveViewer(
      minScale: 0.5,
      maxScale: 5,
      child: image != null
          ? Image.memory(image, fit: BoxFit.contain)
          : Image.file(_selected!.file, fit: BoxFit.contain),
    );
  }

  Widget _videoPreview() {
    final controller = _videoController;

    if (controller == null || !controller.value.isInitialized) {
      return const Center(
        child: CircularProgressIndicator(color: gold),
      );
    }

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        AspectRatio(
          aspectRatio: controller.value.aspectRatio,
          child: VideoPlayer(controller),
        ),
        VideoProgressIndicator(
          controller,
          allowScrubbing: true,
          colors: const VideoProgressColors(
            playedColor: gold,
            bufferedColor: Colors.white38,
            backgroundColor: Colors.white12,
          ),
        ),
        IconButton(
          onPressed: _toggleVideo,
          icon: Icon(
            controller.value.isPlaying
                ? Icons.pause_circle
                : Icons.play_circle,
            color: gold,
            size: 48,
          ),
        ),
      ],
    );
  }

  Widget _preview() {
    final item = _selected;

    if (item == null) {
      return const Center(
        child: Text(
          'Importá un archivo para comenzar',
          style: TextStyle(color: Colors.white54),
        ),
      );
    }

    switch (item.type) {
      case MediaType.image:
        return _imagePreview();

      case MediaType.video:
        return _videoPreview();

      case MediaType.audio:
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.audio_file, color: gold, size: 70),
              const SizedBox(height: 12),
              Text(
                item.name,
                style: const TextStyle(color: Colors.white),
                textAlign: TextAlign.center,
              ),
              IconButton(
                onPressed: _toggleAudio,
                icon: Icon(
                  _playingAudio ? Icons.pause_circle : Icons.play_circle,
                  color: gold,
                  size: 50,
                ),
              ),
            ],
          ),
        );

      case MediaType.other:
        return const Center(
          child: Icon(Icons.insert_drive_file, color: gold, size: 70),
        );
    }
  }

  Widget _adjustmentSlider(
    String label,
    double value,
    double min,
    double max,
    ValueChanged<double> onChanged,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.white)),
        Slider(
          value: value,
          min: min,
          max: max,
          activeColor: gold,
          onChanged: (v) => setState(() => onChanged(v)),
        ),
      ],
    );
  }

  Widget _imageEditor() {
    if (_selected?.type != MediaType.image) {
      return const SizedBox.shrink();
    }

    return Card(
      color: panel,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'AJUSTES DE IMAGEN',
              style: TextStyle(
                color: gold,
                fontWeight: FontWeight.bold,
              ),
            ),
            _adjustmentSlider(
              'Brillo',
              _brightness,
              -1,
              1,
              (v) => _brightness = v,
            ),
            _adjustmentSlider(
              'Contraste',
              _contrast,
              0,
              3,
              (v) => _contrast = v,
            ),
            _adjustmentSlider(
              'Saturación',
              _saturation,
              0,
              3,
              (v) => _saturation = v,
            ),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _busy ? null : _applyImageAdjustments,
                    icon: const Icon(Icons.tune),
                    label: const Text('Aplicar'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: _exportImage,
                    icon: const Icon(Icons.save),
                    label: const Text('Exportar'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _libraryPanel() {
    return Card(
      color: panel,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'BIBLIOTECA MULTIMEDIA',
                    style: TextStyle(
                      color: gold,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Text(
                  '${_library.length} archivos',
                  style: const TextStyle(color: Colors.white54),
                ),
              ],
            ),
            const SizedBox(height: 8),
            if (_library.isEmpty)
              const Text(
                'No hay archivos importados.',
                style: TextStyle(color: Colors.white54),
              )
            else
              ..._library.map(
                (item) => ListTile(
                  dense: true,
                  selected: _selected?.file.path == item.file.path,
                  selectedTileColor: Colors.white10,
                  leading: Icon(
                    item.type == MediaType.image
                        ? Icons.image
                        : item.type == MediaType.video
                            ? Icons.video_file
                            : item.type == MediaType.audio
                                ? Icons.audio_file
                                : Icons.insert_drive_file,
                    color: gold,
                  ),
                  title: Text(
                    item.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.white),
                  ),
                  onTap: () => _selectMedia(item),
                ),
              ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: gold,
        title: const Text('GACS | MULTIMEDIA PRO'),
        actions: [
          IconButton(
            tooltip: 'Importar archivos',
            onPressed: _importAnyFile,
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'CENTRO MULTIMEDIA ULTRA PLUS',
              style: TextStyle(
                color: gold,
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Administración y edición de contenido multimedia.',
              style: TextStyle(color: Colors.white70),
            ),
            const SizedBox(height: 18),

            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              childAspectRatio: 1.6,
              children: [
                _tool(Icons.image, 'Importar imágenes', _importImage),
                _tool(Icons.video_library, 'Importar video', _importVideo),
                _tool(Icons.audio_file, 'Importar audio', _importAudio),
                _tool(Icons.folder_open, 'Importar archivos', _importAnyFile),
              ],
            ),

            const SizedBox(height: 20),

            const Text(
              'ÁREA DE PREVISUALIZACIÓN',
              style: TextStyle(color: gold, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            Container(
              width: double.infinity,
              constraints: const BoxConstraints(minHeight: 280),
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: panel,
                border: Border.all(color: gold),
                borderRadius: BorderRadius.circular(14),
              ),
              child: _preview(),
            ),

            if (_selected != null) ...[
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      _selected!.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(color: Colors.white70),
                    ),
                  ),
                  IconButton(
                    onPressed: _deleteSelected,
                    icon: const Icon(Icons.delete, color: Colors.redAccent),
                  ),
                ],
              ),
            ],

            const SizedBox(height: 14),
            _imageEditor(),

            const SizedBox(height: 14),
            _libraryPanel(),
          ],
        ),
      ),
    );
  }
}
