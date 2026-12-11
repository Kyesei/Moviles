# catalog_favorites_app — plantilla para catálogo y favoritos con SQLite

## ¿Qué hace esta plantilla?

Consulta un catálogo mediante un API, muestra elementos y permite marcar/desmarcar cada uno como favorito. Guarda en SQLite los **identificadores** de los favoritos, de modo que estos se conservan al cerrar y volver a abrir la aplicación.

La base de datos no almacena el objeto completo: cuando se abre la pestaña Favoritos, el `HomeViewModel` cruza los IDs guardados con la lista de elementos cargada desde el API. Por eso esta versión necesita recuperar el catálogo para presentar los datos de las tarjetas.

## Flujo de la información

```text
API → ItemApi → ItemDto → ItemRepositoryImpl → Item
                                              ↓
                                      HomeViewModel
                                      ↙           ↘
                              HomePage          FavoritesPage
                                  ↓                 ↓
                               usuario marca / desmarca
                                         ↓
                              FavoriteRepository → FavoriteDao → SQLite
```

## Archivos y qué debes modificar

| Archivo | Responsabilidad | Qué revisar/adaptar |
|---|---|---|
| `lib/core/app_database.dart` | Abre/crea SQLite y la tabla `favorites`. | Nombre de BD, versión y columnas si vas a guardar más datos que el ID. |
| `lib/core/service_locator.dart` | Registra DB, DAO, repositorios, casos de uso y ViewModel. | Registra aquí cualquier nueva dependencia. |
| `home/infrastructure/remote/item_api.dart` | Consume el endpoint. | URL, método, headers, respuesta, autenticación y paginación. |
| `home/infrastructure/remote/item_dto.dart` | Convierte JSON en DTO. | Claves/tipos exactos del JSON. |
| `home/domain/item.dart` | Modelo que usa la app. | Atributos del catálogo y de las acciones. |
| `home/infrastructure/item_repository_impl.dart` | Convierte DTO al modelo de dominio. | Mapeo de atributos adicionales. |
| `home/presentation/home_view_model.dart` | Carga catálogo y favoritos; actualiza estado. | Reglas para cargar, marcar, desmarcar y refrescar. |
| `home/presentation/item_card.dart` | Tarjeta del catálogo. | Campos visibles y botón/icono de favorito. |
| `home/presentation/item_detail_page.dart` | Detalle del elemento seleccionado. | Campos completos solicitados y acciones. |
| `favorites/infrastructure/favorite_dao.dart` | Inserta, consulta y elimina IDs en SQLite. | SQL/tabla si cambias la persistencia. |
| `favorites/infrastructure/favorite_repository_impl.dart` | Implementa el contrato de favoritos. | Lógica adicional si cambia el DAO. |
| `favorites/application/` | Casos de uso de lectura y alternancia de favoritos. | Reglas de negocio adicionales. |
| `favorites/presentation/favorites_page.dart` | Lista los favoritos y permite desmarcarlos. | Diseño, vacíos, acciones y navegación al detalle. |
| `features/main/main_page.dart` | Navegación entre catálogo y favoritos. | Cantidad y nombres de pestañas exigidas. |

## Pasos para adaptar

1. Adapta el endpoint como en `catalog_endpoint_app`: prueba primero con Swagger/Postman.
2. Ajusta `item_dto.dart`, `item.dart` y el mapeo del repositorio.
3. Confirma que cada elemento tiene un ID estable y único. La tabla SQLite usa ese ID como clave primaria.
4. Prueba marcar un elemento, cerrar la app, abrirla otra vez y comprobar que sigue marcado.
5. Prueba desmarcarlo desde el catálogo y desde Favoritos. Ambos lugares deben reflejar el cambio.
6. Si el enunciado exige mostrar imagen, nombre y precio en Favoritos, asegúrate de que esos atributos estén disponibles en el modelo y en la lista cargada.
7. Adapta `main_page.dart` si el enunciado pide otras pestañas, como carrito.

## ¿Qué reutilizar de los proyectos de ejemplo?

La referencia más directa es **`book_app`**:

- `lib/features/favorites/infrastructure/favorite_dao.dart`: consultas SQLite, inserción y eliminación de IDs.
- `lib/features/favorites/infrastructure/favorite_repository_impl.dart`: implementación del contrato de favoritos.
- `lib/features/favorites/application/get_favorites_use_case.dart` y `toggle_favorite_use_case.dart`: operaciones de aplicación.
- `lib/features/favorites/presentation/favorites_page.dart`: presentación de la lista de favoritos.
- `lib/features/home/presentation/home_view_model.dart`: coordinación de catálogo y favoritos.
- `lib/features/main/main_page.dart`: navegación inferior.

Para el consumo REST, mira `book_app/lib/features/home/infrastructure/remote/book_api.dart` y `book_dto.dart`, o `superhero` en `home/infrastructure/remote/`.

## Cómo ejecutar y validar

```bash
flutter pub get
flutter analyze
flutter devices
flutter run
```

Prueba como mínimo: primera carga online, marcar, desmarcar, navegar entre pestañas, cerrar y reabrir. En el arranque posterior, la app todavía necesita poder recuperar el catálogo desde el API para resolver los IDs guardados en esta versión.

## Limitación importante: IDs no son objetos completos

Si el requisito dice “guardar favoritos localmente” y solo exige que los IDs persistan, esta estrategia puede ser suficiente. Pero si pide que Favoritos pueda abrirse **sin Internet** y mostrar todos los datos del producto, esta base necesita ampliarse: guarda en SQLite también imagen, nombre, precio, etc., o persiste/cachea el catálogo completo. Revisa el significado exacto del requisito.

Esta plantilla tampoco implementa carrito ni login real.


## Dependencia de Material UI

Esta plantilla utiliza `package:material_ui/material_ui.dart`, declarado como dependencia en `pubspec.yaml`. Flutter 3.50 marcó como obsoleto el import anterior `package:flutter/material.dart`. En otra computadora, revisa `flutter --version` y ejecuta `flutter pub get`; no copies `.dart_tool` ni `package_config.json` de otra máquina.

Referencia oficial: https://docs.flutter.dev/release/breaking-changes/material-ui-and-cupertino-ui
