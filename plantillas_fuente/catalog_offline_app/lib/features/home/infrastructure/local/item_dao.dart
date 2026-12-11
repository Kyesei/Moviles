// PLANTILLA DE ESTUDIO: catalog_offline_app/lib/features/home/infrastructure/local/item_dao.dart
// Función: Agrupa las operaciones de lectura, inserción y eliminación que se realizan directamente sobre SQLite.
// Referencia para comparar: Ejemplos: superhero/lib/features/home/infrastructure/local/hero_dao.dart y book_app/lib/features/favorites/infrastructure/favorite_dao.dart.
// Qué adaptar: Adapta nombres de tablas/columnas y consultas cuando cambie la información que debe persistirse.

import 'package:catalog_offline_app/core/app_database.dart';
import 'package:catalog_offline_app/features/home/infrastructure/local/item_entity.dart';
import 'package:sqflite/sqflite.dart';

class ItemDao {
  final AppDatabase appDatabase;

  const ItemDao({required this.appDatabase});

  Future<List<ItemEntity>> getAll() async {
    final Database database = await appDatabase.database;
    final List<Map<String, dynamic>> maps = await database.query('items');
    return maps.map(ItemEntity.fromMap).toList();
  }

  Future<void> insertAll(List<ItemEntity> entities) async {
    final Database database = await appDatabase.database;
    final Batch batch = database.batch();
    for (final entity in entities) {
      batch.insert(
        'items',
        entity.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }
    await batch.commit(noResult: true);
  }

  Future<bool> isEmpty() async {
    final List<ItemEntity> entities = await getAll();
    return entities.isEmpty;
  }
}
