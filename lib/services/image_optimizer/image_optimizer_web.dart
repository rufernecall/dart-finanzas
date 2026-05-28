import 'dart:js_interop';
import 'dart:typed_data';
import 'package:dart_finanzas/services/image_optimizer/image_optimizer_base.dart';

@JS('compressImageWithPica')
external JSPromise<JSUint8Array> _compressImageWithPica(JSUint8Array bytes, int maxWidth);

/// Implementación para plataformas WEB.
/// Se comunica con Pica v10.0.1 (cargado localmente en index.html) usando dart:js_interop
/// para compresión acelerada por GPU sin bloquear el Event Loop.
class ImageOptimizerImpl implements ImageOptimizer {
  @override
  Future<Uint8List> compressImage(Uint8List bytes, String filePath, int maxWidth) async {
    try {
      // 1. Convertir Uint8List a JSUint8Array de JavaScript (Cero copia - Compartido en memoria)
      final jsBytes = bytes.toJS;

      // 2. Invocar la función expuesta en window de index.html
      final JSPromise<JSUint8Array> resultPromise = _compressImageWithPica(jsBytes, maxWidth);

      // 3. Esperar la Promesa de JS y convertirla a JSUint8Array de Dart
      final JSUint8Array resultJsArray = await resultPromise.toDart;

      // 4. Retornar los bytes como Uint8List nativo de Dart
      return resultJsArray.toDart;
    } catch (e) {
      // Fallback al original si algo falla (ej. si el navegador carece de soporte Canvas)
      return bytes;
    }
  }
}
