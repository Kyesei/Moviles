// PLANTILLA DE ESTUDIO: catalog_onboarding_app/lib/features/main/main_page.dart
// Función: Construye la pantalla principal y organiza la navegación entre sus secciones.
// Referencia para comparar: Ejemplo: book_app/lib/features/main/main_page.dart.
// Qué adaptar: Cambia pestañas y páginas según los módulos requeridos por el caso.

import 'package:material_ui/material_ui.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int selectedIndex = 0;

  // REEMPLAZAR estas vistas de ejemplo por las pantallas del enunciado.
  final List<Widget> pages = const [
    Center(child: Text('AQUI VA EL HOME DE LA APLICACION')),
    Center(child: Text('AQUI VA OTRA SECCION SI EL ENUNCIADO LA PIDE')),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AQUI NOMBRE DE LA APP')),
      body: SafeArea(child: pages[selectedIndex]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (value) => setState(() => selectedIndex = value),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Inicio'),
          NavigationDestination(icon: Icon(Icons.grid_view_outlined), selectedIcon: Icon(Icons.grid_view), label: 'Sección'),
        ],
      ),
    );
  }
}
