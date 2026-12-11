// PLANTILLA DE ESTUDIO: catalog_endpoint_app/lib/features/home/infrastructure/remote/item_dto.dart
// Función: Traduce el mapa JSON recibido desde el backend a propiedades Dart tipadas.
// Referencia para comparar: Ejemplos: superhero/lib/features/home/infrastructure/remote/hero_dto.dart y book_app/lib/features/home/infrastructure/remote/book_dto.dart.
// Qué adaptar: Compara cada clave json[...] y su tipo con el Response body real; agrega campos anidados cuando el caso los necesite.

class ItemDto {
  // Estos campos son un MODELO DE EJEMPLO. Debes compararlos con Swagger.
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
    // CAMBIAR las claves entre corchetes por los nombres EXACTOS del JSON.
    // toString() permite recibir id numérico o texto; revisa si el caso requiere otro tipo.
    return ItemDto(
      id: int.tryParse(json['id'].toString()) ?? 0,
      name: (json['name'] ?? '').toString(),
      description: (json['description'] ?? '').toString(),
      image: (json['image'] ?? '').toString(),
    );
  }
}
