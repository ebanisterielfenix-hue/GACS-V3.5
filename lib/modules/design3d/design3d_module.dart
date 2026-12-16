
import 'dart:math' as math;
import 'package:flutter/material.dart';

class Design3DScreen extends StatefulWidget {
  const Design3DScreen({super.key});

  @override
  State<Design3DScreen> createState() => _Design3DScreenState();
}

class _Design3DScreenState extends State<Design3DScreen> {
  static const Color gold = Color(0xFFFFD700);
  static const Color background = Color(0xFF101010);
  static const Color panel = Color(0xFF202020);

  final List<Model3D> objects = [];
  final List<Model3D> history = [];

  int? selectedIndex;
  double rotation = 0.75;
  double zoom = 1.0;
  bool showGrid = true;
  bool showDimensions = true;

  int nextId = 1;

  void saveHistory() {
    history.addAll(objects.map((e) => e.copy()));
    if (history.length > 100) {
      history.removeRange(0, history.length - 100);
    }
  }

  void addObject(String type) {
    saveHistory();

    final Model3D object;

    switch (type) {
      case 'Cubo':
        object = Model3D(
          id: nextId++,
          name: 'Cubo ${nextId - 1}',
          type: type,
          x: objects.length * 0.5,
          y: 0,
          z: 0,
          width: 2,
          depth: 2,
          height: 2,
          color: const Color(0xFFDAA520),
        );
        break;

      case 'Columna':
        object = Model3D(
          id: nextId++,
          name: 'Columna ${nextId - 1}',
          type: type,
          x: objects.length * 0.5,
          y: 0,
          z: 0,
          width: 0.5,
          depth: 0.5,
          height: 3,
          color: const Color(0xFF78909C),
        );
        break;

      case 'Viga':
        object = Model3D(
          id: nextId++,
          name: 'Viga ${nextId - 1}',
          type: type,
          x: objects.length * 0.5,
          y: 0,
          z: 0,
          width: 3,
          depth: 0.4,
          height: 0.5,
          color: const Color(0xFFB0BEC5),
        );
        break;

      case 'Losa':
        object = Model3D(
          id: nextId++,
          name: 'Losa ${nextId - 1}',
          type: type,
          x: objects.length * 0.5,
          y: 0,
          z: 0,
          width: 4,
          depth: 3,
          height: 0.2,
          color: const Color(0xFF607D8B),
        );
        break;

      case 'Esfera':
        object = Model3D(
          id: nextId++,
          name: 'Esfera ${nextId - 1}',
          type: type,
          x: objects.length * 0.5,
          y: 0,
          z: 0,
          width: 1.5,
          depth: 1.5,
          height: 1.5,
          color: const Color(0xFF42A5F5),
        );
        break;

      default:
        return;
    }

    setState(() {
      objects.add(object);
      selectedIndex = objects.length - 1;
    });
  }

  void undo() {
    if (history.isEmpty) return;

    setState(() {
      objects
        ..clear()
        ..addAll(history);
      history.clear();
      selectedIndex = objects.isEmpty ? null : objects.length - 1;
    });
  }

  void deleteSelected() {
    if (selectedIndex == null) return;

    saveHistory();

    setState(() {
      objects.removeAt(selectedIndex!);
      selectedIndex = null;
    });
  }

  void clearScene() {
    if (objects.isEmpty) return;

    saveHistory();

    setState(() {
      objects.clear();
      selectedIndex = null;
    });
  }

  void changeColor(Color color) {
    if (selectedIndex == null) return;

    saveHistory();

    setState(() {
      objects[selectedIndex!].color = color;
    });
  }

