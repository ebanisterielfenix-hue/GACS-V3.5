import 'dart:math' as math;
import 'package:flutter/material.dart';

enum CadMode {
  select,
  wall,
  line,
  door,
  window,
  dimension,
  rectangle,
  circle,
  erase,
}

enum CadView { twoD, threeD }

enum CadLayer { walls, doors, windows, dimensions, geometry }

class CadElement {
  final String id;
  final CadMode type;
  Offset start;
  Offset end;
  bool visible;
  bool locked;
  String layer;
  String name;

  CadElement({
    required this.id,
    required this.type,
    required this.start,
    required this.end,
    this.visible = true,
    this.locked = false,
    String? layer,
    String? name,
  })  : layer = layer ?? cadLayerName(type),
        name = name ?? '${type.name} $id';

  CadElement copy() => CadElement(
        id: id,
        type: type,
        start: start,
        end: end,
        visible: visible,
        locked: locked,
        layer: layer,
        name: name,
      );

  double get length => (end - start).distance / 50.0;
  double get width => (end.dx - start.dx).abs() / 50.0;
  double get height => (end.dy - start.dy).abs() / 50.0;
}

String cadLayerName(CadMode mode) {
  switch (mode) {
    case CadMode.wall:
      return 'Muros';
    case CadMode.door:
      return 'Puertas';
    case CadMode.window:
      return 'Ventanas';
    case CadMode.dimension:
      return 'Cotas';
    default:
      return 'Geometría';
  }
}

class CadModule extends StatefulWidget {
  const CadModule({super.key});

  @override
  State<CadModule> createState() => _CadModuleState();
}

class _CadModuleState extends State<CadModule> {
  static const gold = Color(0xFFFFD700);
  static const bg = Color(0xFF101010);
  static const pixelsPerMeter = 50.0;
  static const gridSize = 10.0;

  final List<CadElement> elements = [];
  final List<List<CadElement>> undoStack = [];
  final List<List<CadElement>> redoStack = [];
  final Set<String> hiddenLayers = {};

  final Map<String, Color> layerColors = {
    'Muros': const Color(0xFFFFD700),
    'Puertas': const Color(0xFF42A5F5),
    'Ventanas': const Color(0xFF26C6DA),
    'Cotas': Colors.white,
    'Geometría': const Color(0xFFB0BEC5),
  };

  CadMode mode = CadMode.wall;
  CadView view = CadView.twoD;

  String? selectedId;
  Offset? drawStart;
  Offset? drawEnd;
  Offset pan = Offset.zero;
  Offset? gestureStartPan;
  double zoom = 1;
  double gestureStartZoom = 1;

  int nextId = 1;

  double wallHeight = 3;
  double wallThickness = 0.15;

  bool snapEnabled = true;
  bool gridVisible = true;
  bool dimensionsVisible = true;

  bool _draggingSelection = false;
  Offset? _lastWorldPoint;
  bool _historyForDragSaved = false;

  CadElement? get selected {
    for (final e in elements) {
      if (e.id == selectedId) return e;
    }
    return null;
  }

  double get totalWallLength => elements
      .where((e) => e.type == CadMode.wall)
      .fold(0.0, (sum, e) => sum + e.length);

  double get approximateArea {
    final walls = elements.where((e) => e.type == CadMode.wall).toList();
    if (walls.isEmpty) return 0;

    final xs = walls.expand((e) => [e.start.dx, e.end.dx]).toList();
    final ys = walls.expand((e) => [e.start.dy, e.end.dy]).toList();

    final w = (xs.reduce(math.max) - xs.reduce(math.min)) /
        pixelsPerMeter;

    final h = (ys.reduce(math.max) - ys.reduce(math.min)) /
        pixelsPerMeter;

    return w * h;
  }

  void _saveHistory() {
    undoStack.add(elements.map((e) => e.copy()).toList());

    if (undoStack.length > 80) {
      undoStack.removeAt(0);
    }

    redoStack.clear();
  }

  void _undo() {
    if (undoStack.isEmpty) return;

    setState(() {
      redoStack.add(elements.map((e) => e.copy()).toList());

      elements
        ..clear()
        ..addAll(undoStack.removeLast().map((e) => e.copy()));

      selectedId = null;
    });
  }

