# catalog_endpoint_app — plantilla para consumir un endpoint REST

## ¿Qué hace esta plantilla?

Es una aplicación Flutter mínima que consulta un endpoint `GET`, convierte la respuesta JSON en objetos Dart y muestra los elementos en una lista. Está pensada para un enunciado del tipo “consumir/integrar un endpoint y mostrar sus registros”. No incluye SQLite ni login real.

El API configurado es deliberadamente ficticio. Hasta sustituir la URL, la ruta, la estructura de respuesta y los atributos, la plantilla no podrá recuperar datos reales.

## Flujo de la información

```text
HomePage → HomeViewModel → GetItemsUseCase
                         → ItemRepository
                         → ItemRepositoryImpl → ItemApi → servidor
                                      DTO → Item (dominio) → pantalla
```

## Archivos que debes conocer

| Archivo | Responsabilidad | Qué revisar/adaptar |
|---|---|---|
| `lib/main.dart` | Punto de entrada Flutter. | Qué pantalla se abre y cómo se construye la app. |
| `lib/core/service_locator.dart` | Registra dependencias con `get_it`. | Si agregas un servicio, repositorio o caso de uso, regístralo aquí. |
| `features/home/infrastructure/remote/item_api.dart` | Ejecuta la petición HTTP y decodifica JSON. | URL base, endpoint, método, headers, autenticación, parámetros y clave que contiene la lista. |
| `features/home/infrastructure/remote/item_dto.dart` | Convierte un mapa JSON a un DTO. | Los nombres exactos de las claves y tipos del JSON. |
| `features/home/domain/item.dart` | Modelo de dominio de la aplicación. | Atributos que necesita conservar la app. |
| `features/home/domain/item_repository.dart` | Contrato del repositorio. | Operaciones que necesita la aplicación. |
| `features/home/infrastructure/item_repository_impl.dart` | Convierte DTO a modelo de dominio. | Copiar aquí cada atributo nuevo que hayas agregado. |
| `features/home/application/get_items_use_case.dart` | Caso de uso para solicitar el catálogo. | Lógica de aplicación adicional si la pide el caso. |
| `features/home/presentation/home_view_model.dart` | Mantiene lista, carga y error; notifica cambios. | Estados y acciones que requiera la pantalla. |
| `features/home/presentation/home_page.dart` | Construye la pantalla y el listado. | Diseño, textos, navegación y qué atributos presentar. |
| `features/home/presentation/item_card.dart` | Representa un elemento de la lista. | Campos visibles, formato de precio/imagen, etc. |

## Cómo adaptar el endpoint

1. Abre Swagger/OpenAPI o Postman y confirma método, URL, parámetros, headers, autenticación y ejemplo JSON.
2. En `item_api.dart`, sustituye `baseUrl` y `endpoint`. Asegúrate de que formen la URL final correcta sin duplicar `/api`.
3. Cambia `http.get` si el contrato indica otro método. Agrega query parameters, body o headers solo cuando el endpoint los necesite.
4. Comprueba la forma del JSON. La plantilla contempla una lista directa o una propiedad `results`. Si el API devuelve `{ "data": [...] }`, ajusta la extracción a `wrapper['data']`.
5. En `item_dto.dart`, sustituye las claves de ejemplo por las propiedades reales. Si agregas `price`, `stock` o `category`, declara también sus tipos y constructor.
6. En `item.dart` agrega los atributos que la aplicación necesita. No es obligatorio copiar campos del backend que nunca se usan.
7. En `item_repository_impl.dart`, mapea todos los campos necesarios del DTO al dominio.
8. Adapta `item_card.dart` y `home_page.dart` para presentar los atributos exigidos. Si el caso pide detalle, crea una pantalla de detalle y navega al seleccionarlo.

La guía raíz `GUIA_API_Y_JSON.md` explica cómo reconocer objetos, listas, campos anidados, tipos, nulos y paginación.

## ¿Qué puedo reutilizar de los ejemplos?

- **`superhero`:** el patrón más parecido es `lib/features/home/infrastructure/remote/hero_api.dart` (petición y extracción de `results`) y `hero_dto.dart` (mapeo JSON). Para DTO → dominio revisa `lib/features/home/infrastructure/hero_repository_impl.dart`.
- **`superhero`:** la separación entre `SearchHeroesUseCase`, `HomeViewModel`, `HomePage` y `HeroCard` sirve de referencia para el flujo de pantalla.
- **`book_app`:** revisa `lib/features/home/infrastructure/remote/book_api.dart`, `book_dto.dart` y `book_repository_impl.dart` para un catálogo de elementos.

No copies ciegamente la lógica de búsqueda de `superhero`: ese ejemplo recibe un texto de búsqueda y almacena resultados consultados. Esta plantilla realiza una consulta general de listado.


## Dependencia de Material UI

Esta plantilla utiliza `package:material_ui/material_ui.dart`, declarado como dependencia en `pubspec.yaml`. Flutter 3.50 marcó como obsoleto el import anterior `package:flutter/material.dart`. En otra computadora, revisa `flutter --version` y ejecuta `flutter pub get`; no copies `.dart_tool` ni `package_config.json` de otra máquina.

Referencia oficial: https://docs.flutter.dev/release/breaking-changes/material-ui-and-cupertino-ui

## Cómo ejecutar

Desde la raíz de `catalog_endpoint_app`:

```bash
flutter pub get
flutter analyze
flutter devices
flutter run
```

Para escoger un destino concreto: `flutter run -d <ID_DEL_DISPOSITIVO>`.

## Limitaciones de esta base

- Endpoint y campos son marcadores de posición.
- No incluye autenticación, paginación, filtros, búsqueda, detalle ni caché salvo que los agregues.
- Maneja el estado general de carga/error, pero debes comprobar las respuestas y errores particulares del API.
- La app solo estará adaptada cuando la conectes al servicio real y verifiques los datos que aparecen en la pantalla.
