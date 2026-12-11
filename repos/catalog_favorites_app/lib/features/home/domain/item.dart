// PLANTILLA DE ESTUDIO: catalog_favorites_app/lib/features/home/domain/item.dart
// Función: Define el objeto que utiliza la lógica de la aplicación y la interfaz, independiente del formato JSON.
// Referencia para comparar: Ejemplos: superhero/lib/features/home/domain/hero.dart y book_app/lib/features/home/domain/book.dart.
// Qué adaptar: Incluye solo atributos que la aplicación necesita conservar, pero asegúrate de mapearlos en el repositorio.

class Item {
  // CAMBIAR atributos según los campos que realmente devuelve el endpoint.
  final int id;
  final String name;
  final String description;
  final String image;

  const Item({
    required this.id,
    required this.name,
    required this.description,
    required this.image,
  });
}
