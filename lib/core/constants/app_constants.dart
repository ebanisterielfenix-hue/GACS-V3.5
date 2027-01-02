
import 'package:flutter/material.dart';

class AppConstants {
  AppConstants._();

  // Identidad de la aplicación
  static const String appName = 'GACS V3.5';
  static const String appVersion = '3.5.0';
  static const String welcomeMessage = 'Bienvenido a GACS V3.5';

  // Identidad visual
  static const Color primaryColor = Color(0xFFD4AF37);
  static const Color backgroundColor = Color(0xFF111111);
  static const Color surfaceColor = Color(0xFF1C1C1C);
  static const Color textColor = Color(0xFFFFFFFF);
  static const Color secondaryTextColor = Color(0xFFBDBDBD);
  static const Color errorColor = Color(0xFFE53935);

  // Valores numéricos compatibles con código anterior
  static const int primaryColorValue = 0xFFD4AF37;
  static const int backgroundColorValue = 0xFF111111;
  static const int surfaceColorValue = 0xFF1C1C1C;

  // Módulos principales
  static const String architecture = 'Arquitectura';
  static const String engineering = 'Ingeniería';
  static const String design3D = 'Diseño 3D';
  static const String multimedia = 'Multimedia';

  static const String budgets = 'Presupuestos';
  static const String cad = 'CAD';
  static const String construction = 'Construcción';

  // Configuración general
  static const double defaultPadding = 16.0;
  static const double defaultRadius = 12.0;
  static const double defaultSpacing = 10.0;

  static const String currencyNIO = 'NIO';
  static const String currencyUSD = 'USD';

  static const List<String> modules = [
    architecture,
    engineering,
    design3D,
    multimedia,
    budgets,
    cad,
    construction,
  ];
}
