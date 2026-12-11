// PLANTILLA DE ESTUDIO: catalog_endpoint_app/lib/features/home/infrastructure/remote/item_api.dart
// Función: Construye y ejecuta la petición HTTP, revisa el código de respuesta y extrae el arreglo JSON que representa el catálogo.
// Referencia para comparar: Ejemplos: superhero/lib/features/home/infrastructure/remote/hero_api.dart y book_app/lib/features/home/infrastructure/remote/book_api.dart.
// Qué adaptar: Adapta baseUrl, endpoint, método, encabezados, parámetros, autenticación y la clave que contiene la lista según Swagger.

import 'dart:convert';
import 'dart:io';

import 'package:catalog_endpoint_app/features/home/infrastructure/remote/item_dto.dart';
import 'package:http/http.dart' as http;

class ItemApi {
  // REEMPLAZAR con la URL base indicada en Swagger.
  final String baseUrl = 'https://AQUI-VA-LA-URL-BASE.com';

  // REEMPLAZAR con la ruta exacta. Ejemplo: /api/products o /api/books.
  // No repitas aquí la URL base.
  final String endpoint = '/api/AQUI-VA-EL-ENDPOINT';

  Future<List<ItemDto>> getItems() async {
    final Uri uri = Uri.parse('$baseUrl$endpoint');

    // Si Swagger indica autenticación, agrega aquí los headers requeridos.
    // Ejemplo: headers: {'Authorization': 'Bearer $token'}
    final http.Response response = await http.get(
      uri,
      headers: {'Accept': 'application/json'},
    );

    if (response.statusCode == HttpStatus.ok) {
      final dynamic decoded = jsonDecode(response.body);

      // SOPORTA dos formatos comunes:
      // A) [ { ... }, { ... } ]
      // B) { "results": [ { ... }, { ... } ] }
      // Si Swagger usa "data", "items" u otra propiedad, reemplaza "results".
      final List<dynamic> jsonItems;
      if (decoded is List) {
        jsonItems = decoded;
      } else {
        final Map<String, dynamic> wrapper = decoded as Map<String, dynamic>;
        jsonItems = wrapper['results'] as List<dynamic>;
      }

      return jsonItems
          .map((json) => ItemDto.fromJson(json as Map<String, dynamic>))
          .toList();
    }

    throw Exception('Error ${response.statusCode}: no se pudieron cargar los elementos');
  }
}
