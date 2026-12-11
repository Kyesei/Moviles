// PLANTILLA DE ESTUDIO: catalog_favorites_app/lib/features/favorites/presentation/favorites_page.dart
// Función: Dibuja la lista de favoritos y conecta sus acciones con el estado del catálogo.
// Referencia para comparar: Ejemplo: book_app/lib/features/favorites/presentation/favorites_page.dart.
// Qué adaptar: Adapta los campos visibles, estados vacíos, acciones de quitar favorito y navegación al detalle.

import 'package:catalog_favorites_app/features/home/presentation/home_view_model.dart';
import 'package:catalog_favorites_app/features/home/presentation/item_card.dart';
import 'package:catalog_favorites_app/features/home/presentation/item_detail_page.dart';
import 'package:material_ui/material_ui.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key, required this.viewModel});

  final HomeViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, child) {
        if (viewModel.favorites.isEmpty) {
          return const Center(child: Text('Todavía no tienes favoritos'));
        }
        return ListView.builder(
          itemCount: viewModel.favorites.length,
          itemBuilder: (context, index) {
            final item = viewModel.favorites[index];
            return ItemCard(
              item: item,
              isFavorite: true,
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
