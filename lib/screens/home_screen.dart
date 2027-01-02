
import 'package:flutter/material.dart';
import '../Modules/cad_module.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const Color gold = Color(0xFFD4AF37);
  static const Color background = Color(0xFF101010);
  static const Color surface = Color(0xFF1C1C1C);
  static const Color surfaceLight = Color(0xFF252525);

  static const String logoPath =
      'assets/imagen/file_000000001e2481f5be59c523ea8fd147.webp';

  static const List<_ModuleInfo> moduleList = [
    _ModuleInfo(
      name: 'Diseño Arquitectónico',
      description: 'Planos, distribución y documentación arquitectónica',
      icon: Icons.architecture,
      status: 'Pendiente de integración',
    ),
    _ModuleInfo(
      name: 'Ingeniería',
      description: 'Cálculos técnicos y herramientas de ingeniería',
      icon: Icons.engineering,
      status: 'Pendiente de integración',
    ),
    _ModuleInfo(
      name: 'Edición Multimedia',
      description: 'Imagen, video, audio y gestión de archivos',
      icon: Icons.movie_creation,
      status: 'Pendiente de integración',
    ),
    _ModuleInfo(
      name: 'Proyectos',
      description: 'Administración y organización de proyectos',
      icon: Icons.folder_special,
      status: 'Pendiente de integración',
    ),
    _ModuleInfo(
      name: 'Modelado 3D',
      description: 'Modelado, visualización y elementos BIM',
      icon: Icons.view_in_ar,
      status: 'Pendiente de integración',
    ),
    _ModuleInfo(
      name: 'Diseño CAD 2D+3D',
      description: 'Dibujo técnico y herramientas de diseño',
      icon: Icons.design_services,
      status: 'Disponible',
      available: true,
    ),
  ];

  void _openModule(BuildContext context, _ModuleInfo module) {
    if (module.available) {
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => const CadModule(),
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            '${module.name}: pendiente de integración.',
          ),
          backgroundColor: surfaceLight,
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  Widget _buildLogo(double size) {
    return Image.asset(
      logoPath,
      width: size,
      height: size,
      fit: BoxFit.contain,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          width: size,
          height: size,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            border: Border.all(color: gold),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(
            Icons.workspace_premium,
            color: gold,
            size: size * 0.55,
          ),
        );
      },
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 25,
      ),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: gold.withAlpha(150),
        ),
        boxShadow: [
          BoxShadow(
            color: gold.withAlpha(18),
            blurRadius: 18,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Column(
        children: [
          _buildLogo(155),
          const SizedBox(height: 16),
          const Text(
            'GACS V3.5',
            style: TextStyle(
              color: gold,
              fontSize: 30,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'GLOBAL ARCHITECTURE & CONSTRUCTION SYSTEM',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 11,
              letterSpacing: 1.1,
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 13,
              vertical: 7,
            ),
            decoration: BoxDecoration(
              color: Colors.black26,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: gold.withAlpha(100),
              ),
            ),
            child: const Text(
              'PLATAFORMA DE DISEÑO E INGENIERÍA',
              style: TextStyle(
                color: gold,
                fontSize: 9,
                letterSpacing: 0.8,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildModuleCard(
    BuildContext context,
    _ModuleInfo module,
  ) {
    return Card(
      color: surface,
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(
          color: module.available
              ? gold
              : gold.withAlpha(65),
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () => _openModule(context, module),
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: gold.withAlpha(25),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  module.icon,
                  color: gold,
                  size: 27,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      module.name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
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
                    Row(
                      children: [
                        Icon(
                          module.available
                              ? Icons.check_circle
                              : Icons.pending_outlined,
                          size: 13,
                          color: module.available
                              ? Colors.greenAccent
                              : Colors.orangeAccent,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          module.status,
                          style: TextStyle(
                            color: module.available
                                ? Colors.greenAccent
                                : Colors.orangeAccent,
                            fontSize: 10,
                          ),
                        ),
                      ],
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
        backgroundColor: surface,
        elevation: 0,
        title: Row(
          children: [
            _buildLogo(38),
            const SizedBox(width: 10),
            const Text(
              'GACS V3.5',
              style: TextStyle(
                color: gold,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
              ),
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final horizontalPadding =
                constraints.maxWidth > 700 ? 40.0 : 16.0;

            return Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: 850,
                ),
                child: ListView(
                  padding: EdgeInsets.symmetric(
                    horizontal: horizontalPadding,
                    vertical: 20,
                  ),
                  children: [
                    _buildHeader(context),
                    const SizedBox(height: 28),
                    const Text(
                      'CENTRO DE OPERACIONES',
                      style: TextStyle(
                        color: gold,
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Selecciona el módulo que deseas utilizar.',
                      style: TextStyle(
                        color: Colors.white60,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 18),
                    ...moduleList.map(
                      (module) => _buildModuleCard(
                        context,
                        module,
                      ),
                    ),
                    const SizedBox(height: 18),
                    const Divider(color: Colors.white12),
                    const SizedBox(height: 10),
                    const Center(
                      child: Text(
                        'GACS V3.5 · BUILD 35',
                        style: TextStyle(
                          color: Colors.white38,
                          fontSize: 11,
                          letterSpacing: 1,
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

class _ModuleInfo {
  final String name;
  final String description;
  final String status;
  final IconData icon;
  final bool available;

  const _ModuleInfo({
    required this.name,
    required this.description,
    required this.status,
    required this.icon,
    this.available = false,
  });
}
