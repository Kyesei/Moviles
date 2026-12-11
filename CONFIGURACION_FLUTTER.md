# Configuración de Flutter para otra computadora

## 1. Idea principal: el SDK pertenece a la computadora, no al proyecto

Una aplicación Flutter contiene el código Dart y los archivos de plataforma. El SDK de Flutter, Android SDK, Xcode y las cachés de paquetes se instalan/configuran en cada máquina. No guardes la ruta de tu SDK dentro del proyecto para que funcione en cualquier PC: cada usuario puede tenerlo en una carpeta distinta.

## 2. Windows: agregar Flutter a PATH

Supongamos que Flutter está instalado en `C:\src\flutter`. Cambia esa ruta por la ubicación real en tu equipo. La carpeta que se agrega a `Path` es `bin`:

```powershell
$flutterBin = 'C:\src\flutter\bin'
$env:Path = "$flutterBin;$env:Path"
flutter --version
flutter doctor -v
```

El primer bloque modifica `Path` solo para la ventana actual de PowerShell. Para dejarlo disponible en nuevas terminales:

```powershell
$flutterBin = 'C:\src\flutter\bin'
$userPath = [Environment]::GetEnvironmentVariable('Path', 'User')
if (($userPath -split ';') -notcontains $flutterBin) {
    [Environment]::SetEnvironmentVariable('Path', "$userPath;$flutterBin", 'User')
}
```

Cierra y vuelve a abrir PowerShell y VS Code. En VS Code también puedes indicar la ruta del SDK en `settings.json`:

```json
{
  "dart.flutterSdkPath": "C:\\src\\flutter"
}
```

No pegues literalmente `C:\src\flutter` si tu SDK está en otra ubicación.

## 3. macOS: agregar Flutter a PATH

Primero instala Flutter en la Mac y localiza la carpeta que contiene `bin`. En el ejemplo se supone que el SDK está en `$HOME/development/flutter`; si está en otro lugar, reemplaza esa ruta.

En la terminal zsh, abre `~/.zshrc` y agrega:

```bash
export PATH="$HOME/development/flutter/bin:$PATH"
```

Guarda el archivo, recarga la configuración y verifica:

```bash
source ~/.zshrc
flutter --version
flutter doctor -v
```

En VS Code para macOS también puedes establecer `dart.flutterSdkPath` apuntando a la carpeta raíz de Flutter (no a `bin`). La ruta es propia de esa Mac.

## 4. Dependencia Material UI usada por estas plantillas

Las plantillas declaran `material_ui` en `pubspec.yaml` y los archivos Dart importan `package:material_ui/material_ui.dart`. Esto sigue la migración oficial de Flutter: desde Flutter 3.50, `package:flutter/material.dart` está obsoleto y la biblioteca Material se distribuye como paquete independiente.

En la computadora destino, ejecuta desde la raíz de cada proyecto:

```bash
flutter --version
flutter pub get
flutter analyze
```

La dependencia `material_ui` 1.13.0 requiere Dart 3.13 o superior; estas plantillas declaran Dart `^3.13.5` en `pubspec.yaml`. Comprueba la versión de Dart que acompaña a Flutter en la Mac. Si Pub informa que el SDK no cumple las restricciones, no edites `package_config.json`: utiliza una versión de Flutter/Dart compatible y autorizada por el laboratorio o el curso.

Documentación oficial: https://docs.flutter.dev/release/breaking-changes/material-ui-and-cupertino-ui

## 5. Preparar una copia descargada desde GitHub o ZIP

En la carpeta raíz de cada proyecto ejecuta:

```bash
flutter pub get
flutter analyze
flutter devices
```

`flutter pub get` lee `pubspec.yaml` y `pubspec.lock`, descarga/resuelve paquetes y genera `.dart_tool/` para la computadora actual.

### Por qué `package_config.json` muestra rutas absolutas

`package_config.json` está dentro de `.dart_tool/`. Es un archivo generado que le indica a Dart dónde encuentra cada paquete en **esta instalación**. En Windows es normal que veas rutas como:

- `C:/Users/tu_usuario/Desktop/flutter/packages/flutter`
- `C:/Users/tu_usuario/AppData/Local/Pub/Cache/hosted/pub.dev/...`

En otra PC, otra cuenta de Windows o una Mac, esas rutas son diferentes. No las reemplaces manualmente: al ejecutar `flutter pub get` se crea un archivo nuevo con las ubicaciones locales.

### Archivos que sí/no deben ir a GitHub

| Archivo/carpeta | ¿Subir? | Motivo |
|---|---|---|
| `pubspec.yaml` | Sí | Declara nombre, SDK y dependencias directas. |
| `pubspec.lock` | Sí, en una app | Registra las versiones resueltas para reproducir el entorno. |
| `lib/` | Sí | Código fuente Dart de la aplicación. |
| `android/`, `ios/`, `web/`, `windows/` | Sí, si existen y forman parte del proyecto | Configuración de cada plataforma. |
| `.dart_tool/` | No | Datos generados y rutas de paquetes locales. |
| `build/` | No | Salidas de compilación que Flutter puede regenerar. |
| `.idea/` | Normalmente no | Configuración local del IDE. |
| `local.properties` de Android | No | Puede incluir rutas del SDK local. |

No borres `pubspec.lock` para “arreglar” rutas. Lo que necesitas es regenerar `.dart_tool` ejecutando `flutter pub get`.

## 6. Ejecutar en un simulador iOS desde una Mac

Para compilar y ejecutar en iPhone Simulator se necesita macOS y Xcode configurado. Windows no puede reemplazar Xcode ni ejecutar el simulador oficial de iOS.

Desde la raíz del proyecto en la Mac:

```bash
# Solo si el proyecto todavía no tiene la carpeta ios/.
flutter create --platforms=ios .

flutter pub get
open -a Simulator
flutter devices
flutter run -d <ID_DEL_SIMULADOR>
```

Reemplaza `<ID_DEL_SIMULADOR>` por el identificador exacto mostrado por `flutter devices`. La carpeta iOS se genera desde la Mac; no necesita contener rutas de Flutter de Windows. Si el proyecto usa plugins, sigue también los pasos que `flutter doctor -v` indique para Xcode y CocoaPods.

## 7. Ejecutar en Android

En Windows o macOS se puede usar un teléfono Android con depuración USB o un emulador Android. Conecta/inicia el dispositivo y consulta:

```bash
flutter devices
flutter run -d <ID_DEL_DISPOSITIVO>
```

En algunos casos necesitarás Android Studio, Android SDK, licencias aceptadas y controladores USB. Revisa `flutter doctor --android-licenses` y `flutter doctor -v` cuando el diagnóstico lo indique.
