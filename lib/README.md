# GACS V3.5

## Global Architecture & Construction System

GACS es una aplicación modular en Flutter orientada a arquitectura, ingeniería civil, construcción, diseño 3D y multimedia.

## Plataformas objetivo

- Android (prioridad de compilación actual).
- Windows (plataforma objetivo; requiere una fase de configuración y validación propia).

## Módulos presentes

1. Arquitectura.
2. Ingeniería civil.
3. Diseño y modelado 3D.
4. Multimedia.
5. Construcción (pantalla base reservada).
6. Herramientas técnicas (pantalla base reservada).

**Importante:** las pantallas de los módulos principales son interfaces iniciales. No se debe interpretar que ya contienen herramientas completas de CAD, cálculo estructural, renderizado o edición multimedia.

## Estructura

- `lib/main.dart`: único punto de entrada de Flutter.
- `lib/screens/`: bienvenida, inicio y pantallas base compartidas.
- `lib/architecture/`, `lib/engineering/`, `lib/design3d/`, `lib/multimedia/`: módulos principales.
- `lib/modules/`: centro de módulos.
- `test/`: pruebas de navegación.
- `doctor/`: comprobación básica de estructura.
- `.github/workflows/`: análisis, pruebas y compilación Android.

## Validación

Ejecutar desde la raíz del proyecto:

```bash
flutter pub get
dart doctor/doctor.dart
flutter analyze
flutter test
flutter build apk --release
```

El APK se genera en `build/app/outputs/flutter-apk/app-release.apk`.

## Requisitos de versión

- Flutter estable.
- Dart SDK `>=3.3.0 <4.0.0`.
- Java 17 para la compilación Android en CI.

## Estado de restauración

Esta restauración conserva los módulos y recursos del ZIP de entrada, elimina el punto de entrada duplicado de la raíz, registra rutas para todos los módulos del menú y añade pruebas de navegación. La compilación real debe confirmarse ejecutando el flujo de GitHub Actions; no se declara compilación aprobada hasta que ese flujo termine correctamente.
