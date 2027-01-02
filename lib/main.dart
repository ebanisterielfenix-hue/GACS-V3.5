
import 'package:flutter/material.dart';

import 'architecture/architecture_screen.dart';
import 'cad/cad_screen.dart';
import 'construction/construction_screen.dart';
import 'design3d/design3d_screen.dart';
import 'engineering/engineering_screen.dart';
import 'multimedia/multimedia_screen.dart';
import 'tools/technical_tools_screen.dart';
import 'core/projects/projects_screen.dart';

import 'screens/home_screen.dart';
import 'screens/splash_screen.dart';
import 'modules/modules_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const GACSApp());
}

class GACSApp extends StatelessWidget {
  const GACSApp({super.key});

  static const Color gold = Color(0xFFD4AF37);
  static const Color black = Color(0xFF101010);
  static const Color surface = Color(0xFF1C1C1C);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GACS V3.5',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: black,
        colorScheme: const ColorScheme.dark(
          primary: gold,
          secondary: Color(0xFFC0C0C0),
          surface: surface,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: surface,
          foregroundColor: gold,
          centerTitle: true,
          elevation: 0,
        ),
        cardTheme: CardThemeData(
          color: surface,
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),

      initialRoute: '/',

      routes: {
        '/': (_) => const SplashScreen(),
        '/home': (_) => const HomeScreen(),
        '/modules': (_) => const ModulesScreen(),

        '/architecture': (_) => const ArchitectureScreen(),
        '/engineering': (_) => const EngineeringScreen(),
        '/construction': (_) => const ConstructionScreen(),
        '/cad': (_) => const CadScreen(),
        '/design3d': (_) => const Design3DScreen(),
        '/multimedia': (_) => const MultimediaScreen(),
        '/tools': (_) => const TechnicalToolsScreen(),
        '/projects': (_) => const ProjectsScreen(),
      },

      onUnknownRoute: (settings) {
        return MaterialPageRoute<void>(
          builder: (_) => Scaffold(
            appBar: AppBar(title: const Text('GACS V3.5')),
            body: Center(
              child: Text(
                'No existe la ruta: ${settings.name}',
                textAlign: TextAlign.center,
              ),
            ),
          ),
        );
      },
    );
  }
}

