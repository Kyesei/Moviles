// PLANTILLA DE ESTUDIO: catalog_favorites_app/lib/features/home/infrastructure/remote/item_dto.dart
// Función: Traduce el mapa JSON recibido desde el backend a propiedades Dart tipadas.
// Referencia para comparar: Ejemplos: superhero/lib/features/home/infrastructure/remote/hero_dto.dart y book_app/lib/features/home/infrastructure/remote/book_dto.dart.
// Qué adaptar: Compara cada clave json[...] y su tipo con el Response body real; agrega campos anidados cuando el caso los necesite.

class ItemDto {
  // CAMBIAR nombres de campo y tipos según la respuesta real del backend.
  final int id;
  final String name;
  final String description;
  final String image;

  const ItemDto({
    required this.id,
    required this.name,
    required this.description,
    required this.image,
  });

  factory ItemDto.fromJson(Map<String, dynamic> json) {
    return ItemDto(
      id: int.tryParse(json['id'].toString()) ?? 0,
      name: (json['name'] ?? '').toString(),
      description: (json['description'] ?? '').toString(),
      image: (json['image'] ?? '').toString(),
    );
  }
}
