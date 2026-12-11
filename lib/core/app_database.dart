// PLANTILLA DE ESTUDIO: catalog_offline_app/lib/core/app_database.dart
// Función: Abre la base de datos SQLite y declara la estructura de las tablas locales.
// Referencia para comparar: Ejemplos: superhero/lib/core/app_database.dart y book_app/lib/core/app_database.dart.
// Qué adaptar: Mantén las columnas sincronizadas con las entidades; usa onUpgrade si cambia el esquema de una base ya creada.

import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class AppDatabase {
  Future<Database>? _database;

  Future<Database> get database => _database ??= _openDatabase();

  Future<Database> _openDatabase() async {
    // CAMBIAR nombre del archivo si el caso usa una entidad concreta.
    final path = join(await getDatabasesPath(), 'catalog_offline.db');
    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        // CAMBIAR columnas según los atributos del JSON/enunciado.
        await db.execute(
          'CREATE TABLE items (id INTEGER PRIMARY KEY, name TEXT, description TEXT, image TEXT)',
        );
      },
    );
  }
}
