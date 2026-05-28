import 'dart:typed_data';
import 'package:dart_finanzas/services/image_optimizer/image_optimizer_base.dart';

// Importaciones condicionales inteligentes en tiempo de compilación.
// Carga la versión Web con Pica v10 si compila para navegador,
// la versión Nativa con flutter_image_compress si compila para celular,
// y un stub de resguardo para otras plataformas o modo test.
import 'package:dart_finanzas/services/image_optimizer/image_optimizer_stub.dart'
    if (dart.library.js_interop) 'package:dart_finanzas/services/image_optimizer/image_optimizer_web.dart'
    if (dart.library.io) 'package:dart_finanzas/services/image_optimizer/image_optimizer_mobile.dart';

/// Servicio Orquestador Híbrido de Optimización de Imágenes.
/// Proporciona un único punto de entrada unificado y limpio para toda la aplicación.
class ImageOptimizerService implements ImageOptimizer {
  final ImageOptimizerImpl _impl = ImageOptimizerImpl();

  @override
  Future<Uint8List> compressImage(Uint8List bytes, String filePath, int maxWidth) {
    return _impl.compressImage(bytes, filePath, maxWidth);
  }
}
