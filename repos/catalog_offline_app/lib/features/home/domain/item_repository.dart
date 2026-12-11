// PLANTILLA DE ESTUDIO: catalog_offline_app/lib/features/home/domain/item_repository.dart
// Función: Declara el contrato de acceso a los datos que necesita la capa de aplicación.
// Referencia para comparar: Ejemplos: superhero/lib/features/home/domain/hero_repository.dart y book_app/lib/features/home/domain/book_repository.dart.
// Qué adaptar: Actualiza la firma cuando una operación deba recibir parámetros o devolver otro resultado.

import 'package:catalog_offline_app/features/home/domain/item.dart';

abstract class ItemRepository {
  // Obtiene datos locales si existen; si no, descarga y guarda todos.
  Future<List<Item>> getItems();
}
