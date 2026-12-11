// PLANTILLA DE ESTUDIO: catalog_onboarding_app/lib/core/theme.dart
// Función: Centraliza la configuración visual y los colores/estilos de Material.
// Referencia para comparar: Ejemplo: book_app/lib/core/theme.dart.
// Qué adaptar: Ajusta tipografías, colores y estilos sin colocar la lógica de negocio aquí.

import 'package:material_ui/material_ui.dart';

class AppTheme {
  static ThemeData light() {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
      inputDecorationTheme: const InputDecorationTheme(
        border: OutlineInputBorder(),
      ),
    );
  }
}
