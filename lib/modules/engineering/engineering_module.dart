
import 'dart:math' as math;
import 'package:flutter/material.dart';

class EngineeringModule extends StatoñelessWidget {
  const EngineeringModule({super.key});

  static const Color gold = Color(0xFFD4AF37);
  static const Color background = Color(0xFF101010);
  static const Color panel = Color(0xFF202020);

  static const List<EngineeringTool> tools = [
    EngineeringTool(
      title: 'Cálculo de concreto',
      description: 'Volumen de concreto para elementos y superficies.',
      icon: Icons.view_in_ar,
      category: 'Materiales',
      fields: [
        CalcField('Largo', 'length', 'm'),
        CalcField('Ancho', 'width', 'm'),
        CalcField('Espesor', 'thickness', 'm'),
        CalcField('Cantidad de elementos', 'quantity', 'unidades'),
      ],
    ),
    EngineeringTool(
      title: 'Cálculo de acero',
      description: 'Peso teórico de barras de refuerzo.',
      icon: Icons.linear_scale,
      category: 'Materiales',
      fields: [
        CalcField('Diámetro de varilla', 'diameter', 'mm'),
        CalcField('Longitud de cada varilla', 'length', 'm'),
        CalcField('Cantidad de varillas', 'quantity', 'unidades'),
      ],
    ),
    EngineeringTool(
      title: 'Vigas',
      description: 'Volumen geométrico de vigas rectangulares.',
      icon: Icons.horizontal_rule,
      category: 'Estructuras',
      fields: [
        CalcField('Longitud', 'length', 'm'),
        CalcField('Ancho', 'width', 'm'),
        CalcField('Altura', 'height', 'm'),
        CalcField('Cantidad', 'quantity', 'unidades'),
      ],
    ),
    EngineeringTool(
      title: 'Columnas',
      description: 'Volumen geométrico de columnas rectangulares.',
      icon: Icons.view_column,
      category: 'Estructuras',
      fields: [
        CalcField('Ancho', 'width', 'm'),
        CalcField('Profundidad', 'depth', 'm'),
        CalcField('Altura', 'height', 'm'),
        CalcField('Cantidad', 'quantity', 'unidades'),
      ],
    ),
    EngineeringTool(
      title: 'Cimentaciones',
      description: 'Volumen de zapatas rectangulares.',
      icon: Icons.foundation,
      category: 'Estructuras',
      fields: [
        CalcField('Largo', 'length', 'm'),
        CalcField('Ancho', 'width', 'm'),
        CalcField('Espesor', 'thickness', 'm'),
        CalcField('Cantidad', 'quantity', 'unidades'),
      ],
    ),
    EngineeringTool(
      title: 'Topografía',
      description: 'Distancia horizontal, desnivel y pendiente.',
      icon: Icons.landscape,
      category: 'Topografía',
      fields: [
        CalcField('Coordenada X inicial', 'x1', 'm'),
        CalcField('Coordenada Y inicial', 'y1', 'm'),
        CalcField('Cota inicial', 'z1', 'm'),
        CalcField('Coordenada X final', 'x2', 'm'),
        CalcField('Coordenada Y final', 'y2', 'm'),
        CalcField('Cota final', 'z2', 'm'),
      ],
    ),
    EngineeringTool(
      title: 'Movimiento de tierra',
      description: 'Estimación de volumen de corte o relleno.',
      icon: Icons.terrain,
      category: 'Topografía',
      fields: [
        CalcField('Área', 'area', 'm²'),
        CalcField('Profundidad o espesor medio', 'depth', 'm'),
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: gold,
        title: const Text(
          'GACS | INGENIERÍA V3.5',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: panel,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: gold),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.engineering, color: gold, size: 38),
                SizedBox(height: 10),
                Text(
                  'CENTRO DE INGENIERÍA CIVIL',
                  style: TextStyle(
                    color: gold,
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'Herramientas técnicas de cálculo, geometría, '
                  'materiales y topografía.',
                  style: TextStyle(color: Colors.white70),
                ),
                SizedBox(height: 8),
                Text(
                  'Unidades principales: sistema métrico.',
                  style: TextStyle(color: Colors.white54, fontSize: 12),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'HERRAMIENTAS DISPONIBLES',
            style: TextStyle(
              color: gold,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          for (final category in [
            'Materiales',
            'Estructuras',
            'Topografía',
          ]) ...[
            Padding(
              padding: const EdgeInsets.only(top: 12, bottom: 8),
              child: Text(
                category.toUpperCase(),
                style: const TextStyle(
                  color: Colors.white54,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1,
                ),
              ),
            ),
            for (final tool in tools.where(
              (element) => element.category == category,
            ))
              _toolCard(context, tool),
          ],
          const SizedBox(height: 16),
          const _SafetyNotice(),
        ],
      ),
    );
  }

  Widget _toolCard(BuildContext context, EngineeringTool tool) {
    return Card(
      color: panel,
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: Color(0xFF49402A)),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: Icon(tool.icon, color: gold, size: 30),
        title: Text(
          tool.title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 5),
          child: Text(
            tool.description,
            style: const TextStyle(color: Colors.white60),
          ),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          color: gold,
          size: 17,
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => EngineeringCalculatorScreen(tool: tool),
            ),
          );
        },
      ),
    );
  }
}

