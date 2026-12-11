// PLANTILLA DE ESTUDIO: catalog_offline_app/lib/features/home/infrastructure/item_repository_impl.dart
// Función: Coordina fuentes de datos y convierte los objetos de infraestructura a modelos del dominio.
// Referencia para comparar: Ejemplos: superhero/lib/features/home/infrastructure/hero_repository_impl.dart y book_app/lib/features/home/infrastructure/book_repository_impl.dart.
// Qué adaptar: Actualiza aquí el mapeo de cada atributo que agregues al DTO, a la entidad local o al dominio.

import 'package:catalog_offline_app/features/home/domain/item.dart';
import 'package:catalog_offline_app/features/home/domain/item_repository.dart';
import 'package:catalog_offline_app/features/home/infrastructure/local/item_dao.dart';
import 'package:catalog_offline_app/features/home/infrastructure/local/item_entity.dart';
import 'package:catalog_offline_app/features/home/infrastructure/remote/item_api.dart';
import 'package:catalog_offline_app/features/home/infrastructure/remote/item_dto.dart';

class ItemRepositoryImpl implements ItemRepository {
  final ItemApi api;
  final ItemDao dao;

  const ItemRepositoryImpl({required this.api, required this.dao});

  @override
  Future<List<Item>> getItems() async {
    // 1. Primero revisa SQLite.
    final List<ItemEntity> localEntities = await dao.getAll();

    // 2. Si ya existen datos, trabaja con ellos sin llamar al backend.
    if (localEntities.isNotEmpty) {
      return localEntities.map(_toDomain).toList();
    }

    // 3. Si la base está vacía (primera ejecución), descarga TODAS las entidades.
    // Si no hay Internet en la primera ejecución, la llamada lanzará un error.
    final List<ItemDto> dtos = await api.getAllItems();

    // 4. Convierte DTO a Entity y guarda el conjunto completo.
    final List<ItemEntity> entities = dtos
        .map(
          (dto) => ItemEntity(
            id: dto.id,
            name: dto.name,
            description: dto.description,
            image: dto.image,
          ),
        )
        .toList();

    await dao.insertAll(entities);

    // 5. Lee desde SQLite para mostrar el mismo origen de datos local.
    final List<ItemEntity> savedEntities = await dao.getAll();
    return savedEntities.map(_toDomain).toList();
  }

  Item _toDomain(ItemEntity entity) => Item(
        id: entity.id,
        name: entity.name,
        description: entity.description,
        image: entity.image,
      );
}
