// PLANTILLA DE ESTUDIO: catalog_favorites_app/lib/features/favorites/application/get_favorites_use_case.dart
// Función: Define una operación concreta de favoritos y delega el trabajo al contrato del repositorio.
// Referencia para comparar: Ejemplos: book_app/lib/features/favorites/application/get_favorites_use_case.dart y toggle_favorite_use_case.dart.
// Qué adaptar: Agrega reglas de negocio aquí sin mezclar consultas SQL ni widgets.

import 'package:catalog_favorites_app/features/favorites/domain/favorite_repository.dart';

class GetFavoritesUseCase {
  final FavoriteRepository repository;

  const GetFavoritesUseCase({required this.repository});

  Future<List<int>> execute() => repository.getFavorites();
}
