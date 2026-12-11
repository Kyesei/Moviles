// PLANTILLA DE ESTUDIO: catalog_offline_app/lib/features/home/presentation/home_page.dart
// Función: Construye la pantalla de catálogo, observa el ViewModel y decide qué mostrar en carga, error, vacío y éxito.
// Referencia para comparar: Ejemplos: superhero/lib/features/home/presentation/home_page.dart y book_app/lib/features/home/presentation/home_page.dart.
// Qué adaptar: Adapta la disposición de widgets y los atributos visibles al enunciado.

import 'package:catalog_offline_app/features/home/presentation/home_view_model.dart';
import 'package:catalog_offline_app/features/home/presentation/item_card.dart';
import 'package:material_ui/material_ui.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.viewModel});

  final HomeViewModel viewModel;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    widget.viewModel.loadItems();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AQUI NOMBRE DE LA APP')),
      body: ListenableBuilder(
        listenable: widget.viewModel,
        builder: (context, child) {
          if (widget.viewModel.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (widget.viewModel.errorMessage != null) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(widget.viewModel.errorMessage!, textAlign: TextAlign.center),
                    const SizedBox(height: 12),
                    const Text('Conéctate a Internet para descargar el contenido por primera vez.'),
                    const SizedBox(height: 12),
                    FilledButton(onPressed: widget.viewModel.loadItems, child: const Text('Reintentar')),
                  ],
                ),
              ),
            );
          }
          if (widget.viewModel.items.isEmpty) {
            return const Center(child: Text('No hay contenido almacenado'));
          }
          return RefreshIndicator(
            // En esta versión, refrescar vuelve a consultar el repositorio;
            // como ya hay filas, el repositorio prioriza SQLite.
            onRefresh: widget.viewModel.loadItems,
            child: ListView.builder(
              itemCount: widget.viewModel.items.length,
              itemBuilder: (context, index) => ItemCard(item: widget.viewModel.items[index]),
            ),
          );
        },
      ),
    );
  }
}
