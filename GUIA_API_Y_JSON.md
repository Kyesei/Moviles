# Guía para entender un API, leer JSON y adaptar la plantilla

Esta guía sirve para cualquiera de las plantillas que consume un endpoint. La regla más importante es: **primero averigua qué entrega el API; después adapta el DTO y la pantalla**. No empieces cambiando nombres al azar.

## 1. Herramientas que puedes usar

### Swagger / OpenAPI

Si te dan una dirección de documentación como `https://servidor/api-docs/` o `/swagger`, ábrela en el navegador. Swagger muestra el contrato del backend: rutas, métodos, parámetros, seguridad, respuestas y esquemas.

En el endpoint que necesites, revisa en este orden:

1. **Ruta y método:** `GET` consulta/obtiene; `POST` suele crear o enviar credenciales; `PUT`/`PATCH` actualiza; `DELETE` elimina. No sustituyas un método por otro.
2. **Parámetros:** `path` aparece en la propia ruta (`/products/{id}`); `query` va después de `?` (`?page=1`); `header` se envía como encabezado.
3. **Request body:** si es `POST`, `PUT` o `PATCH`, mira qué JSON debes enviar y cuáles campos son obligatorios.
4. **Responses:** abre la respuesta exitosa más relevante, normalmente `200`, `201` o `204`. Comprueba también errores como `400`, `401`, `404` y `500`.
5. **Schema / Example Value:** expande el esquema y el ejemplo. Anota los nombres exactos, tipos, campos anidados, listas y campos opcionales.
6. **Security / Authorize:** verifica si exige token, API key, usuario/contraseña u otro mecanismo.

Cuando Swagger tenga botón **Try it out**, úsalo con datos de prueba permitidos y pulsa **Execute**. Copia la URL final, el código HTTP y el `Response body` de ejemplo. No compartas tokens ni contraseñas en GitHub o capturas públicas.

### Postman

Postman ayuda a probar la petición fuera de Flutter:

1. Crea una petición nueva y selecciona el mismo método de Swagger.
2. Pega la URL exacta, incluyendo parámetros.
3. En **Params**, configura parámetros de consulta; en **Headers**, añade los encabezados documentados; en **Authorization**, configura el tipo de autenticación; en **Body**, selecciona `raw` y `JSON` si el endpoint necesita contenido.
4. Pulsa **Send**.
5. Comprueba el status code, el tiempo y el cuerpo de respuesta.
6. Guarda una respuesta de ejemplo anonimizada para usarla al adaptar el DTO.

No uses Postman para adivinar campos: si no coinciden los datos, vuelve a Swagger o consulta el contrato/backend.

## 2. Cómo leer la forma de una respuesta JSON

Un JSON puede empezar como una lista:

```json
[
  { "id": 12, "name": "Collar", "price": 19.9 },
  { "id": 13, "name": "Correa", "price": 25.0 }
]
```

O puede ser un objeto que contiene la lista:

```json
{
  "success": true,
  "results": [
    { "id": 12, "name": "Collar", "price": 19.9 }
  ],
  "total": 1
}
```

En el primer caso, `jsonDecode(response.body)` produce una lista. En el segundo, produce un mapa y la lista está dentro de `results`. Otros APIs usan `data`, `items`, `content` o `products`. **Debes usar la propiedad real de tu respuesta**, no asumir que siempre se llama `results`.

También hay objetos anidados:

```json
{
  "id": 12,
  "name": "Collar",
  "price": 19.9,
  "category": { "id": 4, "name": "Accesorios" },
  "images": ["https://ejemplo.com/a.png", "https://ejemplo.com/b.png"],
  "available": true
}
```

Aquí `category` es un objeto, `images` es una lista de cadenas y `available` es booleano. Si necesitas mostrar la categoría, crea/lee un DTO para esa estructura o extrae `category['name']`. No trates el objeto como texto.

## 3. Relación entre JSON, DTO, dominio, base de datos y pantalla

En estas plantillas, el recorrido habitual es:

```text
Swagger / API
    ↓ responde JSON
ItemApi
    ↓ decodifica la respuesta y crea DTO
ItemDto
    ↓ el repositorio transforma los datos externos
Item (dominio)
    ↓ el ViewModel expone la información
HomePage / ItemCard
    ↓ widgets muestran los atributos necesarios
Interfaz
```

En la plantilla offline existe un paso adicional para guardar el contenido:

```text
ItemDto → ItemEntity → ItemDao → SQLite
                           ↓
                     Item (dominio) → pantalla
```

- **DTO:** representa la estructura que llega del API. Sus claves deben corresponder al JSON.
- **Modelo de dominio (`Item`):** representa lo que la aplicación necesita manejar sin depender directamente del formato del backend.
- **Entidad local (`ItemEntity`):** representa los datos que se guardan/leen desde SQLite. Sus campos deben corresponder a las columnas de la tabla.
- **DAO:** contiene las consultas SQL/SQLite: insertar, listar, buscar, eliminar, etc.
- **ViewModel:** coordina la carga, estados de espera/error y datos observables por la pantalla.
- **Widget/página:** decide qué datos se muestran y cómo se organizan visualmente.

