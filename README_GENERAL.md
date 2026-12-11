# Plantillas Flutter para la evaluación de Aplicaciones Móviles

Este paquete contiene **cuatro proyectos Flutter independientes**. Cada uno parte de una estructura sencilla inspirada en los ejemplos `superhero` y `book_app` que se revisaron durante la preparación. La intención es que puedas estudiar la organización, reconocer qué archivo modificar y adaptar la plantilla al enunciado y al API que te asignen.

> **Importante:** son bases de trabajo, no cuatro aplicaciones terminadas para cualquier examen. Los nombres de campos, rutas, respuestas JSON y reglas de negocio deben ajustarse al servicio y al enunciado reales.

## 1. ¿Qué contiene cada proyecto?

| Proyecto | Para qué sirve | Punto principal que practica |
|---|---|---|
| `catalog_endpoint_app` | Consulta un endpoint REST y presenta un listado genérico de elementos. | HTTP, JSON, DTO, repositorio, caso de uso y estado de pantalla. |
| `catalog_favorites_app` | Consulta elementos desde un API y permite marcarlos/desmarcarlos como favoritos guardando sus identificadores en SQLite. | API + persistencia local + navegación entre listado y favoritos. |
| `catalog_offline_app` | En la primera ejecución descarga el catálogo y lo guarda en SQLite; las siguientes lecturas salen de la base local. | Descarga inicial y lectura sin conexión después de tener datos guardados. |
| `catalog_onboarding_app` | Presenta pantallas introductorias, una pantalla de inicio de sesión visual y una pantalla principal de ejemplo. | PageView, navegación, formularios y estructura de pantallas. |

Cada carpeta contiene su propio `pubspec.yaml`, `lib/` y `README.md`. Puedes abrirlas y subirlas como cuatro repositorios GitHub distintos. La interfaz usa la dependencia oficial `material_ui` para Material Design.

## 2. ¿Cómo se usan?

1. Lee el `README.md` que está dentro del proyecto que vas a practicar.
2. Identifica qué pide el enunciado: endpoint, favoritos, descarga offline, onboarding o una combinación.
3. Si hay un API, abre su documentación Swagger/OpenAPI y confirma método HTTP, URL, parámetros, encabezados, autenticación y ejemplo de respuesta.
4. Adapta los campos del DTO y del modelo de dominio. No inventes nombres de propiedades: deben coincidir con el JSON real.
5. Ajusta la interfaz para mostrar exactamente los datos solicitados.
6. Ejecuta `flutter pub get`, `flutter analyze` y `flutter run`.
7. Prueba el comportamiento, incluyendo estados vacíos y errores. En las plantillas de SQLite, cierra y vuelve a abrir la app para comprobar la persistencia.

La guía `GUIA_API_Y_JSON.md` explica paso a paso cómo leer un contrato JSON y llevar sus atributos hasta la pantalla.

## 3. Relación con los proyectos de ejemplo

Los proyectos de práctica siguen patrones que ya aparecen en los ejemplos:

- **`superhero`:** `HeroApi` realiza la petición HTTP; `HeroDto` convierte JSON; `HeroRepositoryImpl` traduce a dominio; `HomeViewModel` mantiene el estado; `HomePage` y `HeroCard` presentan los resultados. Para SQLite, revisa `core/app_database.dart`, `HeroDao` y `HeroEntity`.
- **`book_app`:** `BookApi`, `BookDto` y `BookRepositoryImpl` organizan el consumo del catálogo; `FavoriteDao`, `FavoriteRepositoryImpl`, los casos de uso y `FavoritesPage` muestran la lógica de favoritos. `OnBoardingPage`, `LoginPage` y `MainPage` son referencias para la navegación.

Los README individuales indican las rutas equivalentes de cada ejemplo y qué puedes reutilizar como referencia conceptual.

## 4. Preparar Flutter en otra computadora

El SDK de Flutter se instala **en cada computadora**. El script `crear_proyectos.ps1` no copia ni fija una ruta de Flutter: solo comprueba que el comando `flutter` esté disponible y genera/actualiza los proyectos.

En Windows, agrega la carpeta `flutter\bin` de tu instalación a `Path`. En macOS, agrega `flutter/bin` a `PATH` desde el archivo de configuración de tu terminal. Después ejecuta:

```bash
flutter doctor -v
```

La guía `CONFIGURACION_FLUTTER.md` contiene los pasos para Windows, macOS y simulador iOS.

