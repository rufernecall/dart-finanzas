import 'dart:typed_data';
import 'package:dart_finanzas/services/image_optimizer/image_optimizer_base.dart';

/// Stub de respaldo por defecto (para evitar fallos de importaciones no resueltas).
class ImageOptimizerImpl implements ImageOptimizer {
  @override
  Future<Uint8List> compressImage(Uint8List bytes, String filePath, int maxWidth) async {
    // Retorna los bytes originales sin modificar como resguardo de seguridad
    return bytes;
  }
}