  void _redo() {
    if (redoStack.isEmpty) return;

    setState(() {
      undoStack.add(elements.map((e) => e.copy()).toList());

      elements
        ..clear()
        ..addAll(redoStack.removeLast().map((e) => e.copy()));

      selectedId = null;
    });
  }

  Offset _screenToWorld(Offset p) {
    return (p - pan) / zoom;
  }

  Offset _snap(Offset p) {
    if (!snapEnabled) return p;

    return Offset(
      (p.dx / gridSize).round() * gridSize,
      (p.dy / gridSize).round() * gridSize,
    );
  }

  CadElement? _hitTest(Offset p) {
    for (final e in elements.reversed) {
      if (!e.visible || hiddenLayers.contains(e.layer) || e.locked) {
        continue;
      }

      if (_distanceToSegment(p, e.start, e.end) <= 12 / zoom) {
        return e;
      }

      if (e.type == CadMode.rectangle ||
          e.type == CadMode.circle) {
        final rect = Rect.fromPoints(e.start, e.end).inflate(10 / zoom);

        if (rect.contains(p)) return e;
      }
    }

    return null;
  }

  double _distanceToSegment(
    Offset p,
    Offset a,
    Offset b,
  ) {
    final d = b - a;
    final len2 = d.dx * d.dx + d.dy * d.dy;

    if (len2 == 0) return (p - a).distance;

    final t = (
      ((p.dx - a.dx) * d.dx +
       (p.dy - a.dy) * d.dy) / len2
    ).clamp(0.0, 1.0);

    return (p - (a + d * t)).distance;
  }

  void _begin(Offset screenPoint) {
    final world = _snap(_screenToWorld(screenPoint));

    if (mode == CadMode.select) {
      final hit = _hitTest(world);

      setState(() {
        selectedId = hit?.id;
        _draggingSelection = hit != null;
        _lastWorldPoint = world;
        _historyForDragSaved = false;
      });

      return;
    }

    if (mode == CadMode.erase) {
      final hit = _hitTest(world);

      if (hit != null) {
        _saveHistory();

        setState(() {
          elements.removeWhere((e) => e.id == hit.id);
          selectedId = null;
        });
      }

      return;
    }

    setState(() {
      drawStart = world;
      drawEnd = world;
    });
  }

  void _update(Offset screenPoint) {
    final world = _snap(_screenToWorld(screenPoint));

    if (drawStart != null) {
      setState(() => drawEnd = world);
      return;
    }

    if (_draggingSelection &&
        selected != null &&
        _lastWorldPoint != null) {
      if (!_historyForDragSaved) {
        _saveHistory();
        _historyForDragSaved = true;
      }

      final delta = world - _lastWorldPoint!;

      setState(() {
        selected!
          ..start += delta
          ..end += delta;

        _lastWorldPoint = world;
      });
    }
  }

  void _finish() {
    if (drawStart != null && drawEnd != null) {
      final a = drawStart!;
      final b = drawEnd!;

      if ((b - a).distance >= 3) {
        _saveHistory();

        final item = CadElement(
          id: 'GACS-${nextId++}',
          type: mode,
          start: a,
          end: b,
        );

        setState(() {
          elements.add(item);
          selectedId = item.id;
        });
      }
    }

    setState(() {
      drawStart = null;
      drawEnd = null;
      _draggingSelection = false;
      _lastWorldPoint = null;
      _historyForDragSaved = false;
    });
  }  void _addPreset(CadMode type) {
    _saveHistory();

    final offset = Offset(
      100 + (elements.length % 5) * 25,
      100 + (elements.length % 7) * 25,
    );

    final end = switch (type) {
      CadMode.wall => offset + const Offset(200, 0),
      CadMode.door => offset + const Offset(45, 0),
      CadMode.window => offset + const Offset(75, 0),
      CadMode.dimension => offset + const Offset(150, 0),
      CadMode.circle => offset + const Offset(80, 80),
      CadMode.rectangle => offset + const Offset(150, 100),
      _ => offset + const Offset(100, 0),
    };

    final item = CadElement(
      id: 'GACS-${nextId++}',
      type: type,
      start: offset,
      end: end,
    );

    setState(() {
      elements.add(item);
      selectedId = item.id;
    });
  }