  Future<void> editSelected() async {
    if (selectedIndex == null) return;

    final object = objects[selectedIndex!];

    final widthController =
        TextEditingController(text: object.width.toString());
    final depthController =
        TextEditingController(text: object.depth.toString());
    final heightController =
        TextEditingController(text: object.height.toString());

    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: panel,
        title: const Text(
          'Dimensiones del objeto',
          style: TextStyle(color: gold),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            dimensionField(widthController, 'Ancho (m)'),
            dimensionField(depthController, 'Profundidad (m)'),
            dimensionField(heightController, 'Altura (m)'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Guardar'),
          ),
        ],
      ),
    );

    if (result == true) {
      final w = double.tryParse(widthController.text.replaceAll(',', '.'));
      final d = double.tryParse(depthController.text.replaceAll(',', '.'));
      final h = double.tryParse(heightController.text.replaceAll(',', '.'));

      if (w == null || d == null || h == null ||
          w <= 0 || d <= 0 || h <= 0) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Dimensiones no válidas.')),
          );
        }
      } else {
        saveHistory();
        setState(() {
          object.width = w;
          object.depth = d;
          object.height = h;
        });
      }
    }

    widthController.dispose();
    depthController.dispose();
    heightController.dispose();
  }

  Widget dimensionField(TextEditingController controller, String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: TextField(
        controller: controller,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: gold),
          enabledBorder: const UnderlineInputBorder(
            borderSide: BorderSide(color: gold),
          ),
        ),
      ),
    );
  }

  void moveSelected(Offset delta) {
    if (selectedIndex == null) return;

    final object = objects[selectedIndex!];

    // Movimiento aproximado sobre el plano horizontal isométrico.
    final factor = 0.025 / zoom;
    final dx = delta.dx * factor;
    final dy = delta.dy * factor;

    setState(() {
      object.x += (dx + dy) / 2;
      object.y += (dy - dx) / 2;
    });
  }

  Widget toolButton(
    String title,
    IconData icon,
    VoidCallback action,
  ) {
    return SizedBox(
      width: 105,
      child: ElevatedButton(
        onPressed: action,
        style: ElevatedButton.styleFrom(
          backgroundColor: panel,
          foregroundColor: gold,
          padding: const EdgeInsets.symmetric(vertical: 12),
        ),
        child: Column(
          children: [
            Icon(icon),
            const SizedBox(height: 4),
            Text(title, style: const TextStyle(fontSize: 11)),
          ],
        ),
      ),
    );
  }

  Widget colorButton(Color color) {
    return GestureDetector(
      onTap: () => changeColor(color),
      child: Container(
        width: 28,
        height: 28,
        margin: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final selected = selectedIndex != null &&
            selectedIndex! < objects.length
        ? objects[selectedIndex!]
        : null;

    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: gold,
        title: const Text(
          'GACS | DESIGN 3D V3.5',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            tooltip: 'Deshacer',
            onPressed: history.isEmpty ? null : undo,
            icon: const Icon(Icons.undo),
          ),
          IconButton(
            tooltip: 'Limpiar escena',
            onPressed: clearScene,
            icon: const Icon(Icons.delete_sweep),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            color: panel,
            padding: const EdgeInsets.all(12),
            child: const Text(
              'MODELADOR ISOMÉTRICO 3D',
              style: TextStyle(
                color: gold,
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(8),
            child: Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                toolButton(
                  'Cubo',
                  Icons.view_in_ar,
                  () => addObject('Cubo'),
                ),
                toolButton(
                  'Columna',
                  Icons.view_column,
                  () => addObject('Columna'),
                ),
                toolButton(
                  'Viga',
                  Icons.horizontal_rule,
                  () => addObject('Viga'),
                ),
                toolButton(
                  'Losa',
                  Icons.grid_on,
                  () => addObject('Losa'),
                ),
                toolButton(
                  'Esfera',
                  Icons.circle,
                  () => addObject('Esfera'),
                ),
              ],
            ),
          ),

          Expanded(
            child: Container(
              margin: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFF171717),
                border: Border.all(color: gold, width: 1),
                borderRadius: BorderRadius.circular(12),
              ),
              clipBehavior: Clip.antiAlias,
              child: GestureDetector(
                onTapDown: (details) {
                  final index = _findObject(
                    details.localPosition,
                    MediaQuery.of(context).size,
                  );
                  setState(() => selectedIndex = index);
                },
                onPanUpdate: (details) {
                  if (selectedIndex != null) {
                    moveSelected(details.delta);
                  }
                },
                child: CustomPaint(
                  painter: ScenePainter(
                    objects: objects,
                    selectedIndex: selectedIndex,
                    rotation: rotation,
                    zoom: zoom,
                    showGrid: showGrid,
                    showDimensions: showDimensions,
                  ),
                  child: const SizedBox.expand(),
                ),
              ),
            ),
          ),

          if (selected != null)
            Container(
              width: double.infinity,
              color: panel,
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'SELECCIONADO: ${selected.name}',
                    style: const TextStyle(
                      color: gold,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Ancho: ${selected.width} m | '
                    'Profundidad: ${selected.depth} m | '
                    'Altura: ${selected.height} m',
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                    ),
                  ),
                  Wrap(
                    spacing: 5,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      colorButton(const Color(0xFFDAA520)),
                      colorButton(const Color(0xFF42A5F5)),
                      colorButton(const Color(0xFFEF5350)),
                      colorButton(const Color(0xFF66BB6A)),
                      colorButton(const Color(0xFFB0BEC5)),
                      TextButton.icon(
                        onPressed: editSelected,
                        icon: const Icon(Icons.edit, color: gold),
                        label: const Text(
                          'Dimensiones',
                          style: TextStyle(color: gold),
                        ),
                      ),
                      IconButton(
                        onPressed: deleteSelected,
                        icon: const Icon(
                          Icons.delete,
                          color: Colors.redAccent,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

          Container(
            color: Colors.black,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: Column(
              children: [
                Row(
                  children: [
                    const Icon(Icons.rotate_right, color: gold),
                    const Text(
                      ' Rotación',
                      style: TextStyle(color: Colors.white),
                    ),
                    Expanded(
                      child: Slider(
                        value: rotation,
                        min: 0,
                        max: 6.28,
                        activeColor: gold,
                        onChanged: (v) => setState(() => rotation = v),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    const Icon(Icons.zoom_in, color: gold),
                    const Text(
                      ' Zoom',
                      style: TextStyle(color: Colors.white),
                    ),
                    Expanded(
                      child: Slider(
                        value: zoom,
                        min: 0.4,
                        max: 2.5,
                        activeColor: gold,
                        onChanged: (v) => setState(() => zoom = v),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      child: SwitchListTile(
                        dense: true,
                        contentPadding: EdgeInsets.zero,
                        title: const Text(
                          'Cuadrícula',
                          style: TextStyle(color: Colors.white),
                        ),
                        value: showGrid,
                        activeThumbColor: gold,
                        onChanged: (v) => setState(() => showGrid = v),
                      ),
                    ),
                    Expanded(
                      child: SwitchListTile(
                        dense: true,
                        contentPadding: EdgeInsets.zero,
                        title: const Text(
                          'Dimensiones',
                          style: TextStyle(color: Colors.white),
                        ),
                        value: showDimensions,
                        activeThumbColor: gold,
                        onChanged: (v) =>
                            setState(() => showDimensions = v),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  int? _findObject(Offset position, Size screenSize) {
    final size = screenSize;
    final center = Offset(size.width / 2, size.height / 2);

    for (int i = objects.length - 1; i >= 0; i--) {
      final bounds = projectBounds(
        objects[i],
        center,
        rotation,
        zoom * 45,
      );

      if (bounds.inflate(12).contains(position)) return i;
    }

    return null;
  }
}

class Model3D {
  final int id;
  String name;
  String type;
  double x;
  double y;
  double z;
  double width;
  double depth;
  double height;
  Color color;

  Model3D({
    required this.id,
    required this.name,
    required this.type,
    required this.x,
    required this.y,
    required this.z,
    required this.width,
    required this.depth,
    required this.height,
    required this.color,
  });

  Model3D copy() => Model3D(
        id: id,
        name: name,
        type: type,
        x: x,
        y: y,
        z: z,
        width: width,
        depth: depth,
        height: height,
        color: color,
      );
}

Offset projectPoint(
  double x,
  double y,
  double z,
  Offset center,
  double angle,
  double scale,
) {
  final rx = x * math.cos(angle) - y * math.sin(angle);
  final ry = x * math.sin(angle) + y * math.cos(angle);

  return Offset(
    center.dx + (rx - ry) * 0.707 * scale,
    center.dy + (rx + ry) * 0.354 * scale - z * scale,
  );
}

List<Offset> objectVertices(
  Model3D object,
  Offset center,
  double angle,
  double scale,
) {
  final x = object.x;
  final y = object.y;
  final z = object.z;
  final w = object.width;
  final d = object.depth;
  final h = object.height;

  return [
    projectPoint(x, y, z, center, angle, scale),
    projectPoint(x + w, y, z, center, angle, scale),
    projectPoint(x + w, y + d, z, center, angle, scale),
    projectPoint(x, y + d, z, center, angle, scale),
    projectPoint(x, y, z + h, center, angle, scale),
    projectPoint(x + w, y, z + h, center, angle, scale),
    projectPoint(x + w, y + d, z + h, center, angle, scale),
    projectPoint(x, y + d, z + h, center, angle, scale),
  ];
}

Rect projectBounds(
  Model3D object,
  Offset center,
  double angle,
  double scale,
) {
  final points = objectVertices(object, center, angle, scale);
  double minX = points.first.dx;
  double maxX = points.first.dx;
  double minY = points.first.dy;
  double maxY = points.first.dy;

  for (final p in points) {
    minX = math.min(minX, p.dx);
    maxX = math.max(maxX, p.dx);
    minY = math.min(minY, p.dy);
    maxY = math.max(maxY, p.dy);
  }

  return Rect.fromLTRB(minX, minY, maxX, maxY);
}

class ScenePainter extends CustomPainter {
  final List<Model3D> objects;
  final int? selectedIndex;
  final double rotation;
  final double zoom;
  final bool showGrid;
  final bool showDimensions;

  ScenePainter({
    required this.objects,
    required this.selectedIndex,
    required this.rotation,
    required this.zoom,
    required this.showGrid,
    required this.showDimensions,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height * 0.53);
    final scale = 45.0 * zoom;

    final backgroundPaint = Paint()
      ..color = const Color(0xFF171717);

    canvas.drawRect(
      Offset.zero & size,
      backgroundPaint,
    );

    if (showGrid) {
      _drawGrid(canvas, size, center, scale);
    }

    final sorted = List<Model3D>.from(objects)
      ..sort((a, b) =>
          (a.x + a.y).compareTo(b.x + b.y));

    for (final object in sorted) {
      final index = objects.indexOf(object);
      _drawObject(
        canvas,
        object,
        center,
        scale,
        index == selectedIndex,
      );
    }

    if (objects.isEmpty) {
      final text = TextPainter(
        text: const TextSpan(
          text: 'Agrega un objeto para comenzar',
          style: TextStyle(
            color: Colors.white54,
            fontSize: 14,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();

      text.paint(
        canvas,
        Offset(
          (size.width - text.width) / 2,
          size.height / 2,
        ),
      );
    }
  }

  void _drawGrid(
    Canvas canvas,
    Size size,
    Offset center,
    double scale,
  ) {
    final paint = Paint()
      ..color = Colors.white12
      ..strokeWidth = 0.7;

    const range = 15;

    for (int i = -range; i <= range; i++) {
      final a = projectPoint(
        -range.toDouble(),
        i.toDouble(),
        0,
        center,
        rotation,
        scale,
      );
      final b = projectPoint(
        range.toDouble(),
        i.toDouble(),
        0,
        center,
        rotation,
        scale,
      );
      final c = projectPoint(
        i.toDouble(),
        -range.toDouble(),
        0,
        center,
        rotation,
        scale,
      );
      final d = projectPoint(
        i.toDouble(),
        range.toDouble(),
        0,
        center,
        rotation,
        scale,
      );

      canvas.drawLine(a, b, paint);
      canvas.drawLine(c, d, paint);
    }
  }

  void _drawObject(
    Canvas canvas,
    Model3D object,
    Offset center,
    double scale,
    bool selected,
  ) {
    final p = objectVertices(object, center, rotation, scale);

    final top = [p[4], p[5], p[6], p[7]];
    final left = [p[0], p[1], p[5], p[4]];
    final right = [p[1], p[2], p[6], p[5]];

    final edge = Paint()
      ..color = selected ? Colors.white : Colors.black54
      ..style = PaintingStyle.stroke
      ..strokeWidth = selected ? 2.5 : 1;

    final topPaint = Paint()
      ..color = Color.lerp(object.color, Colors.white, 0.28)!;

    final leftPaint = Paint()
      ..color = Color.lerp(object.color, Colors.black, 0.18)!;

    final rightPaint = Paint()
      ..color = Color.lerp(object.color, Colors.black, 0.38)!;

    _polygon(canvas, left, leftPaint, edge);
    _polygon(canvas, right, rightPaint, edge);
    _polygon(canvas, top, topPaint, edge);

    if (showDimensions) {
      final text = TextPainter(
        text: TextSpan(
          text: '${object.name}\n'
              '${object.width} × ${object.depth} × ${object.height} m',
          style: TextStyle(
            color: selected ? Colors.white : Colors.white70,
            fontSize: 9,
            fontWeight: FontWeight.bold,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout(maxWidth: 150);

      final anchor = p[4] + const Offset(0, -text.height - 5);
      text.paint(canvas, anchor);
    }
  }

  void _polygon(
    Canvas canvas,
    List<Offset> points,
    Paint fill,
    Paint edge,
  ) {
    final path = Path()..moveTo(points[0].dx, points[0].dy);

    for (int i = 1; i < points.length; i++) {
      path.lineTo(points[i].dx, points[i].dy);
    }

    path.close();
    canvas.drawPath(path, fill);
    canvas.drawPath(path, edge);
  }

  @override
  bool shouldRepaint(covariant ScenePainter oldDelegate) => true;
}
