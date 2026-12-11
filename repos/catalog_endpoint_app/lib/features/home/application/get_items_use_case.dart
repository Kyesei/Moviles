// PLANTILLA DE ESTUDIO: catalog_endpoint_app/lib/features/home/application/get_items_use_case.dart
// Función: Representa un caso de uso de la aplicación y llama al contrato del repositorio.
// Referencia para comparar: Ejemplos: superhero/lib/features/home/application/search_heroes_use_case.dart y book_app/lib/features/home/application/get_books_use_case.dart.
// Qué adaptar: Coloca aquí la coordinación propia de la operación, no la presentación ni el código HTTP.

import 'package:catalog_endpoint_app/features/home/domain/item.dart';
import 'package:catalog_endpoint_app/features/home/domain/item_repository.dart';

class GetItemsUseCase {
  final ItemRepository repository;

  const GetItemsUseCase({required this.repository});

  Future<List<Item>> execute() async {
    return repository.getItems();
  }
}
