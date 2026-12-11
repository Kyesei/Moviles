// PLANTILLA DE ESTUDIO: catalog_endpoint_app/lib/features/home/infrastructure/item_repository_impl.dart
// Función: Coordina fuentes de datos y convierte los objetos de infraestructura a modelos del dominio.
// Referencia para comparar: Ejemplos: superhero/lib/features/home/infrastructure/hero_repository_impl.dart y book_app/lib/features/home/infrastructure/book_repository_impl.dart.
// Qué adaptar: Actualiza aquí el mapeo de cada atributo que agregues al DTO, a la entidad local o al dominio.

import 'package:catalog_endpoint_app/features/home/domain/item.dart';
import 'package:catalog_endpoint_app/features/home/domain/item_repository.dart';
import 'package:catalog_endpoint_app/features/home/infrastructure/remote/item_api.dart';
import 'package:catalog_endpoint_app/features/home/infrastructure/remote/item_dto.dart';

class ItemRepositoryImpl implements ItemRepository {
  final ItemApi api;

  const ItemRepositoryImpl({required this.api});

  @override
  Future<List<Item>> getItems() async {
    final List<ItemDto> dtos = await api.getItems();

    return dtos
        .map(
          (dto) => Item(
            id: dto.id,
            name: dto.name,
            description: dto.description,
            image: dto.image,
          ),
        )
        .toList();
  }
}
