// PLANTILLA DE ESTUDIO: catalog_offline_app/lib/features/home/infrastructure/local/item_entity.dart
// Función: Representa la fila que se guarda en SQLite y convierte datos entre el modelo Dart y un Map.
// Referencia para comparar: Ejemplo: superhero/lib/features/home/infrastructure/local/hero_entity.dart.
// Qué adaptar: Mantén sus campos, fromMap, toMap y las columnas de app_database.dart sincronizados.

class ItemEntity {
  // Esta clase representa la fila guardada en SQLite.
  // Mantén estos campos sincronizados con app_database.dart.
  final int id;
  final String name;
  final String description;
  final String image;

  const ItemEntity({
    required this.id,
    required this.name,
    required this.description,
    required this.image,
  });

  factory ItemEntity.fromMap(Map<String, dynamic> map) {
    return ItemEntity(
      id: map['id'] as int,
      name: (map['name'] ?? '').toString(),
      description: (map['description'] ?? '').toString(),
      image: (map['image'] ?? '').toString(),
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'description': description,
        'image': image,
      };
}