### ¿Qué pasa con `.dart_tool/package_config.json`?

Ese archivo **no se edita ni se comparte**. Flutter/Dart lo genera localmente cuando ejecutas `flutter pub get`. Por eso puede contener rutas absolutas de tu PC, como `C:/Users/.../flutter` o la caché de paquetes de Windows. En otra computadora se vuelve a generar con las rutas de esa computadora.

En GitHub conserva `pubspec.yaml` y `pubspec.lock`. No subas `.dart_tool/`, `build/`, ni configuraciones locales del IDE. El `.gitignore` de Flutter ya excluye normalmente las carpetas generadas más importantes.

## 5. Biblioteca visual Material y versión de Flutter

Estas plantillas usan `package:material_ui/material_ui.dart` en lugar del antiguo `package:flutter/material.dart`. Desde Flutter 3.50, la biblioteca Material integrada al SDK está marcada como obsoleta y Flutter publica Material como paquete independiente. La dependencia se declara en cada `pubspec.yaml` como `material_ui`.

- Si trabajas en Flutter 3.50 o posterior, ejecuta `flutter pub get` para descargar la dependencia.
- En la Mac de la universidad, revisa primero `flutter --version`. Conviene utilizar una versión compatible con la dependencia declarada en `pubspec.yaml`; no copies `.dart_tool` desde Windows.
- Si la Mac tiene un SDK anterior y `flutter pub get` informa que la versión de SDK no cumple las restricciones, utiliza el SDK de Flutter aprobado por el laboratorio/curso o ajusta la versión de la dependencia de manera consciente. No cambies imports al azar.

Referencia oficial: https://docs.flutter.dev/release/breaking-changes/material-ui-and-cupertino-ui

## 6. Generar o actualizar los cuatro proyectos

Desde PowerShell, situado en la carpeta raíz donde están `crear_proyectos.ps1` y `plantillas_fuente`:

```powershell
Set-ExecutionPolicy -Scope Process Bypass -Force
.\crear_proyectos.ps1
```

El modo normal **omite** proyectos que ya existen. No pisa tus archivos.

Para copiar la versión detallada de las plantillas sobre los proyectos existentes:

```powershell
.\crear_proyectos.ps1 -Actualizar
```

El modo `-Actualizar` crea primero un respaldo con fecha dentro de `respaldos_AAAA...` para `lib/`, `test/`, `pubspec.yaml` y `README.md`, y después actualiza esos elementos. Conserva las carpetas de plataforma generadas (`android/`, `web/`, `windows/`). Revisa el respaldo antes de borrar nada.

## 7. Comandos habituales dentro de un proyecto

```bash
flutter pub get       # Descarga/resuelve las dependencias declaradas.
flutter analyze       # Busca errores y avisos estáticos.
flutter devices       # Lista los dispositivos disponibles.
flutter run           # Ejecuta en el dispositivo seleccionado.
flutter clean         # Elimina artefactos de compilación generados.
```

En una Mac que tenga Xcode configurado, puedes crear la carpeta iOS si no existe con `flutter create --platforms=ios .`, luego ejecutar `flutter pub get`, abrir el simulador y usar `flutter run -d <ID_DEL_SIMULADOR>`. No copies `package_config.json` desde Windows.

## 8. ¿Si completo una plantilla ya resolví el examen?

Habrás preparado y comprendido **ese tipo de funcionalidad**, pero no se puede asegurar que eso resuelva cualquier examen. El caso real puede cambiar nombres de campos, método HTTP, autenticación, pantallas, validaciones o pedir varias funcionalidades juntas. Por ejemplo, un caso que combine login, catálogo, detalle, favoritos y carrito requiere integrar esas piezas aunque hayas practicado cada base por separado.

La meta es que sepas adaptar con rapidez: interpretar el enunciado, reconocer el endpoint, mapear sus atributos, conectar las capas y comprobar el resultado. La plantilla acelera el punto de partida; no sustituye la lectura del enunciado ni las pruebas.

## Nota sobre `flutter analyze`

El analizador distingue entre `error`, `warning` e `info`. Un resultado que solo contiene `info` no equivale a un error de compilación, pero conviene leerlo y resolverlo cuando sea posible. Estas plantillas usan comentarios `//` en los encabezados de archivo para evitar comentarios de documentación `///` sueltos antes de los `import`, y usan el paquete `material_ui` para evitar el aviso de obsolescencia del import Material anterior en Flutter 3.50+.
