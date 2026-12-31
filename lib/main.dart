
import 'package:flutter/material.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const GacsApp());
}

class GacsColors {
  static const black = Color(0xFF101010);
  static const dark = Color(0xFF1B1B1B);
  static const gold = Color(0xFFFFD700);
  static const silver = Color(0xFFC0C0C0);
  static const white = Colors.white;
}

class GacsApp extends StatelessWidget {
  const GacsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GACS V3.5',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: GacsColors.black,
        colorScheme: const ColorScheme.dark(
          primary: GacsColors.gold,
          secondary: GacsColors.silver,
          surface: GacsColors.dark,
        ),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class GacsModule {
  final String name;
  final String description;
  final IconData icon;
  final List<GacsTool> tools;

  const GacsModule({
    required this.name,
    required this.description,
    required this.icon,
    required this.tools,
  });
}

class GacsTool {
  final String name;
  final String description;
  final IconData icon;

  const GacsTool({
    required this.name,
    required this.description,
    required this.icon,
  });
}

const List<GacsModule> gacsModules = [
  GacsModule(
    name: 'Arquitectura',
    description: 'Diseño y planos arquitectónicos',
    icon: Icons.architecture,
    tools: [
      GacsTool(
        name: 'Planos arquitectónicos',
        description: 'Área de trabajo para organizar y desarrollar planos arquitectónicos.',
        icon: Icons.map,
      ),
      GacsTool(
        name: 'Distribución de espacios',
        description: 'Organización de habitaciones, circulaciones y ambientes.',
        icon: Icons.grid_view,
      ),
      GacsTool(
        name: 'Diseño de fachadas',
        description: 'Espacio de diseño y estudio de fachadas.',
        icon: Icons.house,
      ),
      GacsTool(
        name: 'Calculadora de áreas',
        description: 'Calcula áreas rectangulares y superficies.',
        icon: Icons.calculate,
      ),
      GacsTool(
        name: 'Presupuesto arquitectónico',
        description: 'Preparación de cantidades y costos de obra.',
        icon: Icons.request_quote,
      ),
    ],
  ),
  GacsModule(
    name: 'Ingeniería',
    description: 'Cálculo y diseño de ingeniería',
    icon: Icons.engineering,
    tools: [
      GacsTool(
        name: 'Ingeniería estructural',
        description: 'Espacio de trabajo para análisis estructural.',
        icon: Icons.account_tree,
      ),
      GacsTool(
        name: 'Mecánica de suelos',
        description: 'Registro y análisis de información geotécnica.',
        icon: Icons.landscape,
      ),
      GacsTool(
        name: 'Instalaciones eléctricas',
        description: 'Diseño y documentación de instalaciones eléctricas.',
        icon: Icons.electrical_services,
      ),
      GacsTool(
        name: 'Instalaciones hidráulicas',
        description: 'Diseño y documentación de redes hidráulicas.',
        icon: Icons.water_drop,
      ),
      GacsTool(
        name: 'Conversor de unidades',
        description: 'Conversión de unidades de longitud y superficie.',
        icon: Icons.swap_horiz,
      ),
    ],
  ),
  GacsModule(
    name: 'Diseño 3D',
    description: 'Modelado y visualización 3D',
    icon: Icons.view_in_ar,
    tools: [
      GacsTool(
        name: 'Modelado 3D',
        description: 'Área de trabajo para desarrollar modelos tridimensionales.',
        icon: Icons.view_in_ar,
      ),
      GacsTool(
        name: 'Visualización de proyectos',
        description: 'Organización y revisión de proyectos visuales.',
        icon: Icons.visibility,
      ),
      GacsTool(
        name: 'Diseño de interiores',
        description: 'Espacio de diseño de ambientes interiores.',
        icon: Icons.chair,
      ),
      GacsTool(
        name: 'Diseño de mobiliario',
        description: 'Diseño de muebles y elementos personalizados.',
        icon: Icons.weekend,
      ),
    ],
  ),
  GacsModule(
    name: 'Multimedia',
    description: 'Edición y creación multimedia',
    icon: Icons.movie_creation,
    tools: [
      GacsTool(
        name: 'Edición de imágenes',
        description: 'Área de trabajo para imágenes y fotografías.',
        icon: Icons.image,
      ),
      GacsTool(
        name: 'Edición de video',
        description: 'Área de trabajo para proyectos audiovisuales.',
        icon: Icons.video_library,
      ),
      GacsTool(
        name: 'Diseño gráfico',
        description: 'Creación y organización de diseños gráficos.',
        icon: Icons.palette,
      ),
      GacsTool(
        name: 'Exportación multimedia',
        description: 'Preparación de archivos multimedia para exportación.',
        icon: Icons.file_upload,
      ),
    ],
  ),
  GacsModule(
    name: 'Herramientas',
    description: 'Herramientas de trabajo',
    icon: Icons.build,
    tools: [
      GacsTool(
        name: 'Calculadora',
        description: 'Calculadora de operaciones básicas.',
        icon: Icons.calculate,
      ),
      GacsTool(
        name: 'Conversor de medidas',
        description: 'Conversión de medidas de uso técnico.',
        icon: Icons.straighten,
      ),
      GacsTool(
        name: 'Gestión de proyectos',
        description: 'Organización de proyectos y actividades.',
        icon: Icons.folder,
      ),
      GacsTool(
        name: 'Presupuestos',
        description: 'Organización de partidas y costos.',
        icon: Icons.receipt_long,
      ),
    ],
  ),
  GacsModule(
    name: 'Inteligencia Artificial',
    description: 'Asistencia inteligente GACS',
    icon: Icons.smart_toy,
    tools: [
      GacsTool(
        name: 'Asistente de arquitectura',
        description: 'Asistencia para consultas y proyectos arquitectónicos.',
        icon: Icons.auto_awesome,
      ),
      GacsTool(
        name: 'Asistente de ingeniería',
        description: 'Asistencia para consultas técnicas de ingeniería.',
        icon: Icons.auto_awesome,
      ),
      GacsTool(
        name: 'Asistente de construcción',
        description: 'Asistencia para planificación y construcción.',
        icon: Icons.auto_awesome,
      ),
      GacsTool(
        name: 'Asistente de diseño',
        description: 'Asistencia para diseño y creatividad.',
        icon: Icons.auto_awesome,
      ),
      GacsTool(
        name: 'Análisis de proyectos',
        description: 'Espacio de análisis y revisión de proyectos.',
        icon: Icons.analytics,
      ),
    ],
  ),
];

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'GACS V3.5',
          style: TextStyle(
            color: GacsColors.gold,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: GacsColors.dark,
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline, color: GacsColors.gold),
            onPressed: () {
              showAboutDialog(
                context: context,
                applicationName: 'GACS V3.5',
                applicationVersion: '3.5.0',
              );
            },
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'PANEL PRINCIPAL',
                style: TextStyle(
                  color: GacsColors.gold,
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Selecciona el módulo de trabajo',
                style: TextStyle(color: GacsColors.silver),
              ),
              const SizedBox(height: 24),
              LayoutBuilder(
                builder: (context, constraints) {
                  final columns = constraints.maxWidth >= 600 ? 3 : 2;

                  return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: gacsModules.length,
                    gridDelegate:
                        SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: columns,
                      crossAxisSpacing: 14,
                      mainAxisSpacing: 14,
                      childAspectRatio: 0.82,
                    ),
                    itemBuilder: (context, index) {
                      final module = gacsModules[index];

                      return ModuleCard(
                        module: module,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  ModuleDetailScreen(module: module),
                            ),
                          );
                        },
                      );
                    },
                  );
                },
              ),
              const SizedBox(height: 20),
              const Center(
                child: Text(
                  'GACS V3.5 | SISTEMA MULTIDISCIPLINARIO',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: GacsColors.silver,
                    fontSize: 11,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ModuleCard extends StatelessWidget {
  final GacsModule module;
  final VoidCallback onTap;

  const ModuleCard({
    super.key,
    required this.module,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: GacsColors.dark,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color: Color(0xFF806B24)),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(module.icon, color: GacsColors.gold, size: 43),
              const SizedBox(height: 15),
              Text(
                module.name,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: GacsColors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                module.description,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: GacsColors.silver,
                  fontSize: 11,
                ),
              ),
              const SizedBox(height: 12),
              const Icon(Icons.arrow_forward, color: GacsColors.gold),
            ],
          ),
        ),
      ),
    );
  }
}

