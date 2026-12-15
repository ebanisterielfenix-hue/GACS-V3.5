
import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';

enum CadMode { select, wall, door, window, dimension, erase }
enum CadView { twoD, threeD }

enum CadLayer { walls, doors, windows, dimensions }

class CadElement {
  final String id;
  final CadMode type;
  Offset start;
  Offset end;
  bool visible;

  CadElement({
    required this.id,
    required this.type,
    required this.start,
    required this.end,
    this.visible = true,
  });

  CadElement copy() => CadElement(
        id: id,
        type: type,
        start: start,
        end: end,
        visible: visible,
      );
}

class CadModule extends StatefulWidget {
  const CadModule({super.key});

  @override
  State<CadModule> createState() => _CadModuleState();
}

class _CadModuleState extends State<CadModule> {
  static const gold = Color(0xFFFFD700);
  static const background = Color(0xFF101010);
  static const gridSize = 20.0;
  static const pixelsPerMeter = 50.0;

  final List<CadElement> elements = [];
  final List<List<CadElement>> undoStack = [];

  CadMode mode = CadMode.wall;
  CadView view = CadView.twoD;

  final Set<CadLayer> hiddenLayers = {};

  Offset? startPoint;
  Offset? currentPoint;
  Offset pan = Offset.zero;

  String? selectedId;
  String? clipboardId;

  double zoom = 1.0;
  double wallHeight = 3.0;
  double wallThickness = 0.15;

  int nextId = 1;

  CadLayer layerOf(CadMode type) {
    switch (type) {
      case CadMode.door:
        return CadLayer.doors;
      case CadMode.window:
        return CadLayer.windows;
      case CadMode.dimension:
        return CadLayer.dimensions;
      default:
        return CadLayer.walls;
    }
  }

  void saveUndo() {
    undoStack.add(elements.map((e) => e.copy()).toList());
    if (undoStack.length > 30) {
      undoStack.removeAt(0);
    }
  }

  void undo() {
    if (undoStack.isEmpty) return;
    setState(() {
      elements
        ..clear()
        ..addAll(undoStack.removeLast());
      selectedId = null;
    });
  }

  Offset snap(Offset point) {
    return Offset(
      (point.dx / gridSize).round() * gridSize,
      (point.dy / gridSize).round() * gridSize,
    );
  }

  Offset screenToWorld(Offset point) {
    return Offset(
      (point.dx - pan.dx) / zoom,
      (point.dy - pan.dy) / zoom,
    );
  }

  double get totalLength {
    return elements
        .where((e) => e.type == CadMode.wall)
        .fold<double>(
          0,
          (sum, e) => sum + (e.end - e.start).distance / pixelsPerMeter,
        );
  }

  double get area {
    final walls = elements.where((e) => e.type == CadMode.wall).toList();
    if (walls.length < 4) return 0;

    final xs = walls.expand((e) => [e.start.dx, e.end.dx]).toList();
    final ys = walls.expand((e) => [e.start.dy, e.end.dy]).toList();

    final width = (xs.reduce(math.max) - xs.reduce(math.min)) /
        pixelsPerMeter;
    final height = (ys.reduce(math.max) - ys.reduce(math.min)) /
        pixelsPerMeter;

    return width * height;
  }

  void beginDrawing(Offset screenPoint) {
    final point = snap(screenToWorld(screenPoint));

    if (mode == CadMode.select || mode == CadMode.erase) {
      final found = hitTest(point);

      if (mode == CadMode.erase) {
        if (found != null) {
          saveUndo();
          setState(() {
            elements.removeWhere((e) => e.id == found.id);
            selectedId = null;
          });
        }
      } else {
        setState(() {
          selectedId = found?.id;
        });
      }
      return;
    }

    setState(() {
      startPoint = point;
      currentPoint = point;
    });
  }

  void updateDrawing(Offset screenPoint) {
    if (startPoint == null) return;
    setState(() {
      currentPoint = snap(screenToWorld(screenPoint));
    });
  }

  void finishDrawing() {
    if (startPoint == null || currentPoint == null) return;

    if ((currentPoint! - startPoint!).distance > 5) {
      saveUndo();
      setState(() {
        final element = CadElement(
          id: 'GACS-${nextId++}',
          type: mode,
          start: startPoint!,
          end: currentPoint!,
        );
        elements.add(element);
        selectedId = element.id;
      });
    }

    setState(() {
      startPoint = null;
      currentPoint = null;
    });
  }

  CadElement? hitTest(Offset point) {
    for (final e in elements.reversed) {
      if (hiddenLayers.contains(layerOf(e.type))) continue;

      final distance = _distanceToSegment(point, e.start, e.end);
      if (distance < 15) return e;
    }
    return null;
  }

