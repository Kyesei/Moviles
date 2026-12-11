# catalog_onboarding_app — plantilla para onboarding y navegación inicial

## ¿Qué hace esta plantilla?

Muestra un recorrido de introducción con varias páginas, indicador de avance y botones para saltar o continuar. Al terminar abre un formulario visual de inicio de sesión y, desde este, una pantalla principal de ejemplo.

Sirve para un caso que solicite onboarding, introducción de funcionalidades o una secuencia inicial de pantallas. El login incluido es visual: no consulta un API ni valida credenciales contra un backend.

## Flujo de navegación

```text
main.dart → OnboardingPage → LoginPage → MainPage
                  ↘ Saltar / Siguiente / Comenzar
```

## Archivos principales

| Archivo | Responsabilidad | Qué adaptar |
|---|---|---|
| `lib/main.dart` | Configura el tema y selecciona la pantalla inicial. | Define si la app siempre muestra onboarding o si debe recordar que ya se completó. |
| `features/onboarding/onboarding_page.dart` | Muestra las páginas con `PageView`, indicador, saltar y continuar. | Número de páginas, títulos, descripciones, iconos e imágenes. |
| `features/auth/login_page.dart` | Formulario visual de correo y contraseña. | Validaciones y petición `POST` si el examen exige autenticación real. |
| `features/main/main_page.dart` | Pantalla principal posterior al login. | Sustituir pestañas de ejemplo por las pantallas que pide el caso. |
| `core/theme.dart` | Define colores y estilos Material. | Personalizar identidad visual sin cambiar la lógica de navegación. |

## Qué reutilizar de los proyectos de ejemplo

La referencia principal es **`book_app`**:

- `lib/features/onboarding/onboarding_page.dart`: estructura de introducción y transición al login.
- `lib/features/auth/login_page.dart`: campos de entrada, control de contraseña y navegación.
- `lib/features/main/main_page.dart`: pantalla principal y navegación inferior.
- `lib/main.dart` y `lib/core/theme.dart`: punto de entrada y tema visual.

Esta plantilla mantiene una versión genérica de ese recorrido, con `PageView` y textos que debes reemplazar.

## Personalizar el contenido

1. Abre `features/onboarding/onboarding_page.dart`.
2. Modifica la lista `pages`: cada `OnboardingData` incluye `title`, `description` e `icon`.
3. Para agregar o quitar una página, agrega o elimina un elemento de la lista; el indicador y `PageView.builder` utilizan su longitud.
4. Si deseas imágenes, incorpora assets en una carpeta como `assets/images/`, decláralos en `pubspec.yaml` y cambia el widget `Icon` por `Image.asset`.
5. Ajusta los textos, colores y botones al objetivo de la aplicación.

## ¿El onboarding debe mostrarse solo una vez?

Actualmente, se muestra cada vez que la app inicia porque `main.dart` establece `OnboardingPage` como pantalla inicial. Si el enunciado exige mostrarlo solo en la primera ejecución:

1. Agrega la dependencia `shared_preferences` en `pubspec.yaml`.
2. Al finalizar o saltar el onboarding, guarda un booleano, por ejemplo `onboardingCompleted = true`.
3. Al arrancar `main.dart`, lee ese valor antes de decidir entre `OnboardingPage` y `LoginPage`.
4. Prueba ambos escenarios: primera apertura y apertura posterior.

## ¿El login es real?

No. `LoginPage.signIn()` solo comprueba que los campos no estén vacíos y navega a `MainPage`. Si el enunciado pide autenticación, debes consultar Swagger y agregar el endpoint correspondiente: método, cuerpo JSON, headers, token, códigos de respuesta y mensajes de error. La guía `GUIA_API_Y_JSON.md` explica cómo inspeccionar el contrato.

No almacenes contraseñas en texto plano ni subas credenciales o tokens al repositorio.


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

## Limitaciones

- No implementa backend, autenticación real ni persistencia de sesión.
- El onboarding se vuelve a mostrar al reiniciar, hasta que agregues una marca persistente.
- `MainPage` es un punto de partida visual, no una aplicación de negocio completa.
- No incluye API, SQLite, favoritos ni carrito.
