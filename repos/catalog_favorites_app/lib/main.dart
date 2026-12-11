// PLANTILLA DE ESTUDIO: catalog_favorites_app/lib/main.dart
// Función: Es el punto de entrada de Flutter: registra dependencias e inicia la aplicación.
// Referencia para comparar: Ejemplos: superhero/lib/main.dart y book_app/lib/main.dart.
// Qué adaptar: Cambia la pantalla inicial o las configuraciones globales si lo requiere el flujo del caso.

import 'package:catalog_favorites_app/core/service_locator.dart';
import 'package:catalog_favorites_app/features/main/main_page.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  setupDependencies();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
      ),
      home: const MainPage(),
    );
  }
}