  double _distanceToSegment(Offset p, Offset a, Offset b) {
    final dx = b.dx - a.dx;
    final dy = b.dy - a.dy;
    final length = dx * dx + dy * dy;

    if (length == 0) return (p - a).distance;

    final t = (((p.dx - a.dx) * dx + (p.dy - a.dy) * dy) / length)
        .clamp(0.0, 1.0);

    final projection = Offset(a.dx + t * dx, a.dy + t * dy);
    return (p - projection).distance;
  }

  void deleteSelected() {
    if (selectedId == null) return;
    saveUndo();
    setState(() {
      elements.removeWhere((e) => e.id == selectedId);
      selectedId = null;
    });
  }

  void copySelected() {
    final original = elements.where((e) => e.id == selectedId).firstOrNull;
    if (original == null) return;

    saveUndo();
    setState(() {
      final copy = original.copy()
        ..start += const Offset(20, 20)
        ..end += const Offset(20, 20);
      copyId(copy);
      elements.add(copy);
      selectedId = copy.id;
    });
  }

  void copyId(CadElement element) {
    element = CadElement(
      id: 'GACS-${nextId++}',
      type: element.type,
      start: element.start,
      end: element.end,
      visible: element.visible,
    );
  }

  void moveSelected(Offset delta) {
    if (selectedId == null) return;
    saveUndo();
    setState(() {
      for (final e in elements) {
        if (e.id == selectedId) {
          e.start += delta;
          e.end += delta;
        }
      }
    });
  }

  void clearPlan() {
    if (elements.isEmpty) return;
    saveUndo();
    setState(() {
      elements.clear();
      selectedId = null;
    });
  }

