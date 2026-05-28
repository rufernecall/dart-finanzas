// conexion.dart
export 'conexion_no_soportada.dart'
    if (dart.library.ffi) 'conexion_nativa.dart'
    if (dart.library.js_interop) 'conexion_web.dart';
