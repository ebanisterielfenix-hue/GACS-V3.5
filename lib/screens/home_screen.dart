
import '../modules/multimedia/multimedia_module.dart';
import '../modules/multimedia/multimedia_module.dart';
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const Color gold = Color(0xFFD4AF37);
  static const Color background = Color(0xFF101010);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Image.asset(
                'assets/imagen/file_000000001e2481f5be59c523ea8fd147.webp',
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(
                    Icons.image_not_supported,
                    color: gold,
                    size: 70,
                  );
                },
              ),
              const SizedBox(height: 20),
              const Text(
                'GACS V3.5',
                style: TextStyle(
                  color: gold,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Text(
                'GLOBAL ARCHITECTURE & CONSTRUCTION SYSTEM',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 30),
              _module(Icons.architecture, 'Diseño Arquitectónico'),
              _module(Icons.engineering, 'Ingeniería'),
              _module(Icons.movie_creation, 'Edición Multimedia'),
              _module(Icons.folder_special, 'Proyectos'),
              _module(Icons.view_in_ar, 'Modelado 3D'),
              _module(lcons.design_services, 'Diseno CAD 2D+3D'),
            ], 
          ),
        ),
      ),
    );
  }

  Widget _module(IconData icon, String name) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF202020),
        border: Border.all(color: gold, width: 1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: gold, size: 30),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              name,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const Icon(
            Icons.arrow_forward_ios,
            color: gold,
            size: 16,
          ),
        ],
      ),
    );
  }
}
