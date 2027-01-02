import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// GACS V3.5 - EngineeringModule
/// Módulo autónomo de cálculo técnico.
/// Sin dependencias externas.
///
/// Alcance:
/// - Cuantificaciones geométricas.
/// - Topografía básica.
/// - Hidráulica: velocidad y pérdida por fricción.
/// - Electricidad: corriente y caída resistiva estimada.
/// - Presupuestos básicos.
///
/// No sustituye análisis estructural, estudio geotécnico
/// ni diseño profesional conforme a normativa local.

class EngineeringModule extends StatelessWidget {
  const EngineeringModule({super.key});

  @override
  Widget build(BuildContext context) => const _EngineeringHome();
}

class _EngineeringHome extends StatefulWidget {
  const _EngineeringHome({super.key});

  @override
  State<_EngineeringHome> createState() => _EngineeringHomeState();
}

class _EngineeringHomeState extends State<_EngineeringHome> {
  final List<_HistoryEntry> _history = [];
  String _filter = '';

  @override
  Widget build(BuildContext context) {
    final tools = _EngineeringTools.all.where((tool) {
      final q = _filter.trim().toLowerCase();
      return q.isEmpty ||
          tool.title.toLowerCase().contains(q) ||
          tool.group.toLowerCase().contains(q);
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFF101113),
      appBar: AppBar(
        backgroundColor: const Color(0xFF191A1C),
        foregroundColor: Colors.white,
        title: const Text(
          'ENGINEERING | GACS V3.5',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            tooltip: 'Historial',
            onPressed: _showHistory,
            icon: const Icon(
              Icons.history,
              color: Color(0xFFD6A83E),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            margin: const EdgeInsets.all(14),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF24211B),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: const Color(0xFFD6A83E),
              ),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'MOTORES DE CÁLCULO TÉCNICO',
                  style: TextStyle(
                    color: Color(0xFFD6A83E),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 7),
                Text(
                  'Herramientas de ingeniería y obra',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'Introduce datos verificables. El motor muestra fórmula, '
                  'unidades y resultado.',
                  style: TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: TextField(
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Buscar herramienta...',
                hintStyle: const TextStyle(color: Colors.white38),
                prefixIcon: const Icon(
                  Icons.search,
                  color: Color(0xFFD6A83E),
                ),
                filled: true,
                fillColor: const Color(0xFF202124),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (value) {
                setState(() => _filter = value);
              },
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(14),
              children: [
                for (final group
                    in tools.map((e) => e.group).toSet()) ...[
                  Padding(
                    padding: const EdgeInsets.only(
                      top: 12,
                      bottom: 7,
                    ),
                    child: Text(
                      group.toUpperCase(),
                      style: const TextStyle(
                        color: Color(0xFFD6A83E),
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                  for (final tool
                      in tools.where((e) => e.group == group))
                    Card(
                      color: const Color(0xFF202124),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor:
                              const Color(0xFFD6A83E).withOpacity(.14),
                          child: Icon(
                            tool.icon,
                            color: const Color(0xFFD6A83E),
                          ),
                        ),
                        title: Text(
                          tool.title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        subtitle: Text(
                          tool.description,
                          style: const TextStyle(
                            color: Colors.white60,
                          ),
                        ),
                        trailing: const Icon(
                          Icons.chevron_right,
                          color: Color(0xFFD6A83E),
                        ),
                        onTap: () async {
                          final result =
                              await Navigator.of(context)
                                  .push<_HistoryEntry>(
                            MaterialPageRoute(
                              builder: (_) =>
                                  _CalculatorScreen(tool: tool),
                            ),
                          );

                          if (result != null && mounted) {
                            setState(() {
                              _history.insert(0, result);
                            });
                          }
                        },
                      ),
                    ),
                ],
                const SizedBox(height: 14),
                const _Notice(
                  text:
                      'LÍMITE TÉCNICO: las cuantificaciones son geométricas. '
                      'El módulo no diseña ni certifica vigas, columnas, '
                      'cimentaciones, instalaciones o estructuras. Para ello '
                      'se necesitan cargas, materiales, normativa, condiciones '
                      'del sitio y revisión de un profesional competente.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showHistory() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: const Color(0xFF1B1C1E),
      isScrollControlled: true,
      builder: (ctx) => SafeArea(
        child: SizedBox(
          height: MediaQuery.of(ctx).size.height * .7,
          child: Column(
            children: [
              ListTile(
                title: const Text(
                  'Historial de esta sesión',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                trailing: IconButton(
                  icon: const Icon(
                    Icons.delete_outline,
                    color: Colors.orange,
                  ),
                  onPressed: () {
                    setState(() => _history.clear());
                    Navigator.pop(ctx);
                  },
                ),
              ),
              const Divider(color: Colors.white12),
              Expanded(
                child: _history.isEmpty
                    ? const Center(
                        child: Text(
                          'No hay cálculos guardados.',
                          style: TextStyle(color: Colors.white60),
                        ),
                      )
                    : ListView.builder(
                        itemCount: _history.length,
                        itemBuilder: (_, index) {
                          final item = _history[index];
                          return ListTile(
                            title: Text(
                              item.title,
                              style: const TextStyle(
                                color: Colors.white,
                              ),
                            ),
                            subtitle: Text(
                              item.result,
                              style: const TextStyle(
                                color: Colors.white60,
                              ),
                            ),
                            trailing: IconButton(
                              icon: const Icon(
                                Icons.copy,
                                color: Color(0xFFD6A83E),
                              ),
                              onPressed: () {
                                Clipboard.setData(
                                  ClipboardData(
                                    text:
                                        '${item.title}\n${item.result}\n${item.details}',
                                  ),
                                );
                              },
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}class _CalculatorScreen extends StatefulWidget {
  final _Tool tool;

  const _CalculatorScreen({required this.tool});

  @override
  State<_CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<_CalculatorScreen> {
  final Map<String, TextEditingController> _controllers = {};
  _CalcResult? _result;
  String? _error;

  @override
  void initState() {
    super.initState();

    for (final field in widget.tool.fields) {
      _controllers[field.key] =
          TextEditingController(text: field.initial.toString());
    }
  }

  @override
  void dispose() {
    for (final controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  void _run() {
    FocusScope.of(context).unfocus();

    try {
      final values = <String, double>{};

      for (final field in widget.tool.fields) {
        final raw = _controllers[field.key]!
            .text
            .trim()
            .replaceAll(',', '.');

        final value = double.tryParse(raw);

        if (value == null || !value.isFinite) {
          throw FormatException('Valor inválido: ${field.label}.');
        }

        if (value < field.min ||
            (field.max != null && value > field.max!)) {
          throw FormatException(
            '${field.label}: fuera del rango permitido '
            '(${field.min} a ${field.max ?? 'sin límite'}).',
          );
        }

        if (field.integer && value != value.roundToDouble()) {
          throw FormatException('${field.label} debe ser entero.');
        }

        values[field.key] = value;
      }

      final result =
          _EngineeringEngine.calculate(widget.tool.id, values);

      setState(() {
        _result = result;
        _error = null;
      });
    } on FormatException catch (e) {
      setState(() {
        _error = e.message;
        _result = null;
      });
    } catch (e) {
      setState(() {
        _error = 'No se pudo calcular: $e';
        _result = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF101113),
      appBar: AppBar(
        backgroundColor: const Color(0xFF191A1C),
        foregroundColor: Colors.white,
        title: Text(widget.tool.title),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            widget.tool.description,
            style: const TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 16),

          for (final field in widget.tool.fields)
            _input(field),

          const SizedBox(height: 12),

          if (_error != null)
            Container(
              padding: const EdgeInsets.all(12),
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(.12),
                borderRadius: BorderRadius.circular(9),
                border: Border.all(color: Colors.redAccent),
              ),
              child: Text(
                _error!,
                style: const TextStyle(color: Colors.redAccent),
              ),
            ),

          FilledButton.icon(
            onPressed: _run,
            icon: const Icon(Icons.calculate),
            label: const Text('CALCULAR'),
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFFD6A83E),
              foregroundColor: Colors.black,
              padding: const EdgeInsets.symmetric(vertical: 15),
            ),
          ),

          if (_result != null) ...[
            const SizedBox(height: 16),
            _resultPanel(_result!),
            const SizedBox(height: 8),

            OutlinedButton.icon(
              onPressed: () {
                final r = _result!;

                Navigator.pop(
                  context,
                  _HistoryEntry(
                    title: widget.tool.title,
                    result: r.primary,
                    details: '${r.details}\n${r.warning}',
                  ),
                );
              },
              icon: const Icon(Icons.save),
              label: const Text('Guardar en historial'),
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFFD6A83E),
                side: const BorderSide(
                  color: Color(0xFFD6A83E),
                ),
              ),
            ),

            TextButton.icon(
              onPressed: () {
                Clipboard.setData(
                  ClipboardData(
                    text:
                        '${widget.tool.title}\n'
                        '${_result!.primary}\n'
                        '${_result!.details}\n'
                        '${_result!.warning}',
                  ),
                );
              },
              icon: const Icon(
                Icons.copy,
                color: Colors.white70,
              ),
              label: const Text(
                'Copiar informe',
                style: TextStyle(color: Colors.white70),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _input(_Field field) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 11),
      child: TextField(
        controller: _controllers[field.key],
        keyboardType:
            const TextInputType.numberWithOptions(decimal: true),
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          labelText: field.label,
          suffixText: field.unit,
          labelStyle: const TextStyle(color: Colors.white70),
          suffixStyle: const TextStyle(
            color: Color(0xFFD6A83E),
          ),
          filled: true,
          fillColor: const Color(0xFF202124),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(
              color: Colors.white12,
            ),
          ),
        ),
      ),
    );
  }

  Widget _resultPanel(_CalcResult result) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF202820),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.green.withOpacity(.45),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'RESULTADO',
            style: TextStyle(
              color: Colors.greenAccent,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 9),
          Text(
            result.primary,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          SelectableText(
            result.details,
            style: const TextStyle(
              color: Colors.white70,
              height: 1.5,
            ),
          ),
          if (result.warning.isNotEmpty) ...[
            const Divider(
              color: Colors.white24,
              height: 24,
            ),
            Text(
              result.warning,
              style: const TextStyle(
                color: Colors.orangeAccent,
                fontSize: 12,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _EngineeringEngine {
  static _CalcResult calculate(
    String id,
    Map<String, double> v,
  ) {
    double x(String key) => v[key] ?? 0;

    String f(double value, [int decimals = 3]) {
      return value.toStringAsFixed(decimals);
    }

    _CalcResult result(
      String primary,
      String details, [
      String warning = '',
    ]) {
      return _CalcResult(primary, details, warning);
    }

    switch (id) {
      case 'concrete':
        final net =
            x('l') * x('w') * x('h') * x('qty');

        final total =
            net * (1 + x('waste') / 100);

        return result(
          '${f(total)} m³ de concreto',
          'Volumen neto = L × A × E × cantidad\n'
          '${f(x('l'))} × ${f(x('w'))} × '
          '${f(x('h'))} × ${f(x('qty'), 0)}\n'
          'Volumen neto: ${f(net)} m³\n'
          'Reserva: ${f(x('waste'), 1)} %\n'
          'Volumen con reserva: ${f(total)} m³',
          'No calcula dosificación ni resistencia del concreto.',
        );

      case 'steel':
        final kgPerM =
            x('dia') * x('dia') / 162;

        final length =
            x('length') * x('qty');

        final net = kgPerM * length;

        final total =
            net * (1 + x('waste') / 100);

        return result(
          '${f(total, 2)} kg de acero',
          'Peso teórico por metro = diámetro² / 162\n'
          '${f(x('dia'), 1)}² / 162 = '
          '${f(kgPerM, 3)} kg/m\n'
          'Longitud total: ${f(length)} m\n'
          'Peso neto: ${f(net, 2)} kg\n'
          'Con reserva: ${f(total, 2)} kg',
          'Estimación para varilla métrica. No incluye traslapes, '
          'ganchos, dobleces ni despiece.',
        );

      case 'beam':
      case 'column':
      case 'slab':
      case 'footing':
        final unit =
            x('l') * x('w') * x('h');

        final total = unit * x('qty');

        return result(
          '${f(total)} m³ de concreto',
          'Volumen unitario = largo × ancho × espesor/altura\n'
          'Volumen unitario: ${f(unit)} m³\n'
          'Cantidad: ${f(x('qty'), 0)}\n'
          'Volumen total: ${f(total)} m³',
          'Cuantificación geométrica. No comprueba capacidad, '
          'estabilidad ni refuerzo.',
        );

      case 'wall':
        final gross = x('l') * x('h');

        final net =
            math.max(0, gross - x('open'));

        final area = net * x('qty');

        return result(
          '${f(area)} m² de muro neto',
          'Área bruta por muro: ${f(gross)} m²\n'
          'Vanos descontados: ${f(x('open'))} m²\n'
          'Área neta por muro: ${f(net)} m²\n'
          'Cantidad de muros: ${f(x('qty'), 0)}\n'
          'Área total: ${f(area)} m²\n'
          'Volumen: ${f(area * x('thick'))} m³',
          'El área de vanos indicada se descuenta de cada muro.',
        );

      case 'blocks':
        final wallArea =
            x('l') * x('h') * x('qty');

        final blockArea =
            x('bw') * x('bh');

        final base = wallArea / blockArea;

        final total =
            base * (1 + x('waste') / 100);

        return result(
          '${f(total.ceilToDouble(), 0)} bloques estimados',
          'Área total de pared: ${f(wallArea)} m²\n'
          'Área de cara del bloque: ${f(blockArea)} m²\n'
          'Cantidad sin reserva: ${f(base, 1)}\n'
          'Cantidad con reserva: ${f(total, 1)}\n'
          'Compra redondeada: ${total.ceil()} unidades',
          'No incluye juntas de mortero, cortes, esquinas '
          'ni descuentos de vanos.',
        );

      case 'earth':
        final inSitu =
            x('area') * x('depth');

        final loose =
            inSitu * (1 + x('swell') / 100);

        final compacted =
            inSitu * (1 - x('shrink') / 100);

        return result(
          '${f(inSitu)} m³ en banco',
          'Volumen en banco = área × profundidad media\n'
          'Volumen en banco: ${f(inSitu)} m³\n'
          'Volumen suelto estimado: ${f(loose)} m³\n'
          'Volumen compactado estimado: ${f(compacted)} m³',
          'Los factores de esponjamiento y contracción '
          'deben proceder de ensayos del material.',
        );

      case 'topography':
        final dx = x('x2') - x('x1');
        final dy = x('y2') - x('y1');
        final dz = x('z2') - x('z1');

        final horizontal =
            math.sqrt(dx * dx + dy * dy);

        final spatial =
            math.sqrt(horizontal * horizontal + dz * dz);

        final slope = horizontal == 0
            ? double.infinity
            : dz / horizontal * 100;

        return result(
          'Distancia espacial: ${f(spatial)} m',
          'ΔX: ${f(dx)} m\n'
          'ΔY: ${f(dy)} m\n'
          'ΔZ: ${f(dz)} m\n'
          'Distancia horizontal: ${f(horizontal)} m\n'
          'Distancia espacial: ${f(spatial)} m\n'
          'Pendiente: ${slope.isFinite ? '${f(slope, 2)} %' : 'Vertical'}',
          'Las coordenadas deben estar en el mismo sistema y unidad.',
        );

      case 'slope':
        final horizontal = x('distance');
        final rise = x('rise');

        final percent =
            rise / horizontal * 100;

        final angle =
            math.atan(rise / horizontal) *
            180 /
            math.pi;

        final inclined =
            math.sqrt(horizontal * horizontal + rise * rise);

        return result(
          '${f(percent, 2)} % de pendiente',
          'Pendiente = desnivel / distancia horizontal × 100\n'
          'Desnivel: ${f(rise)} m\n'
          'Distancia horizontal: ${f(horizontal)} m\n'
          'Pendiente: ${f(percent, 2)} %\n'
          'Ángulo: ${f(angle, 2)}°\n'
          'Distancia inclinada: ${f(inclined)} m',
        );

      case 'pipe':
        final diameterM = x('diameter') / 1000;

        final area =
            math.pi * diameterM * diameterM / 4;

        final flowM3s = x('flow') / 3600;

        final velocity = flowM3s / area;

        final reynolds =
            1000 * velocity * diameterM / 0.001;

        final relativeRoughness =
            (x('roughness') / 1000) / diameterM;

        final friction =
            _swameeJain(reynolds, relativeRoughness);

        final loss = friction *
            (x('length') / diameterM) *
            (velocity * velocity / (2 * 9.80665));

        return result(
          'Velocidad: ${f(velocity, 3)} m/s',
          'Caudal: ${f(x('flow'), 3)} m³/h\n'
          'Diámetro interior: ${f(x('diameter'), 1)} mm\n'
          'Área interna: ${f(area, 6)} m²\n'
          'Velocidad media: ${f(velocity, 3)} m/s\n'
          'Reynolds (agua, aprox.): ${f(reynolds, 0)}\n'
          'Factor Darcy: ${f(friction, 4)}\n'
          'Pérdida por fricción: ${f(loss, 3)} m.c.a.',
          'Darcy-Weisbach + Swamee-Jain. Supone agua a temperatura '
          'ordinaria y tubería circular llena. No incluye pérdidas '
          'menores de accesorios.',
        );

      case 'electric':
        final totalW =
            x('watts') * x('qty');

        final current =
            totalW / (x('voltage') * x('pf'));

        final areaMm2 = x('section');

        final drop =
            2 * x('length') * current * 0.0175 / areaMm2;

        final dropPct =
            drop / x('voltage') * 100;

        return result(
          'Corriente estimada: ${f(current, 2)} A',
          'Potencia conectada: ${f(totalW, 1)} W\n'
          'Tensión: ${f(x('voltage'), 1)} V\n'
          'Factor de potencia: ${f(x('pf'), 2)}\n'
          'Corriente I = P / (V × FP): ${f(current, 2)} A\n'
          'Caída resistiva estimada: ${f(drop, 2)} V\n'
          'Caída porcentual: ${f(dropPct, 2)} %',
          'Estimación monofásica de cobre a 20 °C. No dimensiona '
          'el circuito: faltan método de instalación, temperatura, '
          'agrupamiento, aislamiento, protección y normativa.',
        );

      case 'paint':
        final liters =
            x('area') * x('coats') / x('coverage');

        final total =
            liters * (1 + x('waste') / 100);

        return result(
          '${f(total, 2)} litros',
          'Área: ${f(x('area'))} m²\n'
          'Manos: ${f(x('coats'), 0)}\n'
          'Rendimiento: ${f(x('coverage'), 2)} m²/L\n'
          'Consumo neto: ${f(liters, 2)} L\n'
          'Con reserva: ${f(total, 2)} L',
          'Usa el rendimiento real de la ficha técnica del fabricante.',
        );

      case 'budget':
        final subtotal =
            x('qty') * x('price');

        final indirect =
            subtotal * x('indirect') / 100;

        final tax =
            (subtotal + indirect) * x('tax') / 100;

        return result(
          'Total estimado: C$ ${f(subtotal + indirect + tax, 2)}',
          'Cantidad: ${f(x('qty'), 2)}\n'
          'Precio unitario: C$ ${f(x('price'), 2)}\n'
          'Subtotal: C$ ${f(subtotal, 2)}\n'
          'Indirectos/reserva: C$ ${f(indirect, 2)}\n'
          'Impuesto: C$ ${f(tax, 2)}\n'
          'TOTAL: C$ ${f(subtotal + indirect + tax, 2)}',
          'Verifica precios, moneda e impuestos aplicables '
          'antes de emitir una cotización.',
        );

      default:
        throw const FormatException(
          'Motor de cálculo no encontrado.',
        );
    }
  }

  static double _swameeJain(
    double re,
    double relativeRoughness,
  ) {
    if (re <= 0) return 0;

    if (re < 2300) {
      return 64 / re;
    }

    final inside =
        relativeRoughness / 3.7 +
        5.74 / math.pow(re, 0.9);

    return 0.25 /
        math.pow(math.log(inside) / math.ln10, 2);
  }
}class _EngineeringTools {
  static const all = <_Tool>[
    _Tool(
      'concrete',
      'Concreto',
      'Volumen de elementos y reserva',
      Icons.view_in_ar,
      'Materiales',
      [
        _Field('Largo', 'l', 'm', 1, min: .0001),
        _Field('Ancho', 'w', 'm', 1, min: .0001),
        _Field('Espesor / altura', 'h', 'm', .15, min: .0001),
        _Field('Cantidad', 'qty', 'unid.', 1, min: 1, integer: true),
        _Field('Reserva', 'waste', '%', 5, min: 0, max: 100),
      ],
    ),
    _Tool(
      'steel',
      'Acero de refuerzo',
      'Peso teórico de varillas',
      Icons.linear_scale,
      'Materiales',
      [
        _Field('Diámetro', 'dia', 'mm', 12, min: .1),
        _Field('Longitud por pieza', 'length', 'm', 6, min: .001),
        _Field('Cantidad de piezas', 'qty', 'unid.', 10,
            min: 1, integer: true),
        _Field('Reserva', 'waste', '%', 5, min: 0, max: 100),
      ],
    ),
    _Tool(
      'beam',
      'Vigas',
      'Volumen geométrico de vigas',
      Icons.horizontal_rule,
      'Estructuras - cuantificación',
      [
        _Field('Longitud', 'l', 'm', 4, min: .001),
        _Field('Ancho', 'w', 'm', .2, min: .001),
        _Field('Altura', 'h', 'm', .4, min: .001),
        _Field('Cantidad', 'qty', 'unid.', 1,
            min: 1, integer: true),
      ],
    ),
    _Tool(
      'column',
      'Columnas',
      'Volumen geométrico de columnas',
      Icons.view_column,
      'Estructuras - cuantificación',
      [
        _Field('Ancho', 'l', 'm', .25, min: .001),
        _Field('Profundidad', 'w', 'm', .25, min: .001),
        _Field('Altura', 'h', 'm', 3, min: .001),
        _Field('Cantidad', 'qty', 'unid.', 4,
            min: 1, integer: true),
      ],
    ),
    _Tool(
      'slab',
      'Losas',
      'Volumen geométrico de losa',
      Icons.grid_4x4,
      'Estructuras - cuantificación',
      [
        _Field('Largo', 'l', 'm', 5, min: .001),
        _Field('Ancho', 'w', 'm', 4, min: .001),
        _Field('Espesor', 'h', 'm', .12, min: .001),
        _Field('Cantidad', 'qty', 'unid.', 1,
            min: 1, integer: true),
      ],
    ),
    _Tool(
      'footing',
      'Zapatas',
      'Volumen geométrico de cimentación',
      Icons.foundation,
      'Estructuras - cuantificación',
      [
        _Field('Largo', 'l', 'm', 1.2, min: .001),
        _Field('Ancho', 'w', 'm', 1.2, min: .001),
        _Field('Espesor', 'h', 'm', .3, min: .001),
        _Field('Cantidad', 'qty', 'unid.', 4,
            min: 1, integer: true),
      ],
    ),
    _Tool(
      'wall',
      'Muros',
      'Área neta y volumen geométrico',
      Icons.width_normal,
      'Construcción',
      [
        _Field('Longitud', 'l', 'm', 5, min: .001),
        _Field('Altura', 'h', 'm', 2.8, min: .001),
        _Field('Espesor', 'thick', 'm', .15, min: .001),
        _Field('Área de vanos por muro', 'open', 'm²', 1.8, min: 0),
        _Field('Cantidad de muros', 'qty', 'unid.', 1,
            min: 1, integer: true),
      ],
    ),
    _Tool(
      'blocks',
      'Bloques',
      'Unidades por área de pared',
      Icons.view_module,
      'Construcción',
      [
        _Field('Longitud de pared', 'l', 'm', 5, min: .001),
        _Field('Altura de pared', 'h', 'm', 2.8, min: .001),
        _Field('Largo de cara del bloque', 'bw', 'm', .4, min: .001),
        _Field('Alto de cara del bloque', 'bh', 'm', .2, min: .001),
        _Field('Cantidad de paredes', 'qty', 'unid.', 1,
            min: 1, integer: true),
        _Field('Reserva', 'waste', '%', 5, min: 0, max: 100),
      ],
    ),
    _Tool(
      'earth',
      'Movimiento de tierra',
      'Volúmenes en banco, suelto y compactado',
      Icons.landscape,
      'Topografía y suelos',
      [
        _Field('Área', 'area', 'm²', 100, min: .001),
        _Field('Profundidad media', 'depth', 'm', .5, min: 0),
        _Field('Esponjamiento', 'swell', '%', 20, min: 0, max: 200),
        _Field('Contracción', 'shrink', '%', 10, min: 0, max: 100),
      ],
    ),
    _Tool(
      'topography',
      'Topografía XYZ',
      'Distancias y desnivel entre dos puntos',
      Icons.gps_fixed,
      'Topografía y suelos',
      [
        _Field('X inicial', 'x1', 'm', 0),
        _Field('Y inicial', 'y1', 'm', 0),
        _Field('Z inicial', 'z1', 'm', 100),
        _Field('X final', 'x2', 'm', 10),
        _Field('Y final', 'y2', 'm', 0),
        _Field('Z final', 'z2', 'm', 102),
      ],
    ),
    _Tool(
      'slope',
      'Pendiente',
      'Porcentaje, ángulo y distancia inclinada',
      Icons.trending_up,
      'Topografía y suelos',
      [
        _Field('Distancia horizontal', 'distance', 'm', 20,
            min: .0001),
        _Field('Desnivel', 'rise', 'm', 2, min: 0),
      ],
    ),
    _Tool(
      'pipe',
      'Tubería - hidráulica',
      'Velocidad y pérdida por fricción',
      Icons.plumbing,
      'Hidráulica',
      [
        _Field('Caudal', 'flow', 'm³/h', 2, min: .000001),
        _Field('Diámetro interior', 'diameter', 'mm', 25, min: .1),
        _Field('Longitud de tubería', 'length', 'm', 20,
            min: .001),
        _Field('Rugosidad absoluta', 'roughness', 'mm', .0015,
            min: .000001),
      ],
    ),
    _Tool(
      'electric',
      'Carga eléctrica',
      'Corriente y caída resistiva estimada',
      Icons.electrical_services,
      'Electricidad',
      [
        _Field('Potencia por equipo', 'watts', 'W', 100, min: .001),
        _Field('Cantidad', 'qty', 'unid.', 5,
            min: 1, integer: true),
        _Field('Tensión', 'voltage', 'V', 120, min: .1),
        _Field('Factor de potencia', 'pf', 'cos φ', .9,
            min: .01, max: 1),
        _Field('Longitud de ida', 'length', 'm', 15, min: 0),
        _Field('Sección de cobre', 'section', 'mm²', 2.5,
            min: .1),
      ],
    ),
    _Tool(
      'paint',
      'Pintura',
      'Litros según área, manos y rendimiento',
      Icons.format_paint,
      'Acabados',
      [
        _Field('Área', 'area', 'm²', 80, min: .001),
        _Field('Rendimiento', 'coverage', 'm²/L', 10,
            min: .001),
        _Field('Número de manos', 'coats', 'manos', 2,
            min: 1, integer: true),
        _Field('Reserva', 'waste', '%', 10, min: 0, max: 100),
      ],
    ),
    _Tool(
      'budget',
      'Presupuesto',
      'Subtotal, indirectos, impuesto y total',
      Icons.request_quote,
      'Presupuestos',
      [
        _Field('Cantidad', 'qty', 'unid.', 1, min: 0),
        _Field('Precio unitario', 'price', 'C$', 100, min: 0),
        _Field('Indirectos / reserva', 'indirect', '%', 5,
            min: 0, max: 100),
        _Field('Impuesto', 'tax', '%', 0, min: 0, max: 100),
      ],
    ),
  ];
}

class _Tool {
  final String id;
  final String title;
  final String description;
  final String group;
  final IconData icon;
  final List<_Field> fields;

  const _Tool(
    this.id,
    this.title,
    this.description,
    this.icon,
    this.group,
    this.fields,
  );
}

class _Field {
  final String label;
  final String key;
  final String unit;
  final double initial;
  final double min;
  final double? max;
  final bool integer;

  const _Field(
    this.label,
    this.key,
    this.unit,
    this.initial, {
    this.min = 0,
    this.max,
    this.integer = false,
  });
}

class _CalcResult {
  final String primary;
  final String details;
  final String warning;

  const _CalcResult(
    this.primary,
    this.details, [
    this.warning = '',
  ]);
}

class _HistoryEntry {
  final String title;
  final String result;
  final String details;
  final DateTime createdAt;

  _HistoryEntry({
    required this.title,
    required this.result,
    required this.details,
  }) : createdAt = DateTime.now();
}

class _Notice extends StatelessWidget {
  final String text;

  const _Notice({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: const Color(0xFF30271B),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: Colors.orange.withOpacity(.4),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.warning_amber,
            color: Colors.orange,
          ),
          const SizedBox(width: 9),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 12,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
