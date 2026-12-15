
import 'package:flutter/material.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const GacsApp());
}

// COLORES GENERALES
class GacsColors {
  static const Color black = Color(0xFF101010);
  static const Color dark = Color(0xFF1B1B1B);
  static const Color gold = Color(0xFFFFD700);
  static const Color silver = Color(0xFFC0C0C0);
  static const Color white = Color(0xFFFFFFFF);
}

// APLICACION PRINCIPAL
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

// PANTALLA DE BIENVENIDA
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _goToHome();
  }

  Future<void> _goToHome() async {
    await Future.delayed(const Duration(seconds: 3));

    if (!mounted) return;

    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => const HomeScreen(),
      ),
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
            colors: [
              Color(0xFF252525),
              GacsColors.black,
            ],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.workspace_premium,
              color: GacsColors.gold,
              size: 105,
            ),
            const SizedBox(height: 25),
            const Text(
              'GACS',
              style: TextStyle(
                color: GacsColors.gold,
                fontSize: 42,
                fontWeight: FontWeight.bold,
                letterSpacing: 8,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'VERSION 3.5',
              style: TextStyle(
                color: GacsColors.silver,
                fontSize: 17,
                letterSpacing: 4,
              ),
            ),
            const SizedBox(height: 35),
            const Text(
              'Gabriel castillo te da la bienvenida',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: GacsColors.white,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 45),
            const CircularProgressIndicator(
              color: GacsColors.gold,
            ),
          ],
        ),
      ),
    );
  }
}

// PANEL PRINCIPAL
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const List<Map<String, dynamic>> modules = [
    {
      'name': 'Arquitectura',
      'description': 'Diseño y planos arquitectónicos',
      'icon': Icons.architecture,
    },
    {
      'name': 'Ingeniería',
      'description': 'Cálculo y diseño de ingeniería',
      'icon': Icons.engineering,
    },
    {
      'name': 'Diseño 3D',
      'description': 'Modelado y visualización 3D',
      'icon': Icons.view_in_ar,
    },
    {
      'name': 'Multimedia',
      'description': 'Edición y creación multimedia',
      'icon': Icons.movie_creation,
    },
    {
      'name': 'Herramientas',
      'description': 'Herramientas de trabajo',
      'icon': Icons.build,
    },
    {
      'name': 'Inteligencia Artificial',
      'description': 'Asistencia inteligente GACS',
      'icon': Icons.smart_toy,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: GacsColors.dark,
        title: const Text(
          'GACS V3.5',
          style: TextStyle(
            color: GacsColors.gold,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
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
                style: TextStyle(
                  color: GacsColors.silver,
                  fontSize: 15,
                ),
              ),
              const SizedBox(height: 25),

              LayoutBuilder(
                builder: (context, constraints) {
                  final columns =
                      constraints.maxWidth >= 600 ? 3 : 2;

                  return GridView.builder(
                    shrinkWrap: true,
                    physics:
                        const NeverScrollableScrollPhysics(),
                    itemCount: modules.length,
                    gridDelegate:
                        SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: columns,
                      crossAxisSpacing: 14,
                      mainAxisSpacing: 14,
                      childAspectRatio: 0.92,
                    ),
                    itemBuilder: (context, index) {
                      final module = modules[index];

                      return ModuleCard(
                        name: module['name'] as String,
                        description:
                            module['description'] as String,
                        icon: module['icon'] as IconData,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  ModuleScreen(
                                name: module['name'] as String,
                                description:
                                    module['description']
                                        as String,
                                icon: module['icon'] as IconData,
                              ),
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
                  'GACS V3.5  |  SISTEMA MULTIDISCIPLINARIO',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: GacsColors.silver,
                    fontSize: 11,
                    letterSpacing: 1,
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

// TARJETA DE CADA MODULO
class ModuleCard extends StatelessWidget {
  final String name;
  final String description;
  final IconData icon;
  final VoidCallback onTap;

  const ModuleCard({
    super.key,
    required this.name,
    required this.description,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: GacsColors.dark,
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(
          color: Color(0xFF806B24),
          width: 1,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 43,
                color: GacsColors.gold,
              ),
              const SizedBox(height: 14),
              Text(
                name,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: GacsColors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                description,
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
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// PANTALLA DE ENTRADA A CADA MODULO
class ModuleScreen extends StatelessWidget {
  final String name;
  final String description;
  final IconData icon;

  const ModuleScreen({
    super.key,
    required this.name,
    required this.description,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: GacsColors.dark,
        title: Text(
          name,
          style: const TextStyle(
            color: GacsColors.gold,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                color: GacsColors.gold,
                size: 85,
              ),
              const SizedBox(height: 25),
              Text(
                name,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: GacsColors.gold,
                  fontSize: 27,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                description,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: GacsColors.silver,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 25),
              const Text(
                'Panel de acceso del módulo.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: GacsColors.white,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
