
import 'dart:io';

void main() {
  print('================================');
  print('       GACS 3.5 DOCTOR');
  print('  ANALISIS Y SOLUCION DE FALLOS');
  print('================================');

  final requiredFiles = [
    'pubspec.yaml',
    'lib/main.dart',
    'lib/screens/home_screen.dart',
    'lib/screens/modules_screen.dart',
    'lib/screens/splash_screen.dart',
    'lib/architecture/architecture_screen.dart',
    'lib/engineering/engineering_screen.dart',
    'lib/design3d/design3d_screen.dart',
    'lib/multimedia/multimedia_screen.dart',
  ];

  var errors = 0;

  for (final path in requiredFiles) {
    if (File(path).existsSync()) {
      print('[OK] $path');
    } else {
      print('[ERROR] No existe: $path');
      errors++;
    }
  }

  final mainFile = File('lib/main.dart');

  if (mainFile.existsSync()) {
    final content = mainFile.readAsStringSync();

    if (content.contains("import 'screens/modules_screen.dart';")) {
      print('[OK] Import de ModulesScreen encontrado');
    } else {
      print('[ERROR] Revisar import de ModulesScreen en main.dart');
      errors++;
    }
  }

  print('================================');

  if (errors == 0) {
    print('DIAGNOSTICO: Archivos verificados.');
  } else {
    print('DIAGNOSTICO: $errors problemas encontrados.');
  }

  print('================================');
}