  void _deleteSelected() {
    if (selected == null || selected!.locked) return;

    _saveHistory();

    setState(() {
      elements.removeWhere((e) => e.id == selectedId);
      selectedId = null;
    });
  }

  void _duplicateSelected() {
    final source = selected;
    if (source == null) return;

    _saveHistory();

    final copy = source.copy()
      ..start += const Offset(20, 20)
      ..end += const Offset(20, 20);

    final duplicate = CadElement(
      id: 'GACS-${nextId++}',
      type: copy.type,
      start: copy.start,
      end: copy.end,
      visible: copy.visible,
      locked: copy.locked,
      layer: copy.layer,
      name: '${copy.name} copia',
    );

    setState(() {
      elements.add(duplicate);
      selectedId = duplicate.id;
    });
  }

  void _toggleLayer(String layer) {
    setState(() {
      if (hiddenLayers.contains(layer)) {
        hiddenLayers.remove(layer);
      } else {
        hiddenLayers.add(layer);
      }
    });
  }

  void _toggleSelectedLock() {
    if (selected == null) return;

    setState(() {
      selected!.locked = !selected!.locked;
    });
  }

  void _editSelected() {
    final item = selected;
    if (item == null) return;

    final fields = [
      TextEditingController(text: item.name),
      TextEditingController(
        text: (item.start.dx / 50).toStringAsFixed(3),
      ),
      TextEditingController(
        text: (item.start.dy / 50).toStringAsFixed(3),
      ),
      TextEditingController(
        text: (item.end.dx / 50).toStringAsFixed(3),
      ),
      TextEditingController(
        text: (item.end.dy / 50).toStringAsFixed(3),
      ),
    ];

    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF242424),
        title: const Text(
          'Propiedades CAD',
          style: TextStyle(color: gold),
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: List.generate(fields.length, (i) {
              const labels = [
                'Nombre',
                'Inicio X (m)',
                'Inicio Y (m)',
                'Final X (m)',
                'Final Y (m)',
              ];

              return TextField(
                controller: fields[i],
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  labelText: labels[i],
                  labelStyle: const TextStyle(color: gold),
                ),
              );
            }),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              final values = fields.skip(1).map(
                (c) => double.tryParse(
                  c.text.trim().replaceAll(',', '.'),
                ),
              ).toList();

              if (values.any((v) => v == null)) return;

              _saveHistory();

              setState(() {
                item.name = fields[0].text.trim().isEmpty
                    ? item.name
                    : fields[0].text.trim();

                item.start = Offset(
                  values[0]! * 50,
                  values[1]! * 50,
                );

                item.end = Offset(
                  values[2]! * 50,
                  values[3]! * 50,
                );
              });

