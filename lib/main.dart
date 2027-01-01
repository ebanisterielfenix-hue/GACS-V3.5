
import 'package:flutter/material.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const GacsApp());
}

// ======================================================
// CONFIGURACIÓN GENERAL
// ======================================================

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

// ======================================================
// MODELOS DE DATOS
// ======================================================

class GacsTool {
  final String name;
  final String description;
  final IconData icon;
  final String type;

  const GacsTool({
    required this.name,
    required this.description,
    required this.icon,
    this.type = 'workspace',
  });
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

// ======================================================
// CATÁLOGO DE LOS SEIS MÓDULOS
// ======================================================

const List<GacsModule> gacsModules = [
  GacsModule(
    name: 'Arquitectura',
    description: 'Diseño y planos arquitectónicos',
    icon: Icons.architecture,
    tools: [
      GacsTool(
        name: 'Proyectos arquitectónicos',
        description: 'Organización de proyectos y documentación.',
        icon: Icons.map,
      ),
      GacsTool(
        name: 'Calculadora de áreas',
        description: 'Cálculo de superficies rectangulares.',
        icon: Icons.calculate,
        type: 'area',
      ),
      GacsTool(
        name: 'Diseño de espacios',
        description: 'Planificación de habitaciones y ambientes.',
        icon: Icons.grid_view,
      ),
      GacsTool(
        name: 'Puertas y ventanas',
        description: 'Registro de dimensiones y especificaciones.',
        icon: Icons.door_front_door,
      ),
      GacsTool(
        name: 'Ficha técnica',
        description: 'Registro de datos técnicos del proyecto.',
        icon: Icons.assignment,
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
        description: 'Registro y revisión de información estructural.',
        icon: Icons.account_tree,
      ),
      GacsTool(
        name: 'Mecánica de suelos',
        description: 'Registro de datos geotécnicos.',
        icon: Icons.landscape,
      ),
      GacsTool(
        name: 'Instalaciones eléctricas',
        description: 'Documentación de instalaciones eléctricas.',
        icon: Icons.electrical_services,
      ),
      GacsTool(
        name: 'Instalaciones hidráulicas',
        description: 'Documentación de redes hidráulicas.',
        icon: Icons.water_drop,
      ),
      GacsTool(
        name: 'Conversor de unidades',
        description: 'Conversión de unidades técnicas.',
        icon: Icons.swap_horiz,
        type: 'converter',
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
        description: 'Espacio de trabajo para modelos tridimensionales.',
        icon: Icons.view_in_ar,
      ),
      GacsTool(
        name: 'Visualización de proyectos',
        description: 'Organización y revisión de proyectos visuales.',
        icon: Icons.visibility,
      ),
      GacsTool(
        name: 'Diseño de interiores',
        description: 'Planificación de ambientes interiores.',
        icon: Icons.chair,
      ),
      GacsTool(
        name: 'Diseño de mobiliario',
        description: 'Diseño y documentación de muebles.',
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
        description: 'Espacio de organización de imágenes.',
        icon: Icons.image,
      ),
      GacsTool(
        name: 'Edición de video',
        description: 'Organización de proyectos audiovisuales.',
        icon: Icons.video_library,
      ),
      GacsTool(
        name: 'Diseño gráfico',
        description: 'Documentación de diseños gráficos.',
        icon: Icons.palette,
      ),
      GacsTool(
        name: 'Exportación multimedia',
        description: 'Registro de archivos para exportación.',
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
        description: 'Operaciones matemáticas básicas.',
        icon: Icons.calculate,
        type: 'calculator',
      ),
      GacsTool(
        name: 'Conversor de medidas',
        description: 'Conversión de medidas técnicas.',
        icon: Icons.straighten,
        type: 'converter',
      ),
      GacsTool(
        name: 'Gestión de proyectos',
        description: 'Organización de actividades y proyectos.',
        icon: Icons.folder,
      ),
      GacsTool(
        name: 'Presupuestos',
        description: 'Registro de partidas y costos.',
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
        description: 'Espacio para consultas arquitectónicas.',
        icon: Icons.auto_awesome,
      ),
      GacsTool(
        name: 'Asistente de ingeniería',
        description: 'Espacio para consultas técnicas.',
        icon: Icons.auto_awesome,
      ),
      GacsTool(
        name: 'Asistente de construcción',
        description: 'Planificación y documentación de obra.',
        icon: Icons.auto_awesome,
      ),
      GacsTool(
        name: 'Asistente de diseño',
        description: 'Organización de ideas de diseño.',
        icon: Icons.auto_awesome,
      ),
      GacsTool(
        name: 'Análisis de proyectos',
        description: 'Registro de análisis y observaciones.',
        icon: Icons.analytics,
      ),
    ],
  ),
];

// ======================================================
// PANEL PRINCIPAL
// ======================================================

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: GacsColors.dark,
        centerTitle: true,
        title: const Text(
          'GACS V3.5',
          style: TextStyle(
            color: GacsColors.gold,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(
              Icons.info_outline,
              color: GacsColors.gold,
            ),
            onPressed: () {
              showAboutDialog(
                context: context,
                applicationName: 'GACS V3.5',
                applicationVersion: '3.5.0',
                applicationLegalese:
                    'Global Architecture & Construction System',
              );
            },
          ),
        ],
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final columns = constraints.maxWidth >= 650 ? 3 : 2;