No todas las plantillas necesitan `ItemEntity` ni DAO: la plantilla de endpoint solo consume el servicio; favoritos usa SQLite para IDs; offline conserva todo el catálogo.

## 4. Cómo decidir qué atributos recuperar y mostrar

No tienes que mostrar todos los campos que aparecen en el JSON. Lee el enunciado y separa:

| Tipo | Qué hacer |
|---|---|
| Obligatorio para la interfaz | Debe llegar al DTO, al dominio y mostrarse en el widget correspondiente. |
| Necesario para una acción | Por ejemplo, `id` para marcar favorito, abrir detalle o eliminar. Aunque no se vea como texto, debe conservarse. |
| Necesario para la lógica | Por ejemplo, `stock` para limitar la cantidad o `price` para calcular un total. |
| No solicitado/no utilizado | No hace falta implementarlo, salvo que otra operación lo requiera. |

Ejemplo: si piden una lista con imagen, nombre y precio, y un detalle con descripción y stock, el modelo de dominio podría necesitar `id`, `name`, `price`, `image`, `description` y `stock`. El listado presenta `image`, `name`, `price`; el detalle también presenta `description` y `stock`. El `id` se conserva para identificar el producto aunque no se muestre.

Antes de programar, haz una pequeña tabla de mapeo:

| Dato solicitado | Clave JSON | Tipo visto en JSON | Widget donde aparece | ¿Lo requiere la lógica? |
|---|---|---|---|---|
| Identificador | `id` | número | puede no mostrarse | sí, para identificar el registro |
| Nombre | `name` o `title` | texto | tarjeta y detalle | sí |
| Precio | `price` | decimal | tarjeta, detalle, carrito | sí, para calcular |
| Imagen | `image` o `thumbnail` | URL de texto | tarjeta y detalle | no necesariamente |
| Descripción | `description` | texto | detalle | no necesariamente |
| Stock | `stock` | entero | detalle | sí, si se limita la compra |

Los nombres de la segunda columna son ejemplos; utiliza los de tu contrato real.

## 5. Cómo adaptar cada archivo de la plantilla

### A. `item_api.dart`: dirección, método y respuesta

Ruta en el proyecto: `lib/features/home/infrastructure/remote/item_api.dart`.

Aquí cambias:

- `baseUrl`: dominio/servidor base, sin duplicar la ruta.
- `endpoint`: ruta exacta indicada por Swagger.
- `http.get`, `http.post`, etc.: método requerido por el endpoint.
- `headers`: `Accept`, `Content-Type` y autorización solo si la documentación lo requiere.
- parámetros de ruta/consulta y body cuando correspondan.
- extracción de la lista: `decoded` si es una lista directa, o `wrapper['results']` si la lista está envuelta. Cámbialo por la clave real.

Ejemplo de URL completa: si Swagger muestra `https://api.ejemplo.com/api/v1/products`, puedes usar `baseUrl = 'https://api.ejemplo.com'` y `endpoint = '/api/v1/products'`.

### B. `item_dto.dart`: las claves y tipos reales

Ruta: `lib/features/home/infrastructure/remote/item_dto.dart`.

Compara cada propiedad con el JSON. Si el JSON devuelve `title`, pero tu clase espera `name`, asigna `name: (json['title'] ?? '').toString()`. Si la API devuelve `thumbnail`, asigna esa clave a `image`. La propiedad Dart puede llamarse en inglés de manera clara, pero la clave dentro de `json['...']` debe ser exacta.

Ejemplo independiente de mapeo:

```dart
factory ProductDto.fromJson(Map<String, dynamic> json) {
  return ProductDto(
    id: (json['id'] as num).toInt(),
    name: (json['title'] ?? '').toString(),
    price: (json['price'] as num?)?.toDouble() ?? 0,
    image: (json['thumbnail'] ?? '').toString(),
  );
}
```

Este ejemplo requiere que `ProductDto` declare también `price` como `double` y que su constructor lo reciba. No copies solo el `factory` sin añadir el atributo y su constructor.

Conversión de tipos frecuente:

| JSON | Tipo Dart habitual |
|---|---|
| `"texto"` | `String` |
| `12` | `int` o `num` |
| `19.9` | `double` o `num` |
| `true` / `false` | `bool` |
| `[ ... ]` | `List<dynamic>` o lista tipada |
| `{ ... }` | `Map<String, dynamic>` |
| `null` | campo nullable (`String?`, `double?`, etc.) o valor alternativo controlado |

No asumas que un campo nunca será `null`. Revisa el esquema y ejemplos. Si el backend puede devolver datos nulos, haz la conversión segura. Si un identificador puede ser numérico o texto, decide un solo tipo de dominio y conviértelo explícitamente.

### C. `item.dart`: modelo que usa la app

Ruta: `lib/features/home/domain/item.dart`.

Agrega o elimina atributos según lo que la app debe conservar. Si agregas `price` a `ItemDto`, normalmente también lo agregarás a `Item` y al constructor. El modelo de dominio no tiene por qué copiar cada propiedad irrelevante del backend.