              Navigator.pop(ctx);
            },
            child: const Text('Guardar'),
          ),
        ],
      ),
    ).whenComplete(() {
      for (final c in fields) {
        c.dispose();
      }
    });
  }

  void _clear() {
    if (elements.isEmpty) return;

    _saveHistory();

    setState(() {
      elements.clear();
      selectedId = null;
    });
  }

  void _zoomBy(double factor) {
    setState(() {
      zoom = (zoom * factor).clamp(0.2, 8.0);
    });
  }

  Widget _tool(
    CadMode tool,
    IconData icon,
    String label,
  ) {
    final active = mode == tool;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 3),
      child: OutlinedButton.icon(
        onPressed: () => setState(() => mode = tool),
        icon: Icon(icon, size: 17),
        label: Text(label),
        style: OutlinedButton.styleFrom(
          foregroundColor: active ? gold : Colors.white,
          side: BorderSide(
            color: active ? gold : Colors.white24,
          ),
        ),
      ),
    );
  }

  Widget _action(
    IconData icon,
    String tip,
    VoidCallback? onTap,
  ) {
    return IconButton(
      tooltip: tip,
      onPressed: onTap,
      icon: Icon(icon, color: gold),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: gold,
        title: const Text('GACS CAD ULTRA PLUS'),
        actions: [
          _action(
            Icons.undo,
            'Deshacer',
            undoStack.isEmpty ? null : _undo,
          ),
          _action(
            Icons.redo,
            'Rehacer',
            redoStack.isEmpty ? null : _redo,
          ),
          _action(
            Icons.copy,
            'Duplicar',
            _duplicateSelected,
          ),
          _action(
            Icons.delete_outline,
            'Eliminar',
            _deleteSelected,
          ),
          _action(
            Icons.delete_sweep,
            'Limpiar',
            _clear,
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(7),
            child: Row(
              children: [
                Expanded(
                  child: _viewButton('CAD 2D', CadView.twoD),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _viewButton('VISTA 3D', CadView.threeD),
                ),
              ],
            ),
          ),

          if (view == CadView.twoD)
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _tool(
                    CadMode.select,
                    Icons.ads_click,
                    'Seleccionar',
                  ),
                  _tool(
                    CadMode.wall,
                    Icons.horizontal_rule,
                    'Muro',
                  ),
                  _tool(
                    CadMode.door,
                    Icons.door_front_door,
                    'Puerta',
                  ),
                  _tool(
                    CadMode.window,
                    Icons.window,
                    'Ventana',
                  ),
                  _tool(
                    CadMode.line,
                    Icons.show_chart,
                    'Línea',
                  ),
                  _tool(
                    CadMode.rectangle,
                    Icons.rectangle_outlined,
                    'Rectángulo',
                  ),
                  _tool(
                    CadMode.circle,
                    Icons.circle_outlined,
                    'Círculo',
                  ),
                  _tool(
                    CadMode.dimension,
                    Icons.straighten,
                    'Cota',
                  ),
                  _tool(
                    CadMode.erase,
                    Icons.delete,
                    'Borrar',
                  ),
                ],
              ),
            ),

          Expanded(
            child: Container(
              margin: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                border: Border.all(color: gold),
                borderRadius: BorderRadius.circular(8),
              ),
              clipBehavior: Clip.antiAlias,
              child: view == CadView.twoD
                  ? _canvas2D()
                  : _canvas3D(),
            ),
          ),

          if (view == CadView.twoD) _layersPanel(),

          if (selected != null) _selectionPanel(),

          _statusPanel(),
        ],
      ),
      bottomNavigationBar:
          view == CadView.twoD ? _bottomTools() : null,
    );
  }

  Widget _viewButton(String text, CadView target) {
    final active = view == target;

    return ElevatedButton(
      onPressed: () => setState(() => view = target),
      style: ElevatedButton.styleFrom(
        backgroundColor:
            active ? gold : const Color(0xFF292929),
        foregroundColor: active ? Colors.black : gold,
      ),
      child: Text(text),
    );
  }

  Widget _canvas2D() {
    return LayoutBuilder(
      builder: (context, constraints) {
        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onScaleStart: (d) {
            gestureStartZoom = zoom;
            gestureStartPan = pan;

            if (d.pointerCount == 1) {
              _begin(d.localFocalPoint);
            }
          },
          onScaleUpdate: (d) {
            if (d.pointerCount > 1) {
              setState(() {
                zoom = (
                  gestureStartZoom * d.scale
                ).clamp(0.2, 8.0);

                final base = gestureStartPan ?? pan;
                pan = base + d.focalPointDelta;
              });
            } else {
              _update(d.localFocalPoint);
            }
          },
          onScaleEnd: (_) => _finish(),
          child: CustomPaint(
            size: Size(
              constraints.maxWidth,
              constraints.maxHeight,
            ),
            painter: Cad2DPainter(
              elements: elements,
              hiddenLayers: hiddenLayers,
              selectedId: selectedId,
              previewStart: drawStart,
              previewEnd: drawEnd,
              zoom: zoom,
              pan: pan,
              gridSize: gridSize,
              gridVisible: gridVisible,
              dimensionsVisible: dimensionsVisible,
              layerColors: layerColors,
            ),
          ),
        );
      },
    );
  }

  Widget _canvas3D() {
    return CustomPaint(
      size: Size.infinite,
      painter: Cad3DPainter(
        elements: elements,
        hiddenLayers: hiddenLayers,
        wallHeight: wallHeight,
        wallThickness: wallThickness,
      ),
    );
  }

  Widget _layersPanel() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 4,
      ),
      child: Wrap(
        spacing: 5,
        children: [
          'Muros',
          'Puertas',
          'Ventanas',
          'Cotas',
          'Geometría',
        ].map((layer) {
          final visible = !hiddenLayers.contains(layer);

          return FilterChip(
            label: Text(layer),
            selected: visible,
            onSelected: (_) => _toggleLayer(layer),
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

  Widget _selectionPanel() {
    final item = selected!;

    return Container(
      width: double.infinity,
      color: const Color(0xFF202020),
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 5,
      ),
      child: Wrap(
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 5,
        children: [
          Text(
            '${item.name} · ${item.length.toStringAsFixed(2)} m',
            style: const TextStyle(color: gold),
          ),
          TextButton.icon(
            onPressed: _editSelected,
            icon: const Icon(Icons.edit, size: 16),
            label: const Text('Propiedades'),
          ),
          TextButton.icon(
            onPressed: _toggleSelectedLock,
            icon: Icon(
              item.locked ? Icons.lock_open : Icons.lock,
              size: 16,
            ),
            label: Text(
              item.locked ? 'Desbloquear' : 'Bloquear',
            ),
          ),
        ],
      ),
    );
  }

  Widget _bottomTools() {
    return BottomAppBar(
      color: const Color(0xFF202020),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _action(
            Icons.zoom_in,
            'Acercar',
            () => _zoomBy(1.2),
          ),
          _action(
            Icons.zoom_out,
            'Alejar',
            () => _zoomBy(1 / 1.2),
          ),
          _action(
            Icons.grid_4x4,
            'Cuadrícula',
            () => setState(
              () => gridVisible = !gridVisible,
            ),
          ),
          _action(
            Icons.grid_on,
            'Ajuste a rejilla',
            () => setState(
              () => snapEnabled = !snapEnabled,
            ),
          ),
          _action(
            Icons.straighten,
            'Mostrar cotas',
            () => setState(
              () => dimensionsVisible = !dimensionsVisible,
            ),
          ),
        ],
      ),
    );
  }

  Widget _statusPanel() {
    return Container(
      width: double.infinity,
      color: const Color(0xFF202020),
      padding: const EdgeInsets.all(9),
      child: Wrap(
        spacing: 15,
        runSpacing: 4,
        children: [
          _stat('Objetos', '${elements.length}'),
          _stat(
            'Muros',
            '${elements.where((e) => e.type == CadMode.wall).length}',
          ),
          _stat(
            'Longitud',
            '${totalWallLength.toStringAsFixed(2)} m',
          ),
          _stat(
            'Área envolvente',
            '${approximateArea.toStringAsFixed(2)} m²',
          ),
          _stat('Zoom', '${(zoom * 100).round()}%'),
          _stat('Snap', snapEnabled ? 'ON' : 'OFF'),
        ],
      ),
    );
  }

  Widget _stat(String label, String value) {
    return Text(
      '$label: $value',
      style: const TextStyle(
        color: gold,
        fontSize: 11,
      ),
    );
  }
}class Cad2DPainter extends CustomPainter {
  final List<CadElement> elements;
  final Set<String> hiddenLayers;
  final String? selectedId;
  final Offset? previewStart;
  final Offset? previewEnd;
  final double zoom;
  final Offset pan;
  final double gridSize;
  final bool gridVisible;
  final bool dimensionsVisible;
  final Map<String, Color> layerColors;

  Cad2DPainter({
    required this.elements,
    required this.hiddenLayers,
    required this.selectedId,
    required this.previewStart,
    required this.previewEnd,
    required this.zoom,
    required this.pan,
    required this.gridSize,
    required this.gridVisible,
    required this.dimensionsVisible,
    required this.layerColors,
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

    if (gridVisible) {
      _drawGrid(canvas, size);
    }

    for (final element in elements) {
      if (!element.visible ||
          hiddenLayers.contains(element.layer)) {
        continue;
      }

      final color = element.id == selectedId
          ? Colors.orangeAccent
          : (layerColors[element.layer] ?? Colors.white);

      _drawElement(
        canvas,
        element,
        color,
        element.id == selectedId,
      );
    }

    if (previewStart != null && previewEnd != null) {
      _drawElement(
        canvas,
        CadElement(
          id: 'preview',
          type: CadMode.line,
          start: previewStart!,
          end: previewEnd!,
        ),
        Colors.greenAccent,
        false,
      );
    }

    canvas.restore();
  }

  void _drawGrid(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF303030)
      ..strokeWidth = 0.5 / zoom;

    final left = -pan.dx / zoom - size.width;
    final right = (size.width - pan.dx) / zoom + size.width;
    final top = -pan.dy / zoom - size.height;
    final bottom = (size.height - pan.dy) / zoom + size.height;

    final x0 = (left / gridSize).floor() * gridSize;
    final y0 = (top / gridSize).floor() * gridSize;

    for (double x = x0; x < right; x += gridSize) {
      canvas.drawLine(
        Offset(x, top),
        Offset(x, bottom),
        paint,
      );
    }

    for (double y = y0; y < bottom; y += gridSize) {
      canvas.drawLine(
        Offset(left, y),
        Offset(right, y),
        paint,
      );
    }
  }

  void _drawElement(
    Canvas canvas,
    CadElement element,
    Color color,
    bool selected,
  ) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth =
          (element.type == CadMode.wall ? 7.0 : 2.0) / zoom
      ..strokeCap = StrokeCap.square;

    final a = element.start;
    final b = element.end;

    switch (element.type) {
      case CadMode.rectangle:
        canvas.drawRect(
          Rect.fromPoints(a, b),
          paint,
        );
        break;

      case CadMode.circle:
        final radius = (b - a).distance;
        canvas.drawCircle(a, radius, paint);
        break;

      case CadMode.door:
        canvas.drawLine(a, b, paint);

        final radius = (b - a).distance;

        if (radius > 0) {
          canvas.drawArc(
            Rect.fromCircle(
              center: a,
              radius: radius,
            ),
            0,
            math.pi / 2,
            false,
            paint,
          );
        }
        break;

      case CadMode.window:
        canvas.drawLine(a, b, paint);

        final direction = b - a;
        final normal = Offset(
          -direction.dy,
          direction.dx,
        );

        final offset = normal.distance == 0
            ? Offset.zero
            : normal / normal.distance * 4;

        canvas.drawLine(
          a + offset,
          b + offset,
          paint,
        );
        break;

      case CadMode.dimension:
        canvas.drawLine(a, b, paint);

        _drawArrow(canvas, a, b, color);
        _drawArrow(canvas, b, a, color);

        if (dimensionsVisible) {
          _drawText(
            canvas,
            '${element.length.toStringAsFixed(2)} m',
            (a + b) / 2 + const Offset(3, -16),
            color,
            12 / zoom,
          );
        }
        break;

      default:
        canvas.drawLine(a, b, paint);
    }

    if (selected) {
      final handles = [a, b];
      final handlePaint = Paint()..color = Colors.white;

      for (final point in handles) {
        canvas.drawRect(
          Rect.fromCenter(
            center: point,
            width: 8 / zoom,
            height: 8 / zoom,
          ),
          handlePaint,
        );
      }
    }
  }

  void _drawArrow(
    Canvas canvas,
    Offset from,
    Offset to,
    Color color,
  ) {
    final direction = to - from;

    if (direction.distance == 0) return;

    final angle = math.atan2(
      direction.dy,
      direction.dx,
    );

    const arrowSize = 8.0;

    final p1 = to -
        Offset(
          math.cos(angle - 0.45),
          math.sin(angle - 0.45),
        ) *
            arrowSize;

    final p2 = to -
        Offset(
          math.cos(angle + 0.45),
          math.sin(angle + 0.45),
        ) *
            arrowSize;

    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.5 / zoom;

    canvas.drawLine(to, p1, paint);
    canvas.drawLine(to, p2, paint);
  }

  void _drawText(
    Canvas canvas,
    String text,
    Offset position,
    Color color,
    double fontSize,
  ) {
    final painter = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          color: color,
          fontSize: fontSize,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();

    painter.paint(canvas, position);
  }

  @override
  bool shouldRepaint(
    covariant Cad2DPainter oldDelegate,
  ) {
    return true;
  }
}

