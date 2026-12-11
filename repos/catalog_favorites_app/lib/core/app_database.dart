// PLANTILLA DE ESTUDIO: catalog_favorites_app/lib/core/app_database.dart
// Función: Abre la base de datos SQLite y declara la estructura de las tablas locales.
// Referencia para comparar: Ejemplos: superhero/lib/core/app_database.dart y book_app/lib/core/app_database.dart.
// Qué adaptar: Mantén las columnas sincronizadas con las entidades; usa onUpgrade si cambia el esquema de una base ya creada.

import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class AppDatabase {
  Future<Database>? _database;

  Future<Database> get database => _database ??= _openDatabase();

  Future<Database> _openDatabase() async {
    // CAMBIAR: nombre del archivo si deseas identificar la base de datos.
    final path = join(await getDatabasesPath(), 'catalog_favorites.db');

    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        // Esta plantilla guarda IDs, igual que el ejemplo Book App.
        // Si necesitas que los favoritos se vean sin Internet, guarda también
        // los campos completos del elemento en esta tabla.
        await db.execute('CREATE TABLE favorites (id INTEGER PRIMARY KEY)');
      },
    );
  }
}
