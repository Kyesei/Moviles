# Plantillas Flutter - Aplicaciones Moviles

Repositorio de proyectos base para practicar el desarrollo de aplicaciones moviles utilizando Flutter, Dart y Clean Architecture.

## Proyectos incluidos

| Proyecto | Descripcion |
|---|---|
| catalog_endpoint_app | Consumo de servicios REST y visualizacion de informacion de una API. |
| catalog_favorites_app | Catalogo con favoritos y persistencia local mediante SQLite. |
| catalog_offline_app | Almacenamiento local de informacion para consulta sin conexion. |
| catalog_onboarding_app | Pantallas de bienvenida, navegacion inicial y acceso a la aplicacion. |

## Estructura del repositorio

- repos/: contiene los cuatro proyectos Flutter independientes.
- plantillas_fuente/: contiene los archivos base utilizados para generar los proyectos.
- README_GENERAL.md: explicacion general de las plantillas.
- GUIA_API_Y_JSON.md: guia para analizar APIs, endpoints y estructuras JSON.
- CONFIGURACION_FLUTTER.md: configuracion del entorno.
- crear_proyectos.ps1: script para generar o actualizar las plantillas en Windows.

## Requisitos

- Flutter y Dart instalados.
- Visual Studio Code.
- Extensiones Flutter y Dart.
- Android Studio y Android SDK para Android.
- Xcode para compilar iOS desde macOS.

## Como ejecutar un proyecto

Cada carpeta dentro de repos/ funciona como un proyecto Flutter independiente.

Ejemplo:

```bash
cd repos/catalog_endpoint_app
flutter pub get
flutter run
```

Para ejecutar en Chrome:

```bash
flutter run -d chrome
```

Para analizar el codigo:

```bash
flutter analyze
```

Para generar una APK:

```bash
flutter build apk --debug
```

## Adaptacion de una API

1. Revisar la documentacion en Swagger/OpenAPI.
2. Identificar el endpoint y el metodo HTTP.
3. Probar la respuesta con Swagger o Postman.
4. Identificar los atributos y tipos de datos del JSON.
5. Adaptar los DTO y modelos.
6. Implementar la conversion en el repositorio.
7. Mostrar la informacion en la interfaz.

## Arquitectura

Los proyectos separan responsabilidades siguiendo Clean Architecture:

- Presentation: interfaz y estado.
- Application: casos de uso.
- Domain: modelos y contratos.
- Infrastructure: APIs y almacenamiento local.
- Core: configuracion y servicios compartidos.

## Nota

Son plantillas de practica. Las URLs, atributos y operaciones deben adaptarse a la API solicitada en cada proyecto.