class Cad3DPainter extends CustomPainter {
  final List<CadElement> elements;
  final Set<String> hiddenLayers;
  final double wallHeight;
  final double wallThickness;

  Cad3DPainter({
    required this.elements,
    required this.hiddenLayers,
    required this.wallHeight,
    required this.wallThickness,
  });

  Offset _project(
    double x,
    double y,
    double z,
    Size size,
  ) {
    const scale = 28.0;

    return Offset(
      size.width / 2 + (x - y) * scale,
      size.height * 0.62 +
          (x + y) * scale * 0.45 -
          z * scale,
    );
  }

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(
      Offset.zero & size,
      Paint()..color = const Color(0xFF181818),
    );

    final floor = Path()
      ..moveTo(
        size.width / 2,
        size.height * 0.12,
      )
      ..lineTo(
        size.width * 0.92,
        size.height * 0.50,
      )
      ..lineTo(
        size.width / 2,
        size.height * 0.88,
      )
      ..lineTo(
        size.width * 0.08,
        size.height * 0.50,
      )
      ..close();

    canvas.drawPath(
      floor,
      Paint()..color = const Color(0xFF292929),
    );

    canvas.drawPath(
      floor,
      Paint()
        ..color = Colors.white12
        ..style = PaintingStyle.stroke,
    );