            return SingleChildScrollView(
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
                  GridView.builder(
                    shrinkWrap: true,
                    physics:
                        const NeverScrollableScrollPhysics(),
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

                      return Card(
                        color: GacsColors.dark,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                          side: const BorderSide(
                            color: Color(0xFF806B24),
                          ),
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    ModuleDetailScreen(module: module),
                              ),
                            );
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  module.icon,
                                  color: GacsColors.gold,
                                  size: 43,
                                ),
                                const SizedBox(height: 14),
                                Text(
                                  module.name,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    color: GacsColors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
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
                                const SizedBox(height: 10),
                                const Icon(
                                  Icons.arrow_forward,
                                  color: GacsColors.gold,
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 25),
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
            );
          },
        ),
      ),
    );
  }
}

// ======================================================
// PANTALLA DE HERRAMIENTAS DE CADA MÓDULO
// ======================================================

class ModuleDetailScreen extends StatelessWidget {
  final GacsModule module;

  const ModuleDetailScreen({
    super.key,
    required this.module,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          module.name,
          style: const TextStyle(color: GacsColors.gold),
        ),
        backgroundColor: GacsColors.dark,
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Text(
            'HERRAMIENTAS DE ${module.name.toUpperCase()}',
            style: const TextStyle(
              color: GacsColors.gold,
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 18),
          ...module.tools.map(
            (tool) => Card(
              color: GacsColors.dark,
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                contentPadding: const EdgeInsets.all(14),
                leading: Icon(
                  tool.icon,
                  color: GacsColors.gold,
                  size: 30,
                ),
                title: Text(
                  tool.name,
                  style: const TextStyle(
                    color: GacsColors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(
                    tool.description,
                    style: const TextStyle(
                      color: GacsColors.silver,
                    ),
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
        ],
      ),
    );
  }
}

// ======================================================
// PANTALLA DE CADA HERRAMIENTA
// ======================================================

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
    Widget workspace;

    switch (tool.type) {
      case 'area':
        workspace = const AreaCalculator();
        break;
      case 'converter':
        workspace = const UnitConverter();
        break;
      case 'calculator':
        workspace = const BasicCalculator();
        break;
      default:
        workspace = ProjectWorkspace(
          moduleName: module.name,
          toolName: tool.name,
        );
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: GacsColors.dark,
        title: Text(
          tool.name,
          style: const TextStyle(color: GacsColors.gold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Icon(
            tool.icon,
            color: GacsColors.gold,
            size: 65,
          ),
          const SizedBox(height: 18),
          Text(
            tool.name,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: GacsColors.gold,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'Módulo: ${module.name}',
            textAlign: TextAlign.center,
            style: const TextStyle(color: GacsColors.silver),
          ),
          const SizedBox(height: 15),
          Text(
            tool.description,
            textAlign: TextAlign.center,
            style: const TextStyle(color: GacsColors.white),
          ),
          const SizedBox(height: 25),
          workspace,
        ],
      ),
    );
  }
}

// ======================================================
// ESPACIO DE TRABAJO Y REGISTRO
// ======================================================

class ProjectWorkspace extends StatefulWidget {
  final String moduleName;
  final String toolName;

  const ProjectWorkspace({
    super.key,
    required this.moduleName,
    required this.toolName,
  });

  @override
  State<ProjectWorkspace> createState() =>
      _ProjectWorkspaceState();
}

class _ProjectWorkspaceState extends State<ProjectWorkspace> {
  final nameController = TextEditingController();
  final notesController = TextEditingController();
  String status = 'Sin registrar';

  @override
  void dispose() {
    nameController.dispose();
    notesController.dispose();
    super.dispose();
  }

  void saveRecord() {
    if (nameController.text.trim().isEmpty &&
        notesController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Introduce información antes de registrar.'),
        ),
      );
      return;
    }

