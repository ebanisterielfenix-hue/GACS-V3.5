
import 'package:material_ui/material_ui.dart';
class EngineeringModule extends StatelessWidget {
  const EngineeringModule({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF101010),
      appBar: AppBar(
        title: const Text('Ingeniería'),
        backgroundColor: const Color(0xFF1A1A1A),
        foregroundColor: const Color(0xFFFFD4AF37),
      ),
      body: const Center(
        child: Text(
          'Módulo de Ingeniería GACS V3.5',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Color(0xFFFFD4AF37),
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
