import 'dart:io';

void main() {
  const requiredFiles = <String>[
    'pubspec.yaml',
    'lib/main.dart',
    'lib/screens/home_screen.dart',
    'lib/screens/splash_screen.dart',
    'lib/screens/coming_soon_screen.dart',
    'lib/modules/modules_screen.dart',
    'lib/architecture/architecture_screen.dart',
    'lib/engineering/engineering_screen.dart',
    'lib/design3d/design3d_screen.dart',
    'lib/multimedia/multimedia_screen.dart',
    'test/widget_test.dart',
    '.github/workflows/dart.yml',
    'assets/imagen/gacs_loco.png',
  ];

  var failures = 0;
  stdout.writeln('GACS 3.5 | DOCTOR - DIAGNOSTICO');

  for (final path in requiredFiles) {
    if (File(path).existsSync()) {
      stdout.writeln('[OK] $path');
    } else {
      stdout.writeln('[FALTA] $path');
      failures++;
    }
  }

  if (File('main.dart').existsSync()) {
    stdout.writeln('[ERROR] Existe un main.dart duplicado en la raiz.');
    failures++;
  } else {
    stdout.writeln('[OK] Punto de entrada unico en lib/main.dart');
  }

  final pubspec = File('pubspec.yaml');
  if (pubspec.existsSync()) {
    final source = pubspec.readAsStringSync();
    if (source.contains('name: gacs')) {
      stdout.writeln('[OK] Identificador del paquete: gacs');
    } else {
      stdout.writeln('[ERROR] El nombre del paquete debe ser gacs.');
      failures++;
    }
  }

  stdout.writeln('--------------------------------');
  stdout.writeln(failures == 0
      ? 'DIAGNOSTICO: estructura basica correcta.'
      : 'DIAGNOSTICO: $failures problema(s) encontrado(s).');
  exitCode = failures == 0 ? 0 : 1;
}