    setState(() {
      status = 'Registro preparado correctamente';
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Información registrada en esta sesión.'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: GacsColors.dark,
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'ESPACIO DE TRABAJO',
              style: TextStyle(
                color: GacsColors.gold,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 18),
            TextField(
              controller: nameController,
              style: const TextStyle(color: GacsColors.white),
              decoration: const InputDecoration(
                labelText: 'Nombre del proyecto o registro',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: notesController,
              minLines: 4,
              maxLines: 8,
              style: const TextStyle(color: GacsColors.white),
              decoration: const InputDecoration(
                labelText: 'Datos, observaciones y especificaciones',
                alignLabelWithHint: true,
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            FilledButton.icon(
              onPressed: saveRecord,
              icon: const Icon(Icons.save),
              label: const Text('REGISTRAR INFORMACIÓN'),
            ),
            const SizedBox(height: 12),
            Text(
              status,
              textAlign: TextAlign.center,
              style: const TextStyle(color: GacsColors.gold),
            ),
            const SizedBox(height: 10),
            const Text(
              'Este registro permanece en la sesión actual. '
              'Todavía no se guarda en una base de datos.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: GacsColors.silver,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ======================================================
// CALCULADORA DE ÁREAS
// ======================================================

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
    final length = double.tryParse(
      lengthController.text.replaceAll(',', '.'),
    );
    final width = double.tryParse(
      widthController.text.replaceAll(',', '.'),
    );

    if (length == null ||
        width == null ||
        length <= 0 ||
        width <= 0) {
      showError('Introduce medidas válidas mayores que cero.');
      return;
    }

    setState(() {
      result = length * width;
    });
  }

  void showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: lengthController,
          keyboardType:
              const TextInputType.numberWithOptions(decimal: true),
          decoration: const InputDecoration(
            labelText: 'Largo en metros',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: widthController,
          keyboardType:
              const TextInputType.numberWithOptions(decimal: true),
          decoration: const InputDecoration(
            labelText: 'Ancho en metros',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 16),
        FilledButton.icon(
          onPressed: calculate,
          icon: const Icon(Icons.calculate),
          label: const Text('CALCULAR ÁREA'),
        ),
        if (result != null) ...[
          const SizedBox(height: 20),
          Text(
            'SUPERFICIE: ${result!.toStringAsFixed(2)} m²',
            style: const TextStyle(
              color: GacsColors.gold,
              fontWeight: FontWeight.bold,
              fontSize: 23,
            ),
          ),
        ],
      ],
    );
  }
}

// ======================================================
// CONVERSOR DE UNIDADES
// ======================================================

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
    final value = double.tryParse(
      controller.text.replaceAll(',', '.'),
    );

    if (value == null) {
      setState(() => result = 'Introduce un valor válido.');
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
      case 'Milímetros a metros':
        converted = value / 1000;
        unit = 'm';
        break;
      case 'Pulgadas a centímetros':
        converted = value * 2.54;
        unit = 'cm';
        break;
      default:
        converted = value / 2.54;
        unit = 'pulgadas';
    }

    setState(() {
      result = '${converted.toStringAsFixed(3)} $unit';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        DropdownButtonFormField<String>(
          value: conversion,
          decoration: const InputDecoration(
            labelText: 'Tipo de conversión',
            border: OutlineInputBorder(),
          ),
          items: const [
            'Metros a centímetros',
            'Centímetros a metros',
            'Metros a milímetros',
            'Milímetros a metros',
            'Pulgadas a centímetros',
            'Centímetros a pulgadas',
          ].map(
            (item) => DropdownMenuItem(
              value: item,
              child: Text(item),
            ),
          ).toList(),
          onChanged: (value) {
            if (value != null) {
              setState(() {
                conversion = value;
                result = '';
              });
            }
          },
        ),
        const SizedBox(height: 14),
        TextField(
          controller: controller,
          keyboardType:
              const TextInputType.numberWithOptions(decimal: true),
          decoration: const InputDecoration(
            labelText: 'Valor a convertir',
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
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}

// ======================================================
// CALCULADORA BÁSICA
// ======================================================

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
    final a = double.tryParse(
      firstController.text.replaceAll(',', '.'),
    );
    final b = double.tryParse(
      secondController.text.replaceAll(',', '.'),
    );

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

    setState(() {
      result = 'RESULTADO: ${answer.toStringAsFixed(3)}';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: firstController,
          keyboardType:
              const TextInputType.numberWithOptions(decimal: true),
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
            if (value != null) {
              setState(() => operation = value);
            }
          },
        ),
        const SizedBox(height: 12),
        TextField(
          controller: secondController,
          keyboardType:
              const TextInputType.numberWithOptions(decimal: true),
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
            fontWeight: FontWeight.bold,
            fontSize: 21,
          ),
        ),
      ],
    );
  }
}
