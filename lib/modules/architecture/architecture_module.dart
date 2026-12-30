
import 'package:flutter/material.dart';

const Color gacsBackground = Color(0xFF101010);
const Color gacsCard = Color(0xFF1A1A1A);
const Color gacsGold = Color(0xFFFFD700);

class ArchitectureModule extends StatelessWidget {
  const ArchitectureModule({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: gacsBackground,
      appBar: AppBar(
        title: const Text('Arquitectura'),
        backgroundColor: gacsCard,
        foregroundColor: gacsGold,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'CENTRO DE DISEÑO ARQUITECTÓNICO',
            style: TextStyle(
              color: gacsGold,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Herramientas de diseño, planificación y cálculo.',
            style: TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 25),

          _toolCard(
            context,
            Icons.architecture,
            'Proyectos arquitectónicos',
            'Crear y organizar proyectos.',
            'proyectos',
          ),
          _toolCard(
            context,
            Icons.calculate,
            'Calculadora de áreas',
            'Calcular superficies y dimensiones.',
            'areas',
          ),
          _toolCard(
            context,
            Icons.meeting_room,
            'Diseño de espacios',
            'Organizar habitaciones y ambientes.',
            'espacios',
          ),
          _toolCard(
            context,
            Icons.door_front_door,
            'Puertas y ventanas',
            'Consultar medidas y dimensiones.',
            'aberturas',
          ),
          _toolCard(
            context,
            Icons.assignment,
            'Ficha técnica',
            'Registrar datos y observaciones.',
            'ficha',
          ),
        ],
      ),
    );
  }

  Widget _toolCard(
    BuildContext context,
    IconData icon,
    String title,
    String description,
    String type,
  ) {
    return Card(
      color: gacsCard,
      margin: const EdgeInsets.only(bottom: 15),
      shape: RoundedRectangleBorder(
        side: BorderSide(color: gacsGold.withValues(alpha: 0.6)),
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: Icon(icon, color: gacsGold, size: 32),
        title: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(
          description,
          style: const TextStyle(color: Colors.white70),
        ),
        trailing: const Icon(Icons.arrow_forward, color: gacsGold),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ArchitectureToolPage(
                title: title,
                type: type,
              ),
            ),
          );
        },
      ),
    );
  }
}

class ArchitectureToolPage extends StatefulWidget {
  final String title;
  final String type;

  const ArchitectureToolPage({
    super.key,
    required this.title,
    required this.type,
  });

  @override
  State<ArchitectureToolPage> createState() =>
      _ArchitectureToolPageState();
}

class _ArchitectureToolPageState extends State<ArchitectureToolPage> {
  final TextEditingController lengthController =
      TextEditingController();

  final TextEditingController widthController =
      TextEditingController();

  final TextEditingController notesController =
      TextEditingController();

  double? area;

  @override
  void dispose() {
    lengthController.dispose();
    widthController.dispose();
    notesController.dispose();
    super.dispose();
  }

  void calculateArea() {
    final length = double.tryParse(
      lengthController.text.replaceAll(',', '.'),
    );

    final width = double.tryParse(
      widthController.text.replaceAll(',', '.'),
    );

    if (length == null || width == null ||
        length <= 0 || width <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Introduce dimensiones válidas en metros.'),
        ),
      );
      return;
    }

    setState(() {
      area = length * width;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: gacsBackground,
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: gacsCard,
        foregroundColor: gacsGold,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          if (widget.type == 'areas') ...[
            const Text(
              'CÁLCULO DE SUPERFICIE',
              style: TextStyle(
                color: gacsGold,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            _numberField(
              lengthController,
              'Largo en metros',
            ),
            _numberField(
              widthController,
              'Ancho en metros',
            ),
            const SizedBox(height: 15),
            ElevatedButton.icon(
              onPressed: calculateArea,
              icon: const Icon(Icons.calculate),
              label: const Text('CALCULAR ÁREA'),
              style: ElevatedButton.styleFrom(
                backgroundColor: gacsGold,
                foregroundColor: Colors.black,
                padding: const EdgeInsets.all(15),
              ),
            ),
            if (area != null) ...[
              const SizedBox(height: 25),
              Text(
                'SUPERFICIE: ${area!.toStringAsFixed(2)} m²',
                style: const TextStyle(
                  color: gacsGold,
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ] else ...[
            Text(
              widget.title,
              style: const TextStyle(
                color: gacsGold,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),
            Text(
              _description(),
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'OBSERVACIONES DEL PROYECTO',
              style: TextStyle(
                color: gacsGold,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: notesController,
              maxLines: 6,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Escribe aquí los datos del proyecto...',
                hintStyle: const TextStyle(color: Colors.white54),
                filled: true,
                fillColor: gacsCard,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _numberField(
    TextEditingController controller,
    String label,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextField(
        controller: controller,
        keyboardType: const TextInputType.numberWithOptions(
          decimal: true,
        ),
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: gacsGold),
          filled: true,
          fillColor: gacsCard,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  String _description() {
    switch (widget.type) {
      case 'proyectos':
        return 'Espacio para organizar proyectos arquitectónicos.';
      case 'espacios':
        return 'Herramienta para planificar ambientes y distribuciones.';
      case 'aberturas':
        return 'Área para registrar dimensiones de puertas y ventanas.';
      case 'ficha':
        return 'Registro de información técnica y observaciones.';
      default:
        return 'Herramienta de arquitectura GACS V3.5.';
    }
  }
}
