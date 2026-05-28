import 'dart:typed_data';

/// Interfaz base para el optimizador híbrido de imágenes.
abstract class ImageOptimizer {
  Future<Uint8List> compressImage(Uint8List bytes, String filePath, int maxWidth);
}