    final walls = elements
        .where(
          (element) =>
              element.type == CadMode.wall &&
              element.visible &&
              !hiddenLayers.contains(element.layer),
        )
        .toList()
      ..sort(
        (a, b) => (a.start.dx + a.start.dy)
            .compareTo(b.start.dx + b.start.dy),
      );

    for (final wall in walls) {
      final a = Offset(
        wall.start.dx / 50,
        wall.start.dy / 50,
      );

      final b = Offset(
        wall.end.dx / 50,
        wall.end.dy / 50,
      );

      final dx = b.dx - a.dx;
      final dy = b.dy - a.dy;

      final length = math.sqrt(
        dx * dx + dy * dy,
      );

      if (length < 0.001) continue;

      final nx = -dy / length * wallThickness / 2;
      final ny = dx / length * wallThickness / 2;

      final p1 = _project(
        a.dx + nx,
        a.dy + ny,
        0,
        size,
      );

      final p2 = _project(
        b.dx + nx,
        b.dy + ny,
        0,
        size,
      );

      final p3 = _project(
        b.dx + nx,
        b.dy + ny,
        wallHeight,
        size,
      );

      final p4 = _project(
        a.dx + nx,
        a.dy + ny,
        wallHeight,
        size,
      );

      final q1 = _project(
        a.dx - nx,
        a.dy - ny,
        0,
        size,
      );

      final q2 = _project(
        b.dx - nx,
        b.dy - ny,
        0,
        size,
      );

      final q3 = _project(
        b.dx - nx,
        b.dy - ny,
        wallHeight,
        size,
      );

      final q4 = _project(
        a.dx - nx,
        a.dy - ny,
        wallHeight,
        size,
      );

      _drawFace(
        canvas,
        [p1, p2, p3, p4],
        const Color(0xFFD6A900),
      );

      _drawFace(
        canvas,
        [q1, q2, q3, q4],
        const Color(0xFF9B7900),
      );

      _drawFace(
        canvas,
        [p4, p3, q3, q4],
        const Color(0xFFFFE082),
      );
    }

