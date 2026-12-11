// PLANTILLA DE ESTUDIO: catalog_favorites_app/lib/features/home/infrastructure/remote/item_api.dart
// Función: Construye y ejecuta la petición HTTP, revisa el código de respuesta y extrae el arreglo JSON que representa el catálogo.
// Referencia para comparar: Ejemplos: superhero/lib/features/home/infrastructure/remote/hero_api.dart y book_app/lib/features/home/infrastructure/remote/book_api.dart.
// Qué adaptar: Adapta baseUrl, endpoint, método, encabezados, parámetros, autenticación y la clave que contiene la lista según Swagger.

import 'dart:convert';
import 'dart:io';

import 'package:catalog_favorites_app/features/home/infrastructure/remote/item_dto.dart';
import 'package:http/http.dart' as http;

class ItemApi {
  // REEMPLAZAR con la URL base de Swagger.
  final String baseUrl = 'https://AQUI-VA-LA-URL-BASE.com';
  // REEMPLAZAR con la ruta exacta del endpoint que devuelve el listado.
  final String endpoint = '/api/AQUI-VA-EL-ENDPOINT';

  Future<List<ItemDto>> getItems() async {
    final Uri uri = Uri.parse('$baseUrl$endpoint');
    // Agrega Authorization u otros headers si Swagger los exige.
    final http.Response response = await http.get(
      uri,
      headers: {'Accept': 'application/json'},
    );

    if (response.statusCode == HttpStatus.ok) {
      final dynamic decoded = jsonDecode(response.body);
      final List<dynamic> jsonItems;
      if (decoded is List) {
        jsonItems = decoded;
      } else {
        final Map<String, dynamic> wrapper = decoded as Map<String, dynamic>;
        // CAMBIAR 'results' por 'data', 'items', etc. según la respuesta real.
        jsonItems = wrapper['results'] as List<dynamic>;
      }
      return jsonItems
          .map((json) => ItemDto.fromJson(json as Map<String, dynamic>))
          .toList();
    }
    throw Exception('Error ${response.statusCode}: no se pudieron cargar los elementos');
  }
}
