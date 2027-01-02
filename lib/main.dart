
import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart' as p;
import 'package:uuid/uuid.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await GacsStore.initialize();
    runApp(const GacsApp());
  } catch (e) {
    runApp(DatabaseErrorApp(error: e.toString()));
  }
}

// ============================================================
// COLORES
// ============================================================

class GacsColors {
  static const black = Color(0xFF101010);
  static const dark = Color(0xFF1B1B1B);
  static const gold = Color(0xFFFFD700);
  static const silver = Color(0xFFC0C0C0);
  static const white = Colors.white;
  static const red = Color(0xFFE57373);
}

// ============================================================
// ERROR DE BASE DE DATOS
// ============================================================

class DatabaseErrorApp extends StatelessWidget {
  final String error;

  const DatabaseErrorApp({super.key, required this.error});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: GacsColors.black,
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text(
              'No se pudo inicializar la base de datos.\n\n$error',
              style: const TextStyle(color: GacsColors.red),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================================
// MODELOS
// ============================================================

class GacsTool {
  final String id;
  final String name;
  final String description;
  final IconData icon;

  const GacsTool(
    this.id,
    this.name,
    this.description,
    this.icon,
  );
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

class GacsRecord {
  final String id;
  final String module;
  final String tool;
  final String name;
  final String details;
  final DateTime createdAt;

  const GacsRecord({
    required this.id,
    required this.module,
    required this.tool,
    required this.name,
    required this.details,
    required this.createdAt,
  });
}

// ============================================================
// ALMACENAMIENTO SQLITE
// ============================================================

class GacsStore {
  GacsStore._();

  static Database? _database;

  static Future<void> initialize() async {
    if (_database != null) return;

    final directory = await getDatabasesPath();
    final databasePath = p.join(directory, 'gacs_v35.db');

    _database = await openDatabase(
      databasePath,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE gacs_records (
            id TEXT PRIMARY KEY,
            module TEXT NOT NULL,
            tool TEXT NOT NULL,
            name TEXT NOT NULL,
            details TEXT NOT NULL,
            createdAt TEXT NOT NULL
          )
        ''');

        await db.execute('''
          CREATE INDEX idx_gacs_module_tool
          ON gacs_records(module, tool)
        ''');
      },
    );
  }

  static Database get database {
    if (_database == null) {
      throw StateError('Base de datos no inicializada.');
    }
    return _database!;
  }

  static Future<void> add(GacsRecord record) async {
    await database.insert(
      'gacs_records',
      {
        'id': record.id,
        'module': record.module,
        'tool': record.tool,
        'name': record.name,
        'details': record.details,
        'createdAt': record.createdAt.toIso8601String(),
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  static Future<void> delete(String id) async {
    await database.delete(
      'gacs_records',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  static Future<List<GacsRecord>> getForTool(
    String module,
    String tool,
  ) async {
    final rows = await database.query(
      'gacs_records',
      where: 'module = ? AND tool = ?',
      whereArgs: [module, tool],
      orderBy: 'createdAt DESC',
    );

    return rows.map(_fromRow).toList();
  }

  static Future<List<GacsRecord>> getAll() async {
    final rows = await database.query(
      'gacs_records',
      orderBy: 'createdAt DESC',
    );

    return rows.map(_fromRow).toList();
  }

  static GacsRecord _fromRow(Map<String, Object?> row) {
    return GacsRecord(
      id: row['id'] as String,
      module: row['module'] as String,
      tool: row['tool'] as String,
      name: row['name'] as String,
      details: row['details'] as String,
      createdAt: DateTime.parse(row['createdAt'] as String),
    );
  }

  static Future<int> count() async {
    final result = await database.rawQuery(
      'SELECT COUNT(*) AS total FROM gacs_records',
    );
    return Sqflite.firstIntValue(result) ?? 0;
  }
}

// ============================================================
// CATÁLOGO DE MÓDULOS
// ============================================================

const List<GacsModule> modules = [
  GacsModule(
    name: 'Arquitectura',
    description: 'Diseño y planos arquitectónicos',
    icon: Icons.architecture,
    tools: [
      GacsTool('planos', 'Planos arquitectónicos',
          'Registro y planificación de planos.', Icons.map),
      GacsTool('distribucion', 'Distribución de espacios',
          'Organización de ambientes.', Icons.grid_view),
      GacsTool('fachadas', 'Diseño de fachadas',
          'Registro de diseño de fachadas.', Icons.house),
      GacsTool('areas', 'Calculadora de áreas',
          'Cálculo de superficies.', Icons.calculate),
      GacsTool('aberturas', 'Puertas y ventanas',
          'Registro de dimensiones.', Icons.door_front_door),
      GacsTool('presupuesto', 'Presupuesto arquitectónico',
          'Estimación de cantidades y costos.', Icons.request_quote),
    ],
  ),
  GacsModule(
    name: 'Ingeniería',
    description: 'Cálculo y diseño de ingeniería',
    icon: Icons.engineering,
    tools: [
      GacsTool('estructura', 'Ingeniería estructural',
          'Cálculos geométricos preliminares.', Icons.account_tree),
      GacsTool('suelos', 'Mecánica de suelos',
          'Registro de datos geotécnicos.', Icons.landscape),
      GacsTool('electricidad', 'Instalaciones eléctricas',
          'Registro de circuitos y cargas.', Icons.electrical_services),
      GacsTool('hidraulica', 'Instalaciones hidráulicas',
          'Cálculo de volúmenes y redes.', Icons.water_drop),
      GacsTool('unidades', 'Conversor de unidades',
          'Conversión de medidas técnicas.', Icons.swap_horiz),
    ],
  ),
  GacsModule(
    name: 'CAD 2D + 3D',
    description: 'Dibujo técnico y diseño asistido',
    icon: Icons.draw,
    tools: [
      GacsTool('cad2d', 'Dibujo CAD 2D',
          'Dibujo técnico bidimensional.', Icons.edit),
      GacsTool('cad3d', 'Modelado CAD 3D',
          'Modelado tridimensional.', Icons.view_in_ar),
      GacsTool('capas', 'Gestión de capas',
          'Organización de dibujos.', Icons.layers),
      GacsTool('planos_cad', 'Proyectos CAD',
          'Registro de proyectos CAD.', Icons.folder_copy),
    ],
  ),
  GacsModule(
    name: 'Diseño 3D',
    description: 'Modelado y visualización 3D',
    icon: Icons.view_in_ar,
    tools: [
      GacsTool('modelado', 'Modelado 3D',
          'Ficha de dimensiones para modelos.', Icons.view_in_ar),
      GacsTool('visualizacion', 'Visualización de proyectos',
          'Organización de proyectos visuales.', Icons.visibility),
      GacsTool('interiores', 'Diseño de interiores',
          'Planificación de ambientes.', Icons.chair),
      GacsTool('mobiliario', 'Diseño de mobiliario',
          'Dimensiones y especificaciones de muebles.', Icons.weekend),
    ],
  ),
  GacsModule(
    name: 'Multimedia',
    description: 'Edición y creación multimedia',
    icon: Icons.movie_creation,
    tools: [
      GacsTool('imagenes', 'Edición de imágenes',
          'Registro de trabajos de imagen.', Icons.image),
      GacsTool('video', 'Edición de video',
          'Planificación audiovisual.', Icons.video_library),
      GacsTool('grafico', 'Diseño gráfico',
          'Registro de diseños gráficos.', Icons.palette),
      GacsTool('exportacion', 'Exportación multimedia',
          'Preparación de entregables.', Icons.file_upload),
    ],
  ),
  GacsModule(
    name: 'Herramientas',
    description: 'Herramientas de trabajo',
    icon: Icons.build,
    tools: [
      GacsTool('calculadora', 'Calculadora',
          'Operaciones matemáticas.', Icons.calculate),
      GacsTool('conversor', 'Conversor de medidas',
          'Conversión de medidas técnicas.', Icons.straighten),
      GacsTool('gestion', 'Gestión de proyectos',
          'Registro de proyectos.', Icons.folder),
      GacsTool('costos', 'Presupuestos',
          'Cálculo y registro de costos.', Icons.receipt_long),
    ],
  ),
  GacsModule(
    name: 'Inteligencia Artificial',
    description: 'Asistencia inteligente GACS',
    icon: Icons.smart_toy,
    tools: [
      GacsTool('ia_arquitectura', 'Asistente de arquitectura',
          'Consultas arquitectónicas.', Icons.auto_awesome),
      GacsTool('ia_ingenieria', 'Asistente de ingeniería',
          'Consultas técnicas.', Icons.auto_awesome),
      GacsTool('ia_construccion', 'Asistente de construcción',
          'Planificación de obras.', Icons.auto_awesome),
      GacsTool('ia_diseno', 'Asistente de diseño',
          'Ideas de diseño.', Icons.auto_awesome),
      GacsTool('ia_analisis', 'Análisis de proyectos',
          'Revisión de información.', Icons.analytics),
    ],
  ),
];

// ============================================================
// APLICACIÓN
// ============================================================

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

// ============================================================
// PANEL PRINCIPAL
// ============================================================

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
            icon: const Icon(Icons.info_outline,
                color: GacsColors.gold),
            onPressed: () => showAboutDialog(
              context: context,
              applicationName: 'GACS V3.5',
              applicationVersion: '3.5.0',
              applicationLegalese:
                  'Global Architecture & Construction System',
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final columns = constraints.maxWidth >= 700 ? 3 : 2;

            return CustomScrollView(
              slivers: [
                const SliverPadding(
                  padding: EdgeInsets.fromLTRB(18, 25, 18, 18),
                  sliver: SliverToBoxAdapter(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'PANEL PRINCIPAL',
                          style: TextStyle(
                            color: GacsColors.gold,
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Selecciona el módulo de trabajo',
                          style: TextStyle(color: GacsColors.silver),
                        ),
                      ],
                    ),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  sliver: SliverGrid(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final module = modules[index];

                        return Card(
                          color: GacsColors.dark,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(17),
                            side: const BorderSide(
                              color: Color(0xFF806B24),
                            ),
                          ),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(17),
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    ModuleScreen(module: module),
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(12),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(module.icon,
                                      color: GacsColors.gold,
                                      size: 42),
                                  const SizedBox(height: 13),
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
                                  const Icon(Icons.arrow_forward,
                                      color: GacsColors.gold),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                      childCount: modules.length,
                    ),
                    gridDelegate:
                        SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: columns,
                      crossAxisSpacing: 14,
                      mainAxisSpacing: 14,
                      childAspectRatio: 0.88,
                    ),
                  ),
                ),
                const SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.all(20),
                    child: Text(
                      'GACS V3.5 | SISTEMA MULTIDISCIPLINARIO',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: GacsColors.silver,
                        fontSize: 11,
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

// ============================================================
// PANTALLA DE MÓDULOS
// ============================================================

class ModuleScreen extends StatelessWidget {
  final GacsModule module;

  const ModuleScreen({super.key, required this.module});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(module.name,
            style: const TextStyle(color: GacsColors.gold)),
        backgroundColor: GacsColors.dark,
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Text(
            'HERRAMIENTAS DE ${module.name.toUpperCase()}',
            style: const TextStyle(
              color: GacsColors.gold,
              fontWeight: FontWeight.bold,
              fontSize: 19,
            ),
          ),
          const SizedBox(height: 18),
          ...module.tools.map(
            (tool) => Card(
              color: GacsColors.dark,
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                contentPadding: const EdgeInsets.all(15),
                leading: Icon(tool.icon,
                    color: GacsColors.gold, size: 30),
                title: Text(tool.name),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 5),
                  child: Text(tool.description),
                ),
                trailing: const Icon(Icons.chevron_right,
                    color: GacsColors.gold),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ToolScreen(
                      module: module,
                      tool: tool,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// PANTALLA DE HERRAMIENTAS
// ============================================================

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
    return Scaffold(
      appBar: AppBar(
        title: Text(tool.name,
            style: const TextStyle(color: GacsColors.gold)),
        backgroundColor: GacsColors.dark,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Icon(tool.icon, color: GacsColors.gold, size: 60),
          const SizedBox(height: 15),
          Text(
            tool.name,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: GacsColors.gold,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Módulo: ${module.name}',
            textAlign: TextAlign.center,
            style: const TextStyle(color: GacsColors.silver),
          ),
          const SizedBox(height: 25),
          Text(
            tool.description,
            textAlign: TextAlign.center,
            style: const TextStyle(color: GacsColors.white),
          ),
          const SizedBox(height: 25),
          ToolWorkspace(
            key: ValueKey('${module.name}_${tool.id}'),
            module: module,
            tool: tool,
          ),
        ],
      ),
    );
  }
}

// ============================================================
// ESPACIO DE TRABAJO
// ============================================================

class ToolWorkspace extends StatefulWidget {
  final GacsModule module;
  final GacsTool tool;

  const ToolWorkspace({
    super.key,
    required this.module,
    required this.tool,
  });

  @override
  State<ToolWorkspace> createState() => _ToolWorkspaceState();
}

class _ToolWorkspaceState extends State<ToolWorkspace> {
  final first = TextEditingController();
  final second = TextEditingController();
  final third = TextEditingController();
  final name = TextEditingController();
  final notes = TextEditingController();

  String result = '';
  String operation = '+';
  String conversion = 'Metros a centímetros';

  late Future<List<GacsRecord>> recordsFuture;

  @override
  void initState() {
    super.initState();
    refreshRecords();
  }

  void refreshRecords() {
    recordsFuture = GacsStore.getForTool(
      widget.module.name,
      widget.tool.name,
    );
  }

  @override
  void dispose() {
    first.dispose();
    second.dispose();
    third.dispose();
    name.dispose();
    notes.dispose();
    super.dispose();
  }

  double? number(TextEditingController controller) {
    return double.tryParse(
      controller.text.trim().replaceAll(',', '.'),
    );
  }

  void showResult(String value) {
    setState(() => result = value);
  }

  void calculateArea() {
    final a = number(first);
    final b = number(second);

    if (a == null || b == null || a <= 0 || b <= 0) {
      showResult('Introduce largo y ancho mayores que cero.');
      return;
    }

    showResult('Superficie: ${(a * b).toStringAsFixed(3)} m²');
  }

  void calculateVolume() {
    final a = number(first);
    final b = number(second);
    final c = number(third);

    if (a == null || b == null || c == null ||
        a <= 0 || b <= 0 || c <= 0) {
      showResult('Introduce tres dimensiones válidas en metros.');
      return;
    }

    showResult('Volumen: ${(a * b * c).toStringAsFixed(3)} m³');
  }

  void calculateBasic() {
    final a = number(first);
    final b = number(second);

    if (a == null || b == null) {
      showResult('Introduce dos números válidos.');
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
          showResult('No se puede dividir entre cero.');
          return;
        }
        answer = a / b;
        break;
      default:
        answer = a + b;
    }

    showResult('Resultado: ${answer.toStringAsFixed(3)}');
  }

  void convertUnits() {
    final value = number(first);

    if (value == null) {
      showResult('Introduce un número válido.');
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

    showResult('${converted.toStringAsFixed(3)} $unit');
  }

  Future<void> register() async {
    final projectName = name.text.trim();
    final details = notes.text.trim();

    if (projectName.isEmpty || details.isEmpty) {
      showResult('Completa el nombre y los datos del registro.');
      return;
    }

    try {
      final record = GacsRecord(
        id: const Uuid().v4(),
        module: widget.module.name,
        tool: widget.tool.name,
        name: projectName,
        details: details,
        createdAt: DateTime.now(),
      );

      await GacsStore.add(record);

      if (!mounted) return;

      name.clear();
      notes.clear();

      setState(() {
        result = 'Registro guardado en el dispositivo.';
        refreshRecords();
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Registro guardado correctamente.'),
        ),
      );
    } catch (e) {
      showResult('Error al guardar: $e');
    }
  }

  Future<void> deleteRecord(String id) async {
    try {
      await GacsStore.delete(id);

      if (!mounted) return;

      setState(refreshRecords);
    } catch (e) {
      showResult('Error eliminando registro: $e');
    }
  }

  Future<void> saveCalculation() async {
    if (result.isEmpty) {
      showResult('Primero realiza un cálculo.');
      return;
    }

    name.text = '${widget.tool.name} - ${DateTime.now()}';
    notes.text = result;

    await register();
  }

  @override
  Widget build(BuildContext context) {
    final id = widget.tool.id;

    if (id == 'areas') {
      return Column(
        children: [
          field(first, 'Largo en metros'),
          field(second, 'Ancho en metros'),
          actionButton('CALCULAR ÁREA', calculateArea),
          resultView(),
          saveButton(),
        ],
      );
    }

    if (id == 'estructura' ||
        id == 'hidraulica' ||
        id == 'modelado') {
      return Column(
        children: [
          field(first, 'Largo en metros'),
          field(second, 'Ancho en metros'),
          field(third, 'Altura o espesor en metros'),
          actionButton('CALCULAR VOLUMEN', calculateVolume),
          resultView(),
          saveButton(),
          const InfoPanel(
            text: 'Cálculo geométrico preliminar. No sustituye '
                'un diseño estructural ni una validación profesional.',
          ),
        ],
      );
    }

    if (id == 'calculadora') {
      return Column(
        children: [
          field(first, 'Primer número'),
          DropdownButtonFormField<String>(
            initialValue: operation,
            decoration: const InputDecoration(
              labelText: 'Operación',
              border: OutlineInputBorder(),
            ),
            items: const [
              DropdownMenuItem(value: '+', child: Text('Suma')),
              DropdownMenuItem(value: '-', child: Text('Resta')),
              DropdownMenuItem(value: '*', child: Text('Multiplicación')),
              DropdownMenuItem(value: '/', child: Text('División')),
            ],
            onChanged: (value) {
              if (value != null) {
                setState(() => operation = value);
              }
            },
          ),
          const SizedBox(height: 12),
          field(second, 'Segundo número'),
          actionButton('CALCULAR', calculateBasic),
          resultView(),
          saveButton(),
        ],
      );
    }

    if (id == 'unidades' || id == 'conversor') {
      return Column(
        children: [
          DropdownButtonFormField<String>(
            initialValue: conversion,
            decoration: const InputDecoration(
              labelText: 'Tipo de conversión',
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
              DropdownMenuItem(
                value: 'Pulgadas a centímetros',
                child: Text('Pulgadas a centímetros'),
              ),
              DropdownMenuItem(
                value: 'Centímetros a pulgadas',
                child: Text('Centímetros a pulgadas'),
              ),
            ],
            onChanged: (value) {
              if (value != null) {
                setState(() => conversion = value);
              }
            },
          ),
          const SizedBox(height: 12),
          field(first, 'Valor'),
          actionButton('CONVERTIR', convertUnits),
          resultView(),
          saveButton(),
        ],
      );
    }

    if (id.startsWith('ia_')) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const InfoPanel(
            text: 'Asistente GACS. Para recibir respuestas automáticas '
                'se necesita conectar un servicio de IA mediante '
                'un backend seguro.',
          ),
          field(notes, 'Escribe tu consulta técnica', lines: 5),
          actionButton('PREPARAR CONSULTA', () {
            if (notes.text.trim().isEmpty) {
              showResult('Escribe una consulta primero.');
            } else {
              showResult(
                'Consulta preparada. Todavía no existe conexión con IA.',
              );
            }
          }),
          resultView(),
        ],
      );
    }

    if (id == 'cad2d' || id == 'cad3d') {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Icon(Icons.draw, color: GacsColors.gold, size: 48),
          const InfoPanel(
            text: 'Acceso CAD registrado. El motor de dibujo y modelado '
                'original todavía debe integrarse.',
          ),
          field(name, 'Nombre del proyecto CAD'),
          field(notes, 'Descripción del proyecto', lines: 4),
          actionButton('GUARDAR PROYECTO CAD', register),
          resultView(),
          recordsView(),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text(
          'ESPACIO DE TRABAJO',
          style: TextStyle(
            color: GacsColors.gold,
            fontSize: 19,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 18),
        field(name, 'Nombre del proyecto o registro'),
        field(
          notes,
          'Datos, observaciones y especificaciones',
          lines: 5,
        ),
        actionButton('REGISTRAR INFORMACIÓN', register),
        resultView(),
        recordsView(),
      ],
    );
  }

  Widget recordsView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 22),
        const Text(
          'REGISTROS GUARDADOS EN EL DISPOSITIVO',
          style: TextStyle(
            color: GacsColors.gold,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 10),
        FutureBuilder<List<GacsRecord>>(
          future: recordsFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                child: CircularProgressIndicator(
                  color: GacsColors.gold,
                ),
              );
            }

            if (snapshot.hasError) {
              return const Text(
                'Error consultando los registros.',
                style: TextStyle(color: GacsColors.red),
              );
            }

            final records = snapshot.data ?? [];

            if (records.isEmpty) {
              return const Text(
                'Todavía no hay registros.',
                style: TextStyle(color: GacsColors.silver),
              );
            }

            return Column(
              children: records.map((record) {
                return Card(
                  color: GacsColors.dark,
                  child: ListTile(
                    leading: const Icon(
                      Icons.description,
                      color: GacsColors.gold,
                    ),
                    title: Text(record.name),
                    subtitle: Text(
                      '${record.details}\n'
                      '${record.createdAt.toLocal()}',
                    ),
                    isThreeLine: true,
                    trailing: IconButton(
                      icon: const Icon(
                        Icons.delete_outline,
                        color: GacsColors.red,
                      ),
                      onPressed: () => deleteRecord(record.id),
                    ),
                  ),
                );
              }).toList(),
            );
          },
        ),
      ],
    );
  }

  Widget saveButton() {
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: OutlinedButton.icon(
        onPressed: saveCalculation,
        icon: const Icon(Icons.save),
        label: const Text('GUARDAR RESULTADO'),
        style: OutlinedButton.styleFrom(
          foregroundColor: GacsColors.gold,
        ),
      ),
    );
  }

  Widget field(
    TextEditingController controller,
    String label, {
    int lines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 13),
      child: TextField(
        controller: controller,
        maxLines: lines,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: GacsColors.gold),
          filled: true,
          fillColor: GacsColors.dark,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  Widget actionButton(String label, VoidCallback action) {
    return SizedBox(
      width: double.infinity,
      child: FilledButton.icon(
        onPressed: action,
        icon: const Icon(Icons.check_circle_outline),
        label: Text(label),
        style: FilledButton.styleFrom(
          backgroundColor: GacsColors.gold,
          foregroundColor: Colors.black,
          padding: const EdgeInsets.all(16),
        ),
      ),
    );
  }

  Widget resultView() {
    if (result.isEmpty) {
      return const SizedBox.shrink();
    }

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 18),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: GacsColors.dark,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: GacsColors.gold),
      ),
      child: SelectableText(
        result,
        style: const TextStyle(
          color: GacsColors.gold,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

// ============================================================
// PANEL INFORMATIVO
// ============================================================

class InfoPanel extends StatelessWidget {
  final String text;

  const InfoPanel({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 18),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: GacsColors.dark,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: GacsColors.silver,
          height: 1.5,
        ),
      ),
    );
  }
}
