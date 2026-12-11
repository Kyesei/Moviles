// PLANTILLA DE ESTUDIO: catalog_favorites_app/lib/features/favorites/domain/favorite_repository.dart
// Función: Declara el contrato que debe cumplir la persistencia de favoritos.
// Referencia para comparar: Ejemplo: book_app/lib/features/favorites/domain/favorite_repository.dart.
// Qué adaptar: Define las operaciones que la aplicación necesita y actualiza su implementación si agregas métodos.

abstract class FavoriteRepository {
  Future<List<int>> getFavorites();
  Future<void> addFavorite(int id);
  Future<void> removeFavorite(int id);
}
