
import 'package:flutter/material.dart';
import '../core/modules/module_definition.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const Color gold = Color(0xFFD4AF37);
  static const Color background = Color(0xFF101010);
  static const Color surface = Color(0xFF1C1C1C);
  static const Color surfaceLight = Color(0xFF252525);

  static const String logoPath = 'assets/imagen/gacs_loco.png';

  void _openModule(
    BuildContext context,
    GacsModuleDefinition module,
  ) {
    Navigator.of(context).pushNamed(module.route);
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
          decoration: BoxDecoration(
            border: Border.all(color: gold),
            borderRadius: BorderRadius.circular(14),
          ),
          alignment: Alignment.center,
          child: Icon(
            Icons.workspace_premium,
            color: gold,
            size: size * 0.55,
          ),
        );
      },
    );
  }

  Widget _buildHeader() {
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
          _buildLogo(145),
          const SizedBox(height: 16),
          const Text(
            'GACS V3.5',
            textAlign: TextAlign.center,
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
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 13,
              vertical: 8,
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
              textAlign: TextAlign.center,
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
    GacsModuleDefinition module,
  ) {
    return Card(
      color: surface,
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(
          color: gold.withAlpha(100),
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
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      module.title,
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
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Row(
                      children: [
                        Icon(
                          Icons.circle,
                          color: Colors.greenAccent,
                          size: 9,
                        ),
                        SizedBox(width: 6),
                        Text(
                          'Abrir área de trabajo',
                          style: TextStyle(
                            color: Colors.greenAccent,
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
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
    final modules = GacsModuleRegistry.all;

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
        actions: [
          IconButton(
            tooltip: 'Información del sistema',
            icon: const Icon(
              Icons.info_outline,
              color: gold,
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
                    _buildHeader(),

                    const SizedBox(height: 28),

                    const Text(
                      'CENTRO DE OPERACIONES',
                      style: TextStyle(
                        color: gold,
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1,
                      ),
                    ),

                    const SizedBox(height: 7),

                    const Text(
                      'Selecciona el área de trabajo que deseas utilizar.',
                      style: TextStyle(
                        color: Colors.white60,
                        fontSize: 12,
                      ),
                    ),

                    const SizedBox(height: 12),

                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: surfaceLight,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: gold.withAlpha(50),
                        ),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.dashboard_customize,
                            color: gold,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              '${modules.length} áreas registradas en GACS V3.5',
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 18),

                    ...modules.map(
                      (module) => _buildModuleCard(
                        context,
                        module,
                      ),
                    ),

                    const SizedBox(height: 18),

                    const Divider(
                      color: Colors.white12,
                    ),

                    const SizedBox(height: 12),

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

                    const SizedBox(height: 12),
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
