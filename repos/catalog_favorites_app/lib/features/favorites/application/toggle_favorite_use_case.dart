// PLANTILLA DE ESTUDIO: catalog_favorites_app/lib/features/favorites/application/toggle_favorite_use_case.dart
// Función: Define una operación concreta de favoritos y delega el trabajo al contrato del repositorio.
// Referencia para comparar: Ejemplos: book_app/lib/features/favorites/application/get_favorites_use_case.dart y toggle_favorite_use_case.dart.
// Qué adaptar: Agrega reglas de negocio aquí sin mezclar consultas SQL ni widgets.

import 'package:catalog_favorites_app/features/favorites/domain/favorite_repository.dart';

class ToggleFavoriteUseCase {
  final FavoriteRepository repository;

  const ToggleFavoriteUseCase({required this.repository});

  Future<void> execute(int id) async {
    final List<int> favoriteIds = await repository.getFavorites();
    if (favoriteIds.contains(id)) {
      await repository.removeFavorite(id);
    } else {
      await repository.addFavorite(id);
    }
  }
}
