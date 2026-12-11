# catalog_offline_app — plantilla para descargar el catálogo y guardarlo localmente

## ¿Qué hace esta plantilla?

En la primera ejecución consulta el endpoint que entrega el catálogo completo y guarda los registros en SQLite. Cuando vuelve a abrirse, primero consulta la base local y presenta esos datos sin necesitar llamar otra vez al API.

El objetivo es practicar el requisito “descargar una vez y conservar los elementos para trabajar offline”. La primera descarga sí necesita Internet. La plantilla no actualiza automáticamente una copia que ya existe.

## Flujo de la información

```text
HomePage → HomeViewModel → GetItemsUseCase → ItemRepositoryImpl
                                               ↓
                               ¿SQLite tiene elementos?
                                  ↙            ↘
                                Sí              No
                                ↓               ↓
                           ItemDao          ItemApi → ItemDto
                                ↑               ↓
                                └──── guardar ItemEntity
                                         ↓
                                      SQLite
                                         ↓
                                ItemEntity → Item
                                         ↓
                                      pantalla
```

## Archivos principales

| Archivo | Responsabilidad | Qué revisar/adaptar |
|---|---|---|
| `lib/core/app_database.dart` | Crea SQLite y la tabla `items`. | Columnas, tipos y versión de base de datos. |
| `lib/core/service_locator.dart` | Registra DB, DAO, API, repositorio y ViewModel. | Registrar las dependencias nuevas. |
| `home/infrastructure/remote/item_api.dart` | Descarga el catálogo desde el API. | Endpoint que devuelve todos los elementos, método, headers, paginación. |
| `home/infrastructure/remote/item_dto.dart` | Convierte la respuesta JSON. | Claves y tipos reales. |
| `home/infrastructure/local/item_entity.dart` | Representa una fila local y la convierte a/desde Map. | Debe coincidir con columnas y datos persistidos. |
| `home/infrastructure/local/item_dao.dart` | Consulta e inserta lotes de registros en SQLite. | Operaciones adicionales y consultas requeridas. |
| `home/infrastructure/item_repository_impl.dart` | Decide si leer de SQLite o descargar el API y guardar. | Política de sincronización y conversión DTO/Entity/Item. |
| `home/domain/item.dart` | Modelo de dominio que recibe la interfaz. | Atributos utilizados en la aplicación. |
| `home/presentation/home_view_model.dart` | Carga los registros y mantiene estado de pantalla. | Mensajes de carga/error/vacío y acciones. |
| `home/presentation/home_page.dart` | Presenta el catálogo. | UI, detalle y acciones requeridas. |

## Qué reutilizar de los proyectos de ejemplo

En **`superhero`** puedes revisar:

- `lib/core/app_database.dart`: cómo abrir SQLite y crear una tabla.
- `lib/features/home/infrastructure/local/hero_dao.dart`: métodos de consulta/almacenamiento.
- `lib/features/home/infrastructure/local/hero_entity.dart`: conversiones `fromMap` y `toMap`.
- `lib/features/home/infrastructure/remote/hero_api.dart` y `hero_dto.dart`: consumo REST y conversión JSON.
- `lib/features/home/infrastructure/hero_repository_impl.dart`: comunica API, persistencia y dominio.

**Diferencia importante:** `superhero` guarda en SQLite resultados de búsquedas y puede consultar esos datos como alternativa cuando falla la conexión. Esta plantilla tiene otra regla: si SQLite ya tiene registros, los usa directamente; si la tabla está vacía, descarga el catálogo completo y lo guarda antes de mostrarlo.

En `book_app`, `core/app_database.dart` y `favorites/infrastructure/favorite_dao.dart` son referencias adicionales para SQLite, aunque el caso de favoritos allí guarda IDs, no todo el catálogo.

## Pasos para adaptarla correctamente

1. En Swagger identifica el endpoint de listado general, no uno que devuelve un único detalle.
2. Comprueba si devuelve todos los registros o si usa paginación. Revisa `page`, `limit`, `offset`, `next`, `totalPages`, etc.
3. Ajusta `item_api.dart` para que recupere todas las páginas cuando el API esté paginado. Una sola petición no equivale necesariamente a descargar toda la colección.
4. Ajusta DTO y `Item` con los atributos necesarios.
5. Actualiza `CREATE TABLE items` en `app_database.dart`, `ItemEntity.fromMap`, `toMap` y la conversión del repositorio para que la información tenga el mismo esquema en todos los pasos.
6. Prueba en instalación limpia con Internet: verifica que llegan registros y se guardan.
7. Cierra la app, desactiva la conexión y vuelve a abrir. Verifica que la vista se llena con los datos locales.
8. Borra los datos locales o reinstala la app para volver a probar el escenario de primera descarga.

## Atención a cambios en la tabla SQLite

El callback `onCreate` solo se aplica cuando se crea la base por primera vez. Si modificas columnas durante el desarrollo y la app ya creó la base, cambiar `CREATE TABLE` no actualiza automáticamente la base existente. Debes implementar `onUpgrade` incrementando la versión, o borrar la base de prueba para que se cree de nuevo. En una evaluación, asegúrate de que la estructura final está correcta antes de probar.


## Dependencia de Material UI

Esta plantilla utiliza `package:material_ui/material_ui.dart`, declarado como dependencia en `pubspec.yaml`. Flutter 3.50 marcó como obsoleto el import anterior `package:flutter/material.dart`. En otra computadora, revisa `flutter --version` y ejecuta `flutter pub get`; no copies `.dart_tool` ni `package_config.json` de otra máquina.

Referencia oficial: https://docs.flutter.dev/release/breaking-changes/material-ui-and-cupertino-ui

## Cómo ejecutar

```bash
flutter pub get
flutter analyze
flutter devices
flutter run
```

## Limitaciones que debes conocer

- Primera ejecución requiere conexión y el endpoint disponible.
- La plantilla asume que la respuesta se puede descargar en una operación; añade bucle de paginación si es necesario.
- Si ya hay registros locales, no vuelve a consultar la API ni refresca el contenido. Si el enunciado exige actualización, agrega una política de sincronización.
- Debes persistir todos los atributos necesarios para las pantallas offline. Si agregas campos al DTO pero no a Entity/SQLite, se perderán al guardar.
- No incluye login, favoritos ni carrito.