    if (walls.isEmpty) {
      _drawLabel(
        canvas,
        'Dibuja muros en CAD 2D para generar la vista 3D',
        Offset(
          size.width * 0.12,
          size.height * 0.48,
        ),
      );
    }

    _drawLabel(
      canvas,
      'VISTA 3D GEOMÉTRICA · ALTURA '
      '${wallHeight.toStringAsFixed(2)} m',
      const Offset(12, 12),
    );
  }

  void _drawFace(
    Canvas canvas,
    List<Offset> points,
    Color color,
  ) {
    final path = Path()
      ..moveTo(
        points.first.dx,
        points.first.dy,
      );

    for (final point in points.skip(1)) {
      path.lineTo(
        point.dx,
        point.dy,
      );
    }

    path.close();

    canvas.drawPath(
      path,
      Paint()..color = color,
    );

    canvas.drawPath(
      path,
      Paint()
        ..color = Colors.black54
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1,
    );
  }

  void _drawLabel(
    Canvas canvas,
    String text,
    Offset position,
  ) {
    final painter = TextPainter(
      text: TextSpan(
        text: text,
        style: const TextStyle(
          color: Colors.white70,
          fontSize: 11,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout(maxWidth: 330);

    painter.paint(canvas, position);
  }

  @override
  bool shouldRepaint(
    covariant Cad3DPainter oldDelegate,
  ) {
    return true;
  }
}
