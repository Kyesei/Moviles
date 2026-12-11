// PLANTILLA DE ESTUDIO: catalog_endpoint_app/lib/features/home/presentation/home_view_model.dart
// Función: Conserva el estado que observa la interfaz: elementos, carga, errores y, cuando corresponde, favoritos.
// Referencia para comparar: Ejemplos: superhero/lib/features/home/presentation/home_view_model.dart y book_app/lib/features/home/presentation/home_view_model.dart.
// Qué adaptar: Modifica las acciones/estados cuando el enunciado pida búsqueda, filtros, detalle o sincronización.

import 'package:catalog_endpoint_app/features/home/application/get_items_use_case.dart';
import 'package:catalog_endpoint_app/features/home/domain/item.dart';
import 'package:material_ui/material_ui.dart';

class HomeViewModel extends ChangeNotifier {
  final GetItemsUseCase getItems;

  HomeViewModel({required this.getItems});

  List<Item> items = [];
  bool isLoading = false;
  String? errorMessage;

  Future<void> loadItems() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      items = await getItems.execute();
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
