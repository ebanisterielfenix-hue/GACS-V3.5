
import 'package:flutter/material.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const GacsApp());
}

// ======================================================
// COLORES GACS
// ======================================================

class GacsColors {
  static const black = Color(0xFF101010);
  static const dark = Color(0xFF1B1B1B);
  static const gold = Color(0xFFFFD700);
  static const silver = Color(0xFFC0C0C0);
  static const white = Colors.white;
}

// ======================================================
// CONFIGURACION DE MODULOS
// ======================================================

class GacsModule {
  final String name;
  final String description;
  final IconData icon;
  final List<String> tools;

  const GacsModule({
    required this.name,
    required this.description,
    required this.icon,
    required this.tools,
  });
}

const List<GacsModule> gacsModules = [
  GacsModule(
    name: 'Arquitectura',
    description: 'Diseño y planos arquitectónicos',
    icon: Icons.architecture,
    tools: [
      'Diseño de planos',
      'Distribución de espacios',
      'Cálculo de áreas',
      'Diseño de fachadas',
      'Planos de construcción',
      'Presupuesto arquitectónico',
    ],
  ),
  GacsModule(
    name: 'Ingeniería',
    description: 'Cálculo y diseño de ingeniería',
    icon: Icons.engineering,
    tools: [
      'Cálculo estructural',
      'Resistencia de materiales',
      'Mecánica de suelos',
      'Diseño de cimentaciones',
      'Cálculo de concreto',
      'Cuantificación de acero',
      'Presupuesto de obra',
    ],
  ),
  GacsModule(
    name: 'Diseño 3D',
    description: 'Modelado y visualización 3D',
    icon: Icons.view_in_ar,
    tools: [
      'Modelado 3D',
      'Diseño de muebles',
      'Diseño de interiores',
      'Visualización de proyectos',
      'Materiales y acabados',
    ],
  ),
  GacsModule(
    name: 'Multimedia',
    description: 'Edición y creación multimedia',
    icon: Icons.movie_creation,
    tools: [
      'Editor de imágenes',
      'Edición de video',
      'Diseño gráfico',
      'Presentaciones',
      'Catálogos digitales',
    ],
  ),
  GacsModule(
    name: 'Herramientas',
    description: 'Herramientas de trabajo',
    icon: Icons.build,
    tools: [
      'Calculadora',
      'Conversor de unidades',
      'Calculadora de materiales',
      'Generador de presupuestos',
      'Gestión de proyectos',
    ],
  ),
  GacsModule(
    name: 'Inteligencia Artificial',
    description: 'Asistencia inteligente GACS',
    icon: Icons.smart_toy,
    tools: [
      'Asistente de arquitectura',
      'Asistente de ingeniería',
      'Asistente de construcción',
      'Asistente de diseño',
      'Análisis de proyectos',
    ],
  ),
];

// ======================================================
// APLICACION
// ======================================================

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
      home: const SplashScreen(),
    );
  }
}

// ======================================================
// BIENVENIDA
// ======================================================

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _start();
  }

  Future<void> _start() async {
    await Future.delayed(const Duration(seconds: 3));

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const HomeScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF252525), GacsColors.black],
          ),
        ),
        child: const Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.workspace_premium,
              color: GacsColors.gold,
              size: 105,
            ),
            SizedBox(height: 25),
            Text(
              'GACS',
              style: TextStyle(
                color: GacsColors.gold,
                fontSize: 42,
                fontWeight: FontWeight.bold,
                letterSpacing: 8,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'VERSION 3.5',
              style: TextStyle(
                color: GacsColors.silver,
                fontSize: 17,
                letterSpacing: 4,
              ),
            ),
            SizedBox(height: 35),
            Text(
              'Gabriel castillo te da la bienvenida',
              textAlign: TextAlign.center,
              style: TextStyle(color: GacsColors.white),
            ),
            SizedBox(height: 45),
            CircularProgressIndicator(color: GacsColors.gold),
          ],
        ),
      ),
    );
  }
}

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
            icon: const Icon(Icons.info_outline, color: GacsColors.gold),
            onPressed: () {
              showAboutDialog(
                context: context,
                applicationName: 'GACS V3.5',
                applicationVersion: '3.5.0+1',
                applicationLegalese:
                    'Global Architecture & Construction System',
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
              const SizedBox(height: 12),
              const Text(
                'PANEL PRINCIPAL',
                style: TextStyle(
                  color: GacsColors.gold,
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Selecciona el módulo de trabajo',
                style: TextStyle(color: GacsColors.silver),
              ),
              const SizedBox(height: 25),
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
                      childAspectRatio: 0.92,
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
                                  ModuleWorkspace(module: module),
                            ),
                          );
                        },
                      );
                    },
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
        ),
      ),
    );
  }
}

// ======================================================
// TARJETAS
// ======================================================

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
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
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
              Icon(module.icon, size: 43, color: GacsColors.gold),
              const SizedBox(height: 14),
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
              const SizedBox(height: 10),
              const Icon(Icons.arrow_forward, color: GacsColors.gold),
            ],
          ),
        ),
      ),
    );
  }
}

// ======================================================
// ESPACIO DE TRABAJO DE CADA MODULO
// ======================================================

class ModuleWorkspace extends StatelessWidget {
  final GacsModule module;

  const ModuleWorkspace({
    super.key,
    required this.module,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: GacsColors.dark,
        title: Text(
          module.name,
          style: const TextStyle(
            color: GacsColors.gold,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            Icon(module.icon, size: 75, color: GacsColors.gold),
            const SizedBox(height: 15),
            Text(
              module.name.toUpperCase(),
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: GacsColors.gold,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              module.description,
              textAlign: TextAlign.center,
              style: const TextStyle(color: GacsColors.silver),
            ),
            const SizedBox(height: 30),
            const Text(
              'HERRAMIENTAS DEL MÓDULO',
              style: TextStyle(
                color: GacsColors.gold,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 12),
            ...module.tools.map(
              (tool) => Card(
                color: GacsColors.dark,
                child: ListTile(
                  leading: const Icon(
                    Icons.settings_suggest,
                    color: GacsColors.gold,
                  ),
                  title: Text(
                    tool,
                    style: const TextStyle(color: GacsColors.white),
                  ),
                  trailing: const Icon(
                    Icons.arrow_forward_ios,
                    color: GacsColors.gold,
                    size: 17,
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ToolScreen(
                          moduleName: module.name,
                          toolName: tool,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ======================================================
// PANTALLA INDIVIDUAL DE HERRAMIENTA
// ======================================================

class ToolScreen extends StatelessWidget {
  final String moduleName;
  final String toolName;

  const ToolScreen({
    super.key,
    required this.moduleName,
    required this.toolName,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: GacsColors.dark,
        title: Text(
          toolName,
          style: const TextStyle(color: GacsColors.gold),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.construction,
                size: 75,
                color: GacsColors.gold,
              ),
              const SizedBox(height: 22),
              Text(
                toolName,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: GacsColors.gold,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Módulo: $moduleName',
                style: const TextStyle(color: GacsColors.silver),
              ),
              const SizedBox(height: 20),
              const Text(
                'Esta herramienta está identificada y tiene su propia ruta de acceso. Su función técnica debe implementarse y validarse antes de utilizarla en proyectos reales.',
                textAlign: TextAlign.center,
                style: TextStyle(color: GacsColors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