import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const Color gold = Color(0xFFD4AF37);
  static const Color background = Color(0xFF101010);
  static const Color surface = Color(0xFF1C1C1C);

  static const String logoPath = 'assets/imagen/gacs_loco.png';

  static const List<_ModuleItem> modules = [
    _ModuleItem(
      title: 'Arquitectura',
      description: 'Planos, distribución y diseño arquitectónico.',
      icon: Icons.architecture,
      route: '/architecture',
    ),
    _ModuleItem(
      title: 'Ingeniería',
      description: 'Cálculos y herramientas técnicas.',
      icon: Icons.engineering,
      route: '/engineering',
    ),
    _ModuleItem(
      title: 'Construcción',
      description: 'Cantidades, materiales y presupuestos.',
      icon: Icons.construction,
      route: '/construction',
    ),
    _ModuleItem(
      title: 'CAD 2D',
      description: 'Dibujo técnico, capas y exportación.',
      icon: Icons.draw,
      route: '/cad',
    ),
    _ModuleItem(
      title: 'Diseño 3D',
      description: 'Modelado y visualización de elementos.',
      icon: Icons.view_in_ar,
      route: '/design3d',
    ),
    _ModuleItem(
      title: 'Multimedia',
      description: 'Imágenes, videos y audio.',
      icon: Icons.perm_media,
      route: '/multimedia',
    ),
    _ModuleItem(
      title: 'Herramientas técnicas',
      description: 'Conversores y cálculos auxiliares.',
      icon: Icons.build,
      route: '/tools',
    ),
    _ModuleItem(
      title: 'Proyectos',
      description: 'Administración de proyectos y archivos.',
      icon: Icons.folder_special,
      route: '/projects',
    ),
  ];

  void openModule(BuildContext context, String route) {
    Navigator.of(context).pushNamed(route);
  }

  Widget buildLogo(double size) {
    return Image.asset(
      logoPath,
      width: size,
      height: size,
      fit: BoxFit.contain,
      errorBuilder: (_, __, ___) {
        return Icon(
          Icons.workspace_premium,
          color: gold,
          size: size * 0.8,
        );
      },
    );
  }

  Widget buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: gold.withAlpha(150)),
        boxShadow: [
          BoxShadow(
            color: gold.withAlpha(18),
            blurRadius: 18,
          ),
        ],
      ),
      child: Column(
        children: [
          buildLogo(125),
          const SizedBox(height: 12),
          const Text(
            'GACS V3.5',
            style: TextStyle(
              color: gold,
              fontSize: 29,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'GLOBAL ARCHITECTURE & CONSTRUCTION SYSTEM',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white70,
              fontSize: 10,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'PLATAFORMA DE DISEÑO E INGENIERÍA',
            style: TextStyle(
              color: gold,
              fontSize: 10,
              letterSpacing: 1,
            ),
          ),
        ],
      ),
    );
  }

  Widget buildModuleCard(
    BuildContext context,
    _ModuleItem module,
  ) {
    return Card(
      color: surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
        side: BorderSide(color: gold.withAlpha(100)),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(15),
        onTap: () => openModule(context, module.route),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: gold.withAlpha(25),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  module.icon,
                  color: gold,
                  size: 28,
                ),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      module.title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      module.description,
                      style: const TextStyle(
                        color: Colors.white60,
                        fontSize: 11,
                      ),
                    ),
                    const SizedBox(height: 7),
                    const Text(
                      'ENTRAR AL MÓDULO',
                      style: TextStyle(
                        color: gold,
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.arrow_forward_ios,
                color: gold,
                size: 16,
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        title: const Text(
          'CENTRO DE OPERACIONES',
          style: TextStyle(
            color: gold,
            fontWeight: FontWeight.bold,
            fontSize: 15,
          ),
        ),
        actions: [
          IconButton(
            tooltip: 'Información de GACS',
            icon: const Icon(Icons.info_outline),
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
            final padding =
                constraints.maxWidth > 700 ? 35.0 : 16.0;

            return Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: 900,
                ),
                child: ListView(
                  padding: EdgeInsets.all(padding),
                  children: [
                    buildHeader(),

                    const SizedBox(height: 25),

                    const Text(
                      'ÁREAS DE TRABAJO',
                      style: TextStyle(
                        color: gold,
                        fontWeight: FontWeight.bold,
                        fontSize: 19,
                      ),
                    ),

                    const SizedBox(height: 7),

                    const Text(
                      'Selecciona el módulo para acceder directamente '
                      'a sus herramientas.',
                      style: TextStyle(
                        color: Colors.white60,
                        fontSize: 12,
                      ),
                    ),

                    const SizedBox(height: 16),

                    for (final module in modules)
                      buildModuleCard(context, module),

                    const SizedBox(height: 20),

                    const Divider(color: Colors.white12),

                    const Center(
                      child: Text(
                        'GACS V3.5 | BUILD 35',
                        style: TextStyle(
                          color: Colors.white38,
                          fontSize: 11,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _ModuleItem {
  final String title;
  final String description;
  final IconData icon;
  final String route;

  const _ModuleItem({
    required this.title,
    required this.description,
    required this.icon,
    required this.route,
  });
}

import 'package:flutter/material.dart';

class ModulesScreen extends StatelessWidget {
  const ModulesScreen({super.key});

  static const Color gold = Color(0xFFD4AF37);
  static const Color surface = Color(0xFF1C1C1C);

  static const List<_ModuleItem> modules = [
    _ModuleItem('Arquitectura', Icons.architecture, '/architecture'),
    _ModuleItem('Ingeniería', Icons.engineering, '/engineering'),
    _ModuleItem('Construcción', Icons.construction, '/construction'),
    _ModuleItem('CAD 2D', Icons.draw, '/cad'),
    _ModuleItem('Diseño 3D', Icons.view_in_ar, '/design3d'),
    _ModuleItem('Multimedia', Icons.perm_media, '/multimedia'),
    _ModuleItem('Herramientas técnicas', Icons.build, '/tools'),
    _ModuleItem('Proyectos', Icons.folder_special, '/projects'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GACS V3.5 | MÓDULOS'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'CENTRO DE MÓDULOS',
            style: TextStyle(
              color: gold,
              fontSize: 21,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Acceso directo a las áreas de trabajo.',
            style: TextStyle(color: Colors.white60),
          ),
          const SizedBox(height: 18),
          for (final module in modules)
            Card(
              color: surface,
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                contentPadding: const EdgeInsets.all(15),
                leading: Icon(
                  module.icon,
                  color: gold,
                  size: 30,
                ),
                title: Text(
                  module.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                trailing: const Icon(
                  Icons.arrow_forward_ios,
                  color: gold,
                  size: 16,
                ),
                onTap: () {
                  Navigator.of(context).pushNamed(module.route);
                },
              ),
            ),
        ],
      ),
    );
  }
}

class _ModuleItem {
  final String title;
  final IconData icon;
  final String route;

  const _ModuleItem(
    this.title,
    this.icon,
    this.route,
  );
}