  void toggleLayer(CadLayer layer) {
    setState(() {
      if (hiddenLayers.contains(layer)) {
        hiddenLayers.remove(layer);
      } else {
        hiddenLayers.add(layer);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: const Color(0xFF202020),
        foregroundColor: gold,
        title: const Text(
          'GACS CAD 2D + 3D',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            tooltip: 'Deshacer',
            onPressed: undoStack.isEmpty ? null : undo,
            icon: const Icon(Icons.undo),
          ),
          IconButton(
            tooltip: 'Borrar plano',
            onPressed: clearPlan,
            icon: const Icon(Icons.delete_outline),
          ),
        ],
      ),
      body: Column(
        children: [
          _viewSelector(),
          if (view == CadView.twoD) _toolbar(),
          Expanded(
            child: Container(
              margin: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                border: Border.all(color: gold),
                borderRadius: BorderRadius.circular(8),
              ),
              clipBehavior: Clip.antiAlias,
              child: view == CadView.twoD ? _canvas2D() : _canvas3D(),
            ),
          ),
          if (view == CadView.twoD) _layers(),
          _information(),
        ],
      ),
      bottomNavigationBar: view == CadView.twoD ? _editBar() : null,
    );
  }

  Widget _viewSelector() {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Row(
        children: [
          Expanded(child: _viewButton('PLANO 2D', CadView.twoD)),
          const SizedBox(width: 8),
          Expanded(child: _viewButton('MODELO 3D', CadView.threeD)),
        ],
      ),
    );
  }

  Widget _viewButton(String text, CadView target) {
    final active = view == target;
    return ElevatedButton(
      onPressed: () => setState(() => view = target),
      style: ElevatedButton.styleFrom(
        backgroundColor: active ? gold : Colors.grey.shade900,
        foregroundColor: active ? Colors.black : gold,
      ),
      child: Text(text),
    );
  }

  Widget _toolbar() {
    final tools = [
      (CadMode.select, Icons.ads_click, 'Seleccionar'),
      (CadMode.wall, Icons.rectangle_outlined, 'Muro'),
      (CadMode.door, Icons.door_front_door, 'Puerta'),
      (CadMode.window, Icons.window, 'Ventana'),
      (CadMode.dimension, Icons.straighten, 'Cota'),
      (CadMode.erase, Icons.delete, 'Borrar'),
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: tools.map((tool) {
          final active = mode == tool.$1;
          return Padding(
            padding: const EdgeInsets.all(3),
            child: OutlinedButton.icon(
              onPressed: () => setState(() => mode = tool.$1),
              icon: Icon(tool.$2, size: 17),
              label: Text(tool.$3),
              style: OutlinedButton.styleFrom(
                foregroundColor: active ? gold : Colors.white,
                side: BorderSide(color: active ? gold : Colors.grey),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _canvas2D() {
    return LayoutBuilder(
      builder: (context, constraints) {
        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onScaleStart: (details) {
            if (details.pointerCount == 1) {
              beginDrawing(details.localFocalPoint);
            }
          },
          onScaleUpdate: (details) {
            if (details.pointerCount > 1) {
              setState(() {
                zoom = (zoom * details.scale).clamp(0.4, 3.0);
              });
            } else {
              updateDrawing(details.localFocalPoint);
            }
          },
          onScaleEnd: (_) => finishDrawing(),
          child: CustomPaint(
            size: Size(constraints.maxWidth, constraints.maxHeight),
            painter: Cad2DPainter(
              elements: elements,
              hiddenLayers: hiddenLayers,
              selectedId: selectedId,
              start: startPoint,
              end: currentPoint,
              zoom: zoom,
              pan: pan,
              gridSize: gridSize,
            ),
          ),
        );
      },
    );
  }

  Widget _canvas3D() {
    return LayoutBuilder(
      builder: (context, constraints) {
        return CustomPaint(
          size: Size(constraints.maxWidth, constraints.maxHeight),
          painter: Cad3DPainter(
            elements: elements,
            hiddenLayers: hiddenLayers,
            wallHeight: wallHeight,
            wallThickness: wallThickness,
          ),
        );
      },
    );
  }

  Widget _layers() {
    final layers = [
      (CadLayer.walls, 'Muros'),
      (CadLayer.doors, 'Puertas'),
      (CadLayer.windows, 'Ventanas'),
      (CadLayer.dimensions, 'Cotas'),
    ];

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Wrap(
        spacing: 6,
        children: layers.map((layer) {
          final visible = !hiddenLayers.contains(layer.$1);
          return FilterChip(
            label: Text(layer.$2),
            selected: visible,
            onSelected: (_) => toggleLayer(layer.$1),
            selectedColor: gold,
            backgroundColor: Colors.grey.shade900,
            labelStyle: TextStyle(
              color: visible ? Colors.black : Colors.white,
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _editBar() {
    return BottomAppBar(
      color: const Color(0xFF202020),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          IconButton(
            tooltip: 'Copiar',
            onPressed: copySelected,
            icon: const Icon(Icons.copy, color: gold),
          ),
          IconButton(
            tooltip: 'Eliminar',
            onPressed: deleteSelected,
            icon: const Icon(Icons.delete, color: gold),
          ),
          IconButton(
            tooltip: 'Acercar',
            onPressed: () => setState(() {
              zoom = (zoom * 1.2).clamp(0.4, 3.0);
            }),
            icon: const Icon(Icons.zoom_in, color: gold),
          ),
          IconButton(
            tooltip: 'Alejar',
            onPressed: () => setState(() {
              zoom = (zoom / 1.2).clamp(0.4, 3.0);
            }),
            icon: const Icon(Icons.zoom_out, color: gold),
          ),
        ],
      ),
    );
  }

  Widget _information() {
    return Container(
      width: double.infinity,
      color: const Color(0xFF202020),
      padding: const EdgeInsets.all(10),
      child: Wrap(
        spacing: 18,
        runSpacing: 5,
        children: [
          _info('Elementos', '${elements.length}'),
          _info('Muros', '${elements.where((e) => e.type == CadMode.wall).length}'),
          _info('Longitud', '${totalLength.toStringAsFixed(2)} m'),
          _info('Área aprox.', '${area.toStringAsFixed(2)} m²'),
          _info('Escala', '1 m = 50 px'),
        ],
      ),
    );
  }

  Widget _info(String label, String value) {
    return Text(
      '$label: $value',
      style: const TextStyle(color: gold, fontSize: 12),
    );
  }
}

class Cad2DPainter extends CustomPainter {
  final List<CadElement> elements;
  final Set<CadLayer> hiddenLayers;
  final String? selectedId;
  final Offset? start;
  final Offset? end;
  final double zoom;
  final Offset pan;
  final double gridSize;

  Cad2DPainter({
    required this.elements,
    required this.hiddenLayers,
    required this.selectedId,
    required this.start,
    required this.end,
    required this.zoom,
    required this.pan,
    required this.gridSize,
  });

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(
      Offset.zero & size,
      Paint()..color = const Color(0xFF181818),
    );

    canvas.save();
    canvas.translate(pan.dx, pan.dy);
    canvas.scale(zoom);

    final grid = Paint()
      ..color = const Color(0xFF353535)
      ..strokeWidth = 0.5;

    for (double x = -size.width; x < size.width * 2; x += gridSize) {
      canvas.drawLine(Offset(x, -size.height), Offset(x, size.height * 2), grid);
    }

    for (double y = -size.height; y < size.height * 2; y += gridSize) {
      canvas.drawLine(Offset(-size.width, y), Offset(size.width * 2, y), grid);
    }

    for (final e in elements) {
      if (hiddenLayers.contains(_layer(e.type))) continue;

      final color = e.id == selectedId ? Colors.orange : _color(e.type);
      final paint = Paint()
        ..color = color
        ..strokeWidth = e.type == CadMode.wall ? 7 : 3
        ..strokeCap = StrokeCap.square;

      canvas.drawLine(e.start, e.end, paint);

      if (e.type == CadMode.dimension) {
        _text(canvas, '${((e.end - e.start).distance / 50).toStringAsFixed(2)} m',
            (e.start + e.end) / 2, Colors.white);
      }

      if (e.type == CadMode.door) {
        final rect = Rect.fromPoints(e.start, e.end).inflate(8);
        canvas.drawArc(rect, 0, math.pi / 2, false, paint..style = PaintingStyle.stroke);
      }
    }

    if (start != null && end != null) {
      canvas.drawLine(
        start!,
        end!,
        Paint()
          ..color = Colors.greenAccent
          ..strokeWidth = 4,
      );
    }

    canvas.restore();
  }

  static CadLayer _layer(CadMode mode) {
    switch (mode) {
      case CadMode.door:
        return CadLayer.doors;
      case CadMode.window:
        return CadLayer.windows;
      case CadMode.dimension:
        return CadLayer.dimensions;
      default:
        return CadLayer.walls;
    }
  }

  static Color _color(CadMode mode) {
    switch (mode) {
      case CadMode.door:
        return Colors.lightBlueAccent;
      case CadMode.window:
        return Colors.cyanAccent;
      case CadMode.dimension:
        return Colors.white;
      default:
        return const Color(0xFFFFD700);
    }
  }

  void _text(Canvas canvas, String value, Offset position, Color color) {
    final painter = TextPainter(
      text: TextSpan(
        text: value,
        style: TextStyle(color: color, fontSize: 12),
      ),
      textDirection: TextDirection.ltr,
    );
    painter.layout();
    painter.paint(canvas, position);
  }

  @override
  bool shouldRepaint(covariant Cad2DPainter oldDelegate) => true;
}

class Cad3DPainter extends CustomPainter {
  final List<CadElement> elements;
  final Set<CadLayer> hiddenLayers;
  final double wallHeight;
  final double wallThickness;

  Cad3DPainter({
    required this.elements,
    required this.hiddenLayers,
    required this.wallHeight,
    required this.wallThickness,
  });

  Offset project(double x, double y, double z, Size size) {
    const scale = 30.0;
    return Offset(
      size.width / 2 + (x - y) * scale,
      size.height * 0.65 + (x + y) * scale * 0.45 - z * 30,
    );
  }

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(
      Offset.zero & size,
      Paint()..color = const Color(0xFF181818),
    );

    final floor = Path()
      ..moveTo(size.width / 2, size.height * 0.15)
      ..lineTo(size.width * 0.9, size.height * 0.52)
      ..lineTo(size.width / 2, size.height * 0.88)
      ..lineTo(size.width * 0.1, size.height * 0.52)
      ..close();

    canvas.drawPath(floor, Paint()..color = const Color(0xFF292929));

    for (final e in elements) {
      if (e.type != CadMode.wall ||
          hiddenLayers.contains(CadLayer.walls)) {
        continue;
      }

      final a = Offset(e.start.dx / 50, e.start.dy / 50);
      final b = Offset(e.end.dx / 50, e.end.dy / 50);

      final dx = b.dx - a.dx;
      final dy = b.dy - a.dy;
      final length = math.sqrt(dx * dx + dy * dy);
      if (length == 0) continue;

      final nx = -dy / length * wallThickness / 2;
      final ny = dx / length * wallThickness / 2;

      final p1 = project(a.dx + nx, a.dy + ny, 0, size);
      final p2 = project(b.dx + nx, b.dy + ny, 0, size);
      final p3 = project(b.dx + nx, b.dy + ny, wallHeight, size);
      final p4 = project(a.dx + nx, a.dy + ny, wallHeight, size);

      final path = Path()
        ..moveTo(p1.dx, p1.dy)
        ..lineTo(p2.dx, p2.dy)
        ..lineTo(p3.dx, p3.dy)
        ..lineTo(p4.dx, p4.dy)
        ..close();

      canvas.drawPath(path, Paint()..color = const Color(0xFFFFD700));
      canvas.drawPath(
        path,
        Paint()
          ..color = Colors.white
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1,
      );
    }

    if (elements.isEmpty) {
      final painter = TextPainter(
        text: const TextSpan(
          text: 'Dibuja muros en el modo 2D',
          style: TextStyle(color: Colors.white70, fontSize: 16),
        ),
        textDirection: TextDirection.ltr,
      );
      painter.layout();
      painter.paint(
        canvas,
        Offset(
          (size.width - painter.width) / 2,
          size.height / 2,
        ),
      );
    }
  }

  @override
  bool shouldRepaint(covariant Cad3DPainter oldDelegate) => true;
}
