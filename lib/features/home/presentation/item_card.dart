// PLANTILLA DE ESTUDIO: catalog_endpoint_app/lib/features/home/presentation/item_card.dart
// Función: Dibuja la representación visual de un elemento individual del catálogo.
// Referencia para comparar: Ejemplos: superhero/lib/features/home/presentation/hero_card.dart y book_app/lib/features/home/presentation/book_card.dart.
// Qué adaptar: Adapta imagen, nombre, precio y botones; solo utiliza propiedades que existan en el modelo de dominio.

import 'package:catalog_endpoint_app/features/home/domain/item.dart';
import 'package:material_ui/material_ui.dart';

class ItemCard extends StatelessWidget {
  const ItemCard({super.key, required this.item});

  final Item item;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: item.image.isEmpty
            ? const Icon(Icons.image_not_supported_outlined, size: 48)
            : Image.network(
                item.image,
                width: 56,
                height: 56,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.broken_image_outlined, size: 48),
              ),
        title: Text(item.name),
        subtitle: Text(item.description, maxLines: 2, overflow: TextOverflow.ellipsis),
      ),
    );
  }
}
