import 'dart:typed_data';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:dart_finanzas/services/image_optimizer/image_optimizer_base.dart';

/// Implementación para plataformas MÓVILES (Android/iOS).
/// Delega la compresión al codificador de hardware nativo del OS (TurboJPEG / CoreImage)
/// en un hilo secundario nativo (C++) sin bloquear el hilo reactivo de Flutter.
class ImageOptimizerImpl implements ImageOptimizer {
  @override
  Future<Uint8List> compressImage(Uint8List bytes, String filePath, int maxWidth) async {
    try {
      // 1. Comprimir archivo físico original a formato de alta compresión WebP al 80% calidad
      final result = await FlutterImageCompress.compressWithFile(
        filePath,
        minWidth: maxWidth,
        minHeight: maxWidth,
        quality: 80,
        format: CompressFormat.webp,
      );

      return result ?? bytes;
    } catch (e) {
      // Fallback de resguardo al original si ocurre algún fallo
      return bytes;
    }
  }
}