class CalcField {
  final String label;
  final String key;
  final String unit;

  const CalcField(this.label, this.key, this.unit);
}

class EngineeringTool {
  final String title;
  final String description;
  final IconData icon;
  final String category;
  final List<CalcField> fields;

  const EngineeringTool({
    required this.title,
    required this.description,
    required this.icon,
    required this.category,
    required this.fields,
  });
}

class EngineeringCalculatorScreen extends StatefulWidget {
  final EngineeringTool tool;

  const EngineeringCalculatorScreen({
    super.key,
    required this.tool,
  });

  @override
  State<EngineeringCalculatorScreen> createState() =>
      _EngineeringCalculatorScreenState();
}

class _EngineeringCalculatorScreenState
    extends State<EngineeringCalculatorScreen> {
  static const Color gold = Color(0xFFD4AF37);
  static const Color background = Color(0xFF101010);
  static const Color panel = Color(0xFF202020);

  late final Map<String, TextEditingController> controllers;

  String? result;
  String? formula;
  String? note;

  @override
  void initState() {
    super.initState();

    controllers = {
      for (final field in widget.tool.fields)
        field.key: TextEditingController(),
    };
  }

  @override
  void dispose() {
    for (final controller in controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  double? _value(String key) {
    return double.tryParse(
      controllers[key]!.text.trim().replaceAll(',', '.'),
    );
  }

  String _format(double value) {
    return value.toStringAsFixed(3);
  }

  void calculate() {
    final values = <String, double>{};

    for (final field in widget.tool.fields) {
      final value = _value(field.key);

      if (value == null || !value.isFinite) {
        _showError('Introduce un valor numérico válido en ${field.label}.');
        return;
      }

      values[field.key] = value;
    }

    for (final entry in values.entries) {
      if (entry.key == 'x1' ||
          entry.key == 'y1' ||
          entry.key == 'z1' ||
          entry.key == 'x2' ||
          entry.key == 'y2' ||
          entry.key == 'z2') {
        continue;
      }

      if (entry.key == 'quantity') {
        if (entry.value <= 0 ||
            entry.value != entry.value.roundToDouble()) {
          _showError('La cantidad debe ser un entero positivo.');
          return;
        }
      } else if (entry.value <= 0) {
        _showError('Las dimensiones y magnitudes deben ser positivas.');
        return;
      }
    }

    double answer;
    String unit;
    String equation;
    String explanation;

    switch (widget.tool.title) {
      case 'Cálculo de concreto':
        answer = values['length']! *
            values['width']! *
            values['thickness']! *
            values['quantity']!;
        unit = 'm³';
        equation = 'V = Largo × Ancho × Espesor × Cantidad';
        explanation = 'Volumen geométrico total de los elementos.';
        break;

      case 'Cálculo de acero':
        final diameter = values['diameter']!;
        final length = values['length']!;
        final quantity = values['quantity']!;

        // Fórmula aproximada: peso lineal = d² / 162 kg/m.
        final linearWeight = diameter * diameter / 162;
        answer = linearWeight * length * quantity;
        unit = 'kg';
        equation = 'Peso = (Diámetro² / 162) × Longitud × Cantidad';
        explanation =
            'Peso teórico aproximado del acero. No incluye traslapes, '
            'ganchos ni desperdicio.';
        break;

      case 'Vigas':
        answer = values['length']! *
            values['width']! *
            values['height']! *
            values['quantity']!;
        unit = 'm³';
        equation = 'V = Largo × Ancho × Altura × Cantidad';
        explanation = 'Volumen geométrico de vigas rectangulares.';
        break;

      case 'Columnas':
        answer = values['width']! *
            values['depth']! *
            values['height']! *
            values['quantity']!;
        unit = 'm³';
        equation = 'V = Ancho × Profundidad × Altura × Cantidad';
        explanation = 'Volumen geométrico de columnas rectangulares.';
        break;

      case 'Cimentaciones':
        answer = values['length']! *
            values['width']! *
            values['thickness']! *
            values['quantity']!;
        unit = 'm³';
        equation = 'V = Largo × Ancho × Espesor × Cantidad';
        explanation = 'Volumen geométrico de zapatas rectangulares.';
        break;

      case 'Topografía':
        final dx = values['x2']! - values['x1']!;
        final dy = values['y2']! - values['y1']!;
        final dz = values['z2']! - values['z1']!;

        final horizontal = math.sqrt(dx * dx + dy * dy);
        final slope = horizontal == 0
            ? null
            : (dz.abs() / horizontal) * 100;
        final spatial = math.sqrt(
          dx * dx + dy * dy + dz * dz,
        );

        if (horizontal == 0 && dz == 0) {
          _showError('Los dos puntos no pueden ser idénticos.');
          return;
        }

        setState(() {
          result =
              'Distancia horizontal: ${_format(horizontal)} m\n'
              'Desnivel: ${_format(dz)} m\n'
              'Distancia espacial: ${_format(spatial)} m\n'
              'Pendiente: ${slope == null ? "Vertical" : "${_format(slope)} %"}\n'
              'Sentido: ${dz > 0 ? "Ascendente" : dz < 0 ? "Descendente" : "Horizontal"}';

          formula =
              'DH = √(ΔX² + ΔY²)\n'
              'Pendiente = |ΔZ| / DH × 100';
          note = 'Resultado geométrico entre los dos puntos introducidos.';
        });
        return;

      case 'Movimiento de tierra':
        answer = values['area']! * values['depth']!;
        unit = 'm³';
        equation = 'V = Área × Espesor medio';
        explanation =
            'Estimación geométrica con profundidad media uniforme. '
            'No sustituye un cálculo por secciones o modelo de terreno.';
        break;

      default:
        _showError('Herramienta no reconocida.');
        return;
    }

    setState(() {
      result = '${_format(answer)} $unit';
      formula = equation;
      note = explanation;
    });
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  void clear() {
    for (final controller in controllers.values) {
      controller.clear();
    }

    setState(() {
      result = null;
      formula = null;
      note = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: gold,
        title: Text(widget.tool.title),
        actions: [
          IconButton(
            tooltip: 'Limpiar',
            onPressed: clear,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: panel,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: gold),
            ),
            child: Row(
              children: [
                Icon(widget.tool.icon, color: gold, size: 34),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.tool.title.toUpperCase(),
                        style: const TextStyle(
                          color: gold,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        widget.tool.description,
                        style: const TextStyle(color: Colors.white70),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'DATOS DE ENTRADA',
            style: TextStyle(
              color: gold,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          for (final field in widget.tool.fields)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: TextField(
                controller: controllers[field.key],
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                  signed: true,
                ),
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  labelText: field.label,
                  suffixText: field.unit,
                  suffixStyle: const TextStyle(color: gold),
                  labelStyle: const TextStyle(color: Colors.white70),
                  filled: true,
                  fillColor: panel,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: Colors.white24),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: gold),
                  ),
                ),
              ),
            ),
          const SizedBox(height: 8),
          ElevatedButton.icon(
            onPressed: calculate,
            icon: const Icon(Icons.calculate),
            label: const Text('CALCULAR'),
            style: ElevatedButton.styleFrom(
              backgroundColor: gold,
              foregroundColor: Colors.black,
              minimumSize: const Size(double.infinity, 52),
            ),
          ),
          if (result != null) ...[
            const SizedBox(height: 22),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: panel,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: gold),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'RESULTADO DEL CÁLCULO',
                    style: TextStyle(
                      color: gold,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  SelectableText(
                    result!,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Divider(color: Colors.white24, height: 25),
                  const Text(
                    'FÓRMULA UTILIZADA',
                    style: TextStyle(color: gold),
                  ),
                  const SizedBox(height: 6),
                  SelectableText(
                    formula ?? '',
                    style: const TextStyle(color: Colors.white70),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    note ?? '',
                    style: const TextStyle(
                      color: Colors.white54,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 20),
          const _SafetyNotice(),
        ],
      ),
    );
  }
}

class _SafetyNotice extends StatelessWidget {
  const _SafetyNotice();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF292318),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFF806B35)),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.warning_amber, color: Color(0xFFFFD700)),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              'Los resultados son cálculos geométricos y estimaciones '
              'preliminares. No constituyen diseños estructurales '
              'certificados. Las vigas, columnas y cimentaciones requieren '
              'análisis de cargas, suelo, sismo, materiales y normativa '
              'vigente antes de construir.',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