### D. `item_repository_impl.dart`: copiar DTO a dominio

Ruta: `lib/features/home/infrastructure/item_repository_impl.dart`.

Aquí mapeas cada atributo que el dominio necesita. Si agregaste `price`, añade `price: dto.price`. Si cambiaste `name` o `image`, verifica que el nombre de la propiedad Dart se mantenga consistente en el DTO, dominio y UI.

### E. `item_card.dart`, detalle y `home_page.dart`: mostrar información

Ruta habitual: `lib/features/home/presentation/`.

- `item_card.dart`: aspecto de cada fila/tarjeta. Aquí decides qué se ve en el listado.
- `home_page.dart`: estructura de pantalla, carga, error y lista. Revisa `ListView.builder` y el `itemBuilder`.
- `item_detail_page.dart` (si existe): datos completos al seleccionar un elemento.

Si agregaste `price` al modelo, úsalo desde el widget, por ejemplo `item.price`. Si la interfaz debe mostrar stock, asegúrate de que el campo viajó desde DTO hasta el dominio; no basta con que exista en el JSON.

### F. Para la plantilla offline: Entity, base de datos y DAO

En `catalog_offline_app` también debes actualizar:

- `lib/core/app_database.dart`: agrega la columna a `CREATE TABLE items` y aumenta la versión de la base si cambias un esquema ya instalado. En un examen limpio se puede iniciar con la versión correcta, pero durante el desarrollo una base ya creada puede requerir migración o borrar datos de prueba.
- `lib/features/home/infrastructure/local/item_entity.dart`: agrega el atributo y su conversión `fromMap`/`toMap`.
- `lib/features/home/infrastructure/local/item_dao.dart`: agrega operaciones si necesitas búsqueda, actualización o eliminación.
- `lib/features/home/infrastructure/item_repository_impl.dart`: transforma DTO → Entity al guardar y Entity → Item al leer.

Si cambias una tabla existente de versión 1 a una nueva estructura, no basta con modificar `CREATE TABLE`: SQLite no ejecuta `onCreate` para una base que ya existe. Debes implementar `onUpgrade` o eliminar la base local de pruebas para recrearla, según el contexto.

### G. Para la plantilla de favoritos: qué guarda realmente

En `catalog_favorites_app`, la tabla `favorites` solo conserva `id`. El listado de favoritos se obtiene filtrando los elementos que ya están cargados desde el API por esos IDs. Esto reproduce el enfoque del ejemplo `book_app`.

Por tanto, si el enunciado requiere abrir favoritos sin Internet incluso cuando el catálogo no se haya descargado, guarda en SQLite también los atributos que la pantalla de favoritos necesita (o usa una estrategia de caché del catálogo). No confundas persistir identificadores con persistir los datos completos.

## 6. Cómo identificar paginación

Si la respuesta tiene campos como `page`, `currentPage`, `totalPages`, `next`, `limit`, `offset` o `hasMore`, posiblemente el API entregue el catálogo por partes. En ese caso, una única llamada no descarga necesariamente todos los registros.

Revisa los parámetros de página en Swagger. Para modo offline, debes recorrer todas las páginas hasta que no haya otra página, y luego guardar el conjunto obtenido. No afirmes que tienes “todo el catálogo offline” si solo descargaste la primera página.

## 7. Prueba rápida antes de integrar

Antes de conectar Flutter, prueba el endpoint en Swagger o Postman y anota:

- URL completa y método.
- Parámetros, headers y autenticación.
- Código HTTP de éxito.
- JSON real de respuesta.
- Nombre exacto de la clave que contiene la lista.
- Un registro completo con sus tipos y campos nulos.
- Si la respuesta está paginada.

Después integra primero `item_api.dart` y `item_dto.dart`, ejecuta `flutter analyze` y recién entonces ajusta la vista. Así podrás localizar si el problema es de comunicación, parseo, mapeo o presentación.

## 8. Dónde mirar en los proyectos de ejemplo

- Para una petición REST y JSON: `superhero/lib/features/home/infrastructure/remote/hero_api.dart` y `hero_dto.dart`.
- Para traducir DTO a dominio: `superhero/lib/features/home/infrastructure/hero_repository_impl.dart` y también `book_app/lib/features/home/infrastructure/book_repository_impl.dart`.
- Para una tarjeta/listado: `superhero/lib/features/home/presentation/hero_card.dart` y `home_page.dart`; en `book_app`, `home/presentation/book_card.dart` y `home_page.dart`.
- Para SQLite: `superhero/lib/core/app_database.dart`, `home/infrastructure/local/hero_dao.dart` y `hero_entity.dart`.
- Para favoritos: `book_app/lib/features/favorites/infrastructure/favorite_dao.dart`, `favorite_repository_impl.dart`, `application/` y `presentation/favorites_page.dart`.
- Para onboarding y navegación: `book_app/lib/features/onboarding/onboarding_page.dart`, `features/auth/login_page.dart` y `features/main/main_page.dart`.
