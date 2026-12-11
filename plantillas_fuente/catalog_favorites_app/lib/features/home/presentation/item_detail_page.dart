// PLANTILLA DE ESTUDIO: catalog_favorites_app/lib/features/home/presentation/item_detail_page.dart
// Función: Forma parte de la estructura de presentación o configuración del proyecto.
// Referencia para comparar: Consulta el README de esta plantilla y el archivo equivalente indicado en la tabla de referencias.
// Qué adaptar: Adapta esta pieza solo si cambian las operaciones o pantallas solicitadas en el enunciado.

import 'package:catalog_favorites_app/features/home/domain/item.dart';
import 'package:material_ui/material_ui.dart';

class ItemDetailPage extends StatelessWidget {
  const ItemDetailPage({super.key, required this.item});

  final Item item;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(item.name)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (item.image.isNotEmpty)
            Image.network(
              item.image,
              height: 220,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) =>
                  const Icon(Icons.broken_image, size: 100),
            ),
          const SizedBox(height: 16),
          Text(item.name, style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 8),
          Text(item.description),
          // AGREGAR aquí precio, stock, categoría u otros campos del enunciado.
        ],
      ),
    );
  }
}
