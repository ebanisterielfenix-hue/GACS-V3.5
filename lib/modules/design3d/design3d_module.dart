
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
  final List<List<Model3D>> undoStack = [];
  final List<List<Model3D>> redoStack = [];

  int? selectedIndex;
  int nextId = 1;

  double rotation = 0.75;
  double zoom = 1.0;

  bool showGrid = true;
  bool showDimensions = true;

  bool _dragHistorySaved = false;

  void _saveHistory() {
    undoStack.add(objects.map((e) => e.copy()).toList());

    if (undoStack.length > 100) {
      undoStack.removeAt(0);
    }

    redoStack.clear();
  }

  void undo() {
    if (undoStack.isEmpty) return;

    setState(() {
      redoStack.add(objects.map((e) => e.copy()).toList());

      final previous = undoStack.removeLast();

      objects
        ..clear()
        ..addAll(previous.map((e) => e.copy()));

      selectedIndex = null;
    });
  }

  void redo() {
    if (redoStack.isEmpty) return;

    setState(() {
      undoStack.add(objects.map((e) => e.copy()).toList());

      final next = redoStack.removeLast();

      objects
        ..clear()
        ..addAll(next.map((e) => e.copy()));

      selectedIndex = null;
    });
  }

  void addObject(String type) {
    final int id = nextId++;

    double width = 2;
    double depth = 2;
    double height = 2;
    Color color = const Color(0xFFDAA520);

    switch (type) {
      case 'Columna':
        width = 0.5;
        depth = 0.5;
        height = 3;
        color = const Color(0xFF78909C);
        break;

      case 'Viga':
        width = 3;
        depth = 0.4;
        height = 0.5;
        color = const Color(0xFFB0BEC5);
        break;

      case 'Losa':
        width = 4;
        depth = 3;
        height = 0.2;
        color = const Color(0xFF607D8B);
        break;

      case 'Esfera':
        width = 1.5;
        depth = 1.5;
        height = 1.5;
        color = const Color(0xFF42A5F5);
        break;

      case 'Cubo':
        break;

      default:
        return;
    }

    _saveHistory();

    setState(() {
      objects.add(
        Model3D(
          id: id,
          name: '$type $id',
          type: type,
          x: objects.length * 0.5,
          y: 0,
          z: 0,
          width: width,
          depth: depth,
          height: height,
          color: color,
        ),
      );

      selectedIndex = objects.length - 1;
    });
  }

  void deleteSelected() {
    if (!_validSelection) return;

    _saveHistory();

    setState(() {
      objects.removeAt(selectedIndex!);
      selectedIndex = null;
    });
  }

  void clearScene() {
    if (objects.isEmpty) return;

    _saveHistory();

    setState(() {
      objects.clear();
      selectedIndex = null;
    });
  }

  void duplicateSelected() {
    if (!_validSelection) return;

    _saveHistory();

    final original = objects[selectedIndex!];
    final id = nextId++;

    final copy = original.copy()
      ..id = id
      ..name = '${original.type} $id'
      ..x += 0.5
      ..y += 0.5;

    setState(() {
      objects.add(copy);
      selectedIndex = objects.length - 1;
    });
  }

  void changeColor(Color color) {
    if (!_validSelection) return;

    _saveHistory();

    setState(() {
      objects[selectedIndex!].color = color;
    });
  }

  bool get _validSelection =>
      selectedIndex != null &&
      selectedIndex! >= 0 &&
      selectedIndex! < objects.length;

  Future<void> editSelected() async {
    if (!_validSelection) return;

    final object = objects[selectedIndex!];

    final widthController =
        TextEditingController(text: object.width.toString());
    final depthController =
        TextEditingController(text: object.depth.toString());
    final heightController =
        TextEditingController(text: object.height.toString());

    final xController = TextEditingController(text: object.x.toString());
    final yController = TextEditingController(text: object.y.toString());
    final zController = TextEditingController(text: object.z.toString());

    try {
      final result = await showDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          backgroundColor: panel,
          title: const Text(
            'Propiedades del objeto',
            style: TextStyle(color: gold),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _dimensionField(widthController, 'Ancho (m)'),
                _dimensionField(depthController, 'Profundidad (m)'),
                _dimensionField(heightController, 'Altura (m)'),
                const Divider(color: Colors.white24),
                _dimensionField(xController, 'Posición X (m)'),
                _dimensionField(yController, 'Posición Y (m)'),
                _dimensionField(zController, 'Posición Z (m)'),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text(
                'Cancelar',
                style: TextStyle(color: Colors.white70),
              ),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('Guardar'),
            ),
          ],
        ),
      );

      if (result != true || !mounted) return;

      double? parse(TextEditingController controller) {
        return double.tryParse(controller.text.trim().replaceAll(',', '.'));
      }

      final w = parse(widthController);
      final d = parse(depthController);
      final h = parse(heightController);
      final x = parse(xController);
      final y = parse(yController);
      final z = parse(zController);

      if (w == null ||
          d == null ||
          h == null ||
          x == null ||
          y == null ||
          z == null ||
          w <= 0 ||
          d <= 0 ||
          h <= 0) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Verifica las dimensiones y coordenadas.'),
          ),
        );
        return;
      }

      _saveHistory();

      setState(() {
        object.width = w;
        object.depth = d;
        object.height = h;
        object.x = x;
        object.y = y;
        object.z = z;
      });
    } finally {
      widthController.dispose();
      depthController.dispose();
      heightController.dispose();
      xController.dispose();
      yController.dispose();
      zController.dispose();
    }
  }

  Widget _dimensionField(
    TextEditingController controller,
    String label,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: TextField(
        controller: controller,
        keyboardType: const TextInputType.numberWithOptions(
          decimal: true,
          signed: true,
        ),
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

  void _selectAt(Offset position, Size size) {
    final center = Offset(size.width / 2, size.height * 0.53);

    int? found;

    for (int i = objects.length - 1; i >= 0; i--) {
      final object = objects[i];

      final bounds = projectBounds(
        object,
        center,
        rotation,
        45 * zoom,
      );

      if (bounds.inflate(12).contains(position)) {
        found = i;
        break;
      }
    }

    setState(() {
      selectedIndex = found;
      _dragHistorySaved = false;
    });
  }

  void _moveSelected(Offset delta) {
    if (!_validSelection) return;

    if (!_dragHistorySaved) {
      _saveHistory();
      _dragHistorySaved = true;
    }

    final factor = 0.025 / zoom;
    final dx = delta.dx * factor;
    final dy = delta.dy * factor;

    setState(() {
      final object = objects[selectedIndex!];
      object.x += (dx + dy) / 2;
      object.y += (dy - dx) / 2;
    });
  }

  Widget _toolButton(
    String title,
    IconData icon,
    VoidCallback action,
  ) {
    return SizedBox(
      width: 100,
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
            Text(
              title,
              style: const TextStyle(fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }

  Widget _colorButton(Color color) {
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
    final selected = _validSelection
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
            onPressed: undoStack.isEmpty ? null : undo,
            icon: const Icon(Icons.undo),
          ),
          IconButton(
            tooltip: 'Rehacer',
            onPressed: redoStack.isEmpty ? null : redo,
            icon: const Icon(Icons.redo),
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
                _toolButton(
                  'Cubo',
                  Icons.view_in_ar,
                  () => addObject('Cubo'),
                ),
                _toolButton(
                  'Columna',
                  Icons.view_column,
                  () => addObject('Columna'),
                ),
                _toolButton(
                  'Viga',
                  Icons.horizontal_rule,
                  () => addObject('Viga'),
                ),
                _toolButton(
                  'Losa',
                  Icons.grid_on,
                  () => addObject('Losa'),
                ),
                _toolButton(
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
                border: Border.all(color: gold),
                borderRadius: BorderRadius.circular(12),
              ),
              clipBehavior: Clip.antiAlias,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final canvasSize = Size(
                    constraints.maxWidth,
                    constraints.maxHeight,
                  );

                  return GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTapDown: (details) {
                      _selectAt(
                        details.localPosition,
                        canvasSize,
                      );
                    },
                    onPanStart: (details) {
                      _selectAt(
                        details.localPosition,
                        canvasSize,
                      );
                    },
                    onPanUpdate: (details) {
                      _moveSelected(details.delta);
                    },
                    onPanEnd: (_) {
                      _dragHistorySaved = false;
                    },
                    child: CustomPaint(
                      size: Size.infinite,
                      painter: ScenePainter(
                        objects: objects,
                        selectedIndex: selectedIndex,
                        rotation: rotation,
                        zoom: zoom,
                        showGrid: showGrid,
                        showDimensions: showDimensions,
                      ),
                    ),
                  );
                },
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
                    'Dimensiones: ${selected.width} × '
                    '${selected.depth} × ${selected.height} m',
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                    ),
                  ),
                  Text(
                    'Posición: X ${selected.x.toStringAsFixed(2)} | '
                    'Y ${selected.y.toStringAsFixed(2)} | '
                    'Z ${selected.z.toStringAsFixed(2)} m',
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                    ),
                  ),
                  Wrap(
                    spacing: 5,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      _colorButton(const Color(0xFFDAA520)),
                      _colorButton(const Color(0xFF42A5F5)),
                      _colorButton(const Color(0xFFEF5350)),
                      _colorButton(const Color(0xFF66BB6A)),
                      _colorButton(const Color(0xFFB0BEC5)),
                      TextButton.icon(
                        onPressed: editSelected,
                        icon: const Icon(Icons.edit, color: gold),
                        label: const Text(
                          'Editar',
                          style: TextStyle(color: gold),
                        ),
                      ),
                      IconButton(
                        tooltip: 'Duplicar',
                        onPressed: duplicateSelected,
                        icon: const Icon(Icons.copy, color: gold),
                      ),
                      IconButton(
                        tooltip: 'Eliminar',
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
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 6,
            ),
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
                        onChanged: (v) {
                          setState(() => rotation = v);
                        },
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
                        onChanged: (v) {
                          setState(() => zoom = v);
                        },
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
                        onChanged: (v) {
                          setState(() => showGrid = v);
                        },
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
                        onChanged: (v) {
                          setState(() => showDimensions = v);
                        },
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
}

class Model3D {
  int id;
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
    final center = Offset(
      size.width / 2,
      size.height * 0.53,
    );

    final scale = 45.0 * zoom;

    canvas.drawRect(
      Offset.zero & size,
      Paint()..color = const Color(0xFF171717),
    );

    if (showGrid) {
      _drawGrid(canvas, center, scale);
    }

    final sorted = List<Model3D>.from(objects)
      ..sort((a, b) {
        final da = a.x + a.y + a.z * 0.001;
        final db = b.x + b.y + b.z * 0.001;
        return da.compareTo(db);
      });

    for (final object in sorted) {
      final index = objects.indexOf(object);

      if (object.type == 'Esfera') {
        _drawSphere(
          canvas,
          object,
          center,
          scale,
          index == selectedIndex,
        );
      } else {
        _drawPrism(
          canvas,
          object,
          center,
          scale,
          index == selectedIndex,
        );
      }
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

  void _drawPrism(
    Canvas canvas,
    Model3D object,
    Offset center,
    double scale,
    bool selected,
  ) {
    final p = objectVertices(
      object,
      center,
      rotation,
      scale,
    );

    final top = [p[4], p[5], p[6], p[7]];
    final left = [p[0], p[1], p[5], p[4]];
    final right = [p[1], p[2], p[6], p[5]];

    final edge = Paint()
      ..color = selected ? Colors.white : Colors.black54
      ..style = PaintingStyle.stroke
      ..strokeWidth = selected ? 2.5 : 1;

    final topPaint = Paint()
      ..color = Color.lerp(
        object.color,
        Colors.white,
        0.28,
      )!;

    final leftPaint = Paint()
      ..color = Color.lerp(
        object.color,
        Colors.black,
        0.18,
      )!;

    final rightPaint = Paint()
      ..color = Color.lerp(
        object.color,
        Colors.black,
        0.38,
      )!;

    _polygon(canvas, left, leftPaint, edge);
    _polygon(canvas, right, rightPaint, edge);
    _polygon(canvas, top, topPaint, edge);

    if (showDimensions) {
      _drawLabel(
        canvas,
        object,
        p[4],
        selected,
      );
    }
  }

  void _drawSphere(
    Canvas canvas,
    Model3D object,
    Offset center,
    double scale,
    bool selected,
  ) {
    final sphereCenter = projectPoint(
      object.x + object.width / 2,
      object.y + object.depth / 2,
      object.z + object.height / 2,
      center,
      rotation,
      scale,
    );

    final radius = object.width * scale * 0.5;

    final spherePaint = Paint()
      ..shader = RadialGradient(
        center: const Alignment(-0.35, -0.4),
        colors: [
          Color.lerp(object.color, Colors.white, 0.55)!,
          object.color,
          Color.lerp(object.color, Colors.black, 0.45)!,
        ],
      ).createShader(
        Rect.fromCircle(
          center: sphereCenter,
          radius: radius,
        ),
      );

    canvas.drawCircle(
      sphereCenter,
      radius,
      spherePaint,
    );

    if (selected) {
      canvas.drawCircle(
        sphereCenter,
        radius + 2,
        Paint()
          ..color = Colors.white
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2,
      );
    }

    if (showDimensions) {
      _drawLabel(
        canvas,
        object,
        sphereCenter + Offset(0, -radius - 5),
        selected,
      );
    }
  }

  void _drawLabel(
    Canvas canvas,
    Model3D object,
    Offset anchor,
    bool selected,
  ) {
    final text = TextPainter(
      text: TextSpan(
        text: '${object.name}\n'
            '${object.width.toStringAsFixed(2)} × '
            '${object.depth.toStringAsFixed(2)} × '
            '${object.height.toStringAsFixed(2)} m',
        style: TextStyle(
          color: selected ? Colors.white : Colors.white70,
          fontSize: 9,
          fontWeight: FontWeight.bold,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout(maxWidth: 150);

    text.paint(
      canvas,
      anchor + Offset(0, -text.height),
    );
  }

  void _polygon(
    Canvas canvas,
    List<Offset> points,
    Paint fill,
    Paint edge,
  ) {
    final path = Path()
      ..moveTo(points[0].dx, points[0].dy);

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
