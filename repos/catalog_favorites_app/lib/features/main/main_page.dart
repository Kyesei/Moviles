// PLANTILLA DE ESTUDIO: catalog_favorites_app/lib/features/main/main_page.dart
// Función: Construye la pantalla principal y organiza la navegación entre sus secciones.
// Referencia para comparar: Ejemplo: book_app/lib/features/main/main_page.dart.
// Qué adaptar: Cambia pestañas y páginas según los módulos requeridos por el caso.

import 'package:catalog_favorites_app/core/service_locator.dart';
import 'package:catalog_favorites_app/features/favorites/presentation/favorites_page.dart';
import 'package:catalog_favorites_app/features/home/presentation/home_page.dart';
import 'package:catalog_favorites_app/features/home/presentation/home_view_model.dart';
import 'package:material_ui/material_ui.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int selectedIndex = 0;
  final HomeViewModel viewModel = getIt<HomeViewModel>();

  @override
  void initState() {
    super.initState();
    viewModel.loadItems();
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      HomePage(viewModel: viewModel),
      FavoritesPage(viewModel: viewModel),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('AQUI NOMBRE DE LA APP')),
      body: SafeArea(child: pages[selectedIndex]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (value) => setState(() => selectedIndex = value),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Inicio'),
          NavigationDestination(icon: Icon(Icons.favorite_border), selectedIcon: Icon(Icons.favorite), label: 'Favoritos'),
        ],
      ),
    );
  }
}
