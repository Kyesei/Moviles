# Cambios de la versión 2

- Se migraron las importaciones Material a `package:material_ui/material_ui.dart`.
- Se agregó `material_ui` a los `pubspec.yaml`.
- Los encabezados explicativos Dart usan `//` para no activar el aviso `dangling_library_doc_comments`; se mantienen los comentarios didácticos en español.
- Se amplió la documentación de compatibilidad entre versiones de Flutter y el procedimiento de descarga de dependencias en otra computadora.

Después de actualizar los proyectos existentes, ejecuta `flutter pub get` y `flutter analyze` en cada uno. La validación final debe realizarse también en la Mac donde se ejecutará para iOS, porque allí se usa el SDK y las herramientas instaladas en esa máquina.
