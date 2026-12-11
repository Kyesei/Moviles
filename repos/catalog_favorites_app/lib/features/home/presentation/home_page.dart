// PLANTILLA DE ESTUDIO: catalog_favorites_app/lib/features/home/presentation/home_page.dart
// Función: Construye la pantalla de catálogo, observa el ViewModel y decide qué mostrar en carga, error, vacío y éxito.
// Referencia para comparar: Ejemplos: superhero/lib/features/home/presentation/home_page.dart y book_app/lib/features/home/presentation/home_page.dart.
// Qué adaptar: Adapta la disposición de widgets y los atributos visibles al enunciado.

import 'package:catalog_favorites_app/features/home/presentation/home_view_model.dart';
import 'package:catalog_favorites_app/features/home/presentation/item_card.dart';
import 'package:catalog_favorites_app/features/home/presentation/item_detail_page.dart';
import 'package:material_ui/material_ui.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.viewModel});

  final HomeViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, child) {
        if (viewModel.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (viewModel.errorMessage != null) {
          return Center(child: Text(viewModel.errorMessage!));
        }
        return ListView.builder(
          itemCount: viewModel.items.length,
          itemBuilder: (context, index) {
            final item = viewModel.items[index];
            return ItemCard(
              item: item,
              isFavorite: viewModel.isFavorite(item.id),
              onToggleFavorite: () => viewModel.toggleFavoriteItem(item.id),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ItemDetailPage(item: item)),
              ),
            );
          },
        );
      },
    );
  }
}
