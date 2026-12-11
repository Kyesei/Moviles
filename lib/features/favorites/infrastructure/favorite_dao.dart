// PLANTILLA DE ESTUDIO: catalog_favorites_app/lib/features/favorites/infrastructure/favorite_dao.dart
// Función: Agrupa las operaciones de lectura, inserción y eliminación que se realizan directamente sobre SQLite.
// Referencia para comparar: Ejemplos: superhero/lib/features/home/infrastructure/local/hero_dao.dart y book_app/lib/features/favorites/infrastructure/favorite_dao.dart.
// Qué adaptar: Adapta nombres de tablas/columnas y consultas cuando cambie la información que debe persistirse.

import 'package:catalog_favorites_app/core/app_database.dart';
import 'package:sqflite/sqflite.dart';

class FavoriteDao {
  final AppDatabase appDatabase;

  const FavoriteDao({required this.appDatabase});

  Future<List<int>> getFavorites() async {
    final Database database = await appDatabase.database;
    final List<Map<String, dynamic>> maps = await database.query('favorites');
    return maps.map((map) => map['id'] as int).toList();
  }

  Future<void> addFavorite(int id) async {
    final Database database = await appDatabase.database;
    // replace evita error si el usuario marca dos veces el mismo elemento.
    await database.insert(
      'favorites',
      {'id': id},
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> removeFavorite(int id) async {
    final Database database = await appDatabase.database;
    await database.delete('favorites', where: 'id = ?', whereArgs: [id]);
  }
}
