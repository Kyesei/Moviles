// PLANTILLA DE ESTUDIO: catalog_favorites_app/lib/features/favorites/infrastructure/favorite_repository_impl.dart
// Función: Forma parte de la estructura de presentación o configuración del proyecto.
// Referencia para comparar: Consulta el README de esta plantilla y el archivo equivalente indicado en la tabla de referencias.
// Qué adaptar: Adapta esta pieza solo si cambian las operaciones o pantallas solicitadas en el enunciado.

import 'package:catalog_favorites_app/features/favorites/domain/favorite_repository.dart';
import 'package:catalog_favorites_app/features/favorites/infrastructure/favorite_dao.dart';

class FavoriteRepositoryImpl implements FavoriteRepository {
  final FavoriteDao dao;

  const FavoriteRepositoryImpl({required this.dao});

  @override
  Future<List<int>> getFavorites() => dao.getFavorites();

  @override
  Future<void> addFavorite(int id) => dao.addFavorite(id);

  @override
  Future<void> removeFavorite(int id) => dao.removeFavorite(id);
}