class ModuleDetailScreen extends StatelessWidget {
  final GacsModule module;

  const ModuleDetailScreen({super.key, required this.module});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          module.name,
          style: const TextStyle(
            color: GacsColors.gold,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: GacsColors.dark,
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const Text(
            'HERRAMIENTAS DEL MÓDULO',
            style: TextStyle(
              color: GacsColors.gold,
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 18),
          ...module.tools.map(
            (tool) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Card(
                color: GacsColors.dark,
                child: ListTile(
                  contentPadding: const EdgeInsets.all(14),
                  leading: Icon(tool.icon, color: GacsColors.gold, size: 28),
                  title: Text(
                    tool.name,
                    style: const TextStyle(color: GacsColors.white),
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Text(
                      tool.description,
                      style: const TextStyle(color: GacsColors.silver),
                    ),
                  ),
                  trailing: const Icon(
                    Icons.chevron_right,
                    color: GacsColors.gold,
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ToolScreen(
                          module: module,
                          tool: tool,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ToolScreen extends StatelessWidget {
  final GacsModule module;
  final GacsTool tool;

  const ToolScreen({
    super.key,
    required this.module,
    required this.tool,
  });

  @override
  Widget build(BuildContext context) {
    final isAreaCalculator = tool.name == 'Calculadora de áreas';
    final isUnitConverter = tool.name == 'Conversor de unidades';
    final isCalculator = tool.name == 'Calculadora';

    return Scaffold(
      appBar: AppBar(
        title: Text(
          tool.name,
          style: const TextStyle(color: GacsColors.gold),
        ),
        backgroundColor: GacsColors.dark,
      ),
      body: ListView(
        padding: const EdgeInsets.all(22),
        children: [
          Icon(tool.icon, color: GacsColors.gold, size: 65),
          const SizedBox(height: 18),
          Text(
            tool.name,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: GacsColors.gold,
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'Módulo: ${module.name}',
            textAlign: TextAlign.center,
            style: const TextStyle(color: GacsColors.silver),
          ),
          const SizedBox(height: 22),
          Text(
            tool.description,
            textAlign: TextAlign.center,
            style: const TextStyle(color: GacsColors.white, fontSize: 16),
          ),
          const SizedBox(height: 28),

          if (isAreaCalculator) const AreaCalculator(),

          if (isUnitConverter) const UnitConverter(),

          if (isCalculator) const BasicCalculator(),

          if (!isAreaCalculator && !isUnitConverter && !isCalculator)
            Card(
              color: GacsColors.dark,
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  children: [
                    const Icon(
                      Icons.construction,
                      color: GacsColors.gold,
                      size: 35,
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Espacio de trabajo del módulo',
                      style: TextStyle(
                        color: GacsColors.gold,
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Esta ruta ya está conectada. La función especializada '
                      'debe implementarse y validarse antes de utilizarla '
                      'en proyectos reales.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: GacsColors.silver),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Herramienta: ${tool.name}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: GacsColors.white),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class AreaCalculator extends StatefulWidget {
  const AreaCalculator({super.key});

  @override
  State<AreaCalculator> createState() => _AreaCalculatorState();
}

class _AreaCalculatorState extends State<AreaCalculator> {
  final lengthController = TextEditingController();
  final widthController = TextEditingController();
  double? result;

  @override
  void dispose() {
    lengthController.dispose();
    widthController.dispose();
    super.dispose();
  }

  void calculate() {
    final length = double.tryParse(lengthController.text);
    final width = double.tryParse(widthController.text);

    if (length == null || width == null || length <= 0 || width <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Introduce medidas válidas.')),
      );
      return;
    }

    setState(() => result = length * width);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: lengthController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: const InputDecoration(
            labelText: 'Largo en metros',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: widthController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: const InputDecoration(
            labelText: 'Ancho en metros',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 15),
        FilledButton(
          onPressed: calculate,
          child: const Text('CALCULAR ÁREA'),
        ),
        if (result != null) ...[
          const SizedBox(height: 20),
          Text(
            'Área: ${result!.toStringAsFixed(2)} m²',
            style: const TextStyle(
              color: GacsColors.gold,
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ],
    );
  }
}

class UnitConverter extends StatefulWidget {
  const UnitConverter({super.key});

  @override
  State<UnitConverter> createState() => _UnitConverterState();
}

class _UnitConverterState extends State<UnitConverter> {
  final controller = TextEditingController();
  String conversion = 'Metros a centímetros';
  String result = '';

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void convert() {
    final value = double.tryParse(controller.text);

    if (value == null) {
      setState(() => result = 'Introduce un número válido.');
      return;
    }

    double converted;
    String unit;

    switch (conversion) {
      case 'Metros a centímetros':
        converted = value * 100;
        unit = 'cm';
        break;
      case 'Centímetros a metros':
        converted = value / 100;
        unit = 'm';
        break;
      case 'Metros a milímetros':
        converted = value * 1000;
        unit = 'mm';
        break;
      default:
        converted = value / 1000;
        unit = 'm';
    }

    setState(() => result = '${converted.toStringAsFixed(3)} $unit');
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        DropdownButtonFormField<String>(
          value: conversion,
          decoration: const InputDecoration(
            labelText: 'Conversión',
            border: OutlineInputBorder(),
          ),
          items: const [
            DropdownMenuItem(
              value: 'Metros a centímetros',
              child: Text('Metros a centímetros'),
            ),
            DropdownMenuItem(
              value: 'Centímetros a metros',
              child: Text('Centímetros a metros'),
            ),
            DropdownMenuItem(
              value: 'Metros a milímetros',
              child: Text('Metros a milímetros'),
            ),
            DropdownMenuItem(
              value: 'Milímetros a metros',
              child: Text('Milímetros a metros'),
            ),
          ],
          onChanged: (value) {
            if (value != null) setState(() => conversion = value);
          },
        ),
        const SizedBox(height: 12),
        TextField(
          controller: controller,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: const InputDecoration(
            labelText: 'Valor',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 15),
        FilledButton(
          onPressed: convert,
          child: const Text('CONVERTIR'),
        ),
        const SizedBox(height: 15),
        Text(
          result,
          style: const TextStyle(
            color: GacsColors.gold,
            fontSize: 21,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}

class BasicCalculator extends StatefulWidget {
  const BasicCalculator({super.key});

  @override
  State<BasicCalculator> createState() => _BasicCalculatorState();
}

class _BasicCalculatorState extends State<BasicCalculator> {
  final firstController = TextEditingController();
  final secondController = TextEditingController();
  String operation = '+';
  String result = '';

  @override
  void dispose() {
    firstController.dispose();
    secondController.dispose();
    super.dispose();
  }

  void calculate() {
    final a = double.tryParse(firstController.text);
    final b = double.tryParse(secondController.text);

    if (a == null || b == null) {
      setState(() => result = 'Introduce dos números válidos.');
      return;
    }

    double answer;

    switch (operation) {
      case '-':
        answer = a - b;
        break;
      case '*':
        answer = a * b;
        break;
      case '/':
        if (b == 0) {
          setState(() => result = 'No se puede dividir entre cero.');
          return;
        }
        answer = a / b;
        break;
      default:
        answer = a + b;
    }

    setState(() => result = 'Resultado: ${answer.toStringAsFixed(3)}');
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: firstController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: const InputDecoration(
            labelText: 'Primer número',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 12),
        DropdownButtonFormField<String>(
          value: operation,
          decoration: const InputDecoration(
            labelText: 'Operación',
            border: OutlineInputBorder(),
          ),
          items: const [
            DropdownMenuItem(value: '+', child: Text('Suma (+)')),
            DropdownMenuItem(value: '-', child: Text('Resta (-)')),
            DropdownMenuItem(value: '*', child: Text('Multiplicación (×)')),
            DropdownMenuItem(value: '/', child: Text('División (÷)')),
          ],
          onChanged: (value) {
            if (value != null) setState(() => operation = value);
          },
        ),
        const SizedBox(height: 12),
        TextField(
          controller: secondController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: const InputDecoration(
            labelText: 'Segundo número',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 15),
        FilledButton(
          onPressed: calculate,
          child: const Text('CALCULAR'),
        ),
        const SizedBox(height: 15),
        Text(
          result,
          style: const TextStyle(
            color: GacsColors.gold,
            fontSize: 21,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}

