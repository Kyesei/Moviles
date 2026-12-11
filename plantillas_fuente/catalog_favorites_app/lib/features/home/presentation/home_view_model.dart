// PLANTILLA DE ESTUDIO: catalog_favorites_app/lib/features/home/presentation/home_view_model.dart
// Función: Conserva el estado que observa la interfaz: elementos, carga, errores y, cuando corresponde, favoritos.
// Referencia para comparar: Ejemplos: superhero/lib/features/home/presentation/home_view_model.dart y book_app/lib/features/home/presentation/home_view_model.dart.
// Qué adaptar: Modifica las acciones/estados cuando el enunciado pida búsqueda, filtros, detalle o sincronización.

import 'package:catalog_favorites_app/features/favorites/application/get_favorites_use_case.dart';
import 'package:catalog_favorites_app/features/favorites/application/toggle_favorite_use_case.dart';
import 'package:catalog_favorites_app/features/home/application/get_items_use_case.dart';
import 'package:catalog_favorites_app/features/home/domain/item.dart';
import 'package:material_ui/material_ui.dart';

class HomeViewModel extends ChangeNotifier {
  final GetItemsUseCase getItems;
  final GetFavoritesUseCase getFavorites;
  final ToggleFavoriteUseCase toggleFavorite;

  HomeViewModel({
    required this.getItems,
    required this.getFavorites,
    required this.toggleFavorite,
  });

  List<Item> items = [];
  List<int> favoriteIds = [];
  bool isLoading = false;
  String? errorMessage;

  List<Item> get favorites =>
      items.where((item) => isFavorite(item.id)).toList();

  Future<void> loadItems() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();
    try {
      items = await getItems.execute();
      favoriteIds = await getFavorites.execute();
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  bool isFavorite(int id) => favoriteIds.contains(id);

  Future<void> toggleFavoriteItem(int id) async {
    await toggleFavorite.execute(id);
    favoriteIds = await getFavorites.execute();
    notifyListeners();
  }
}
