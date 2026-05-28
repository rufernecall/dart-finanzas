import 'dart:typed_data';
import 'package:dio/dio.dart';

/// API CLIENT — DART EDGE CONNECTOR
/// Cliente HTTP de alto rendimiento para interactuar con el Worker de Cloudflare.
/// Gestiona la seguridad Zero-Trust, consultas atómicas y subidas optimizadas.
class ApiClient {
  final Dio _dio;
  final String _workerUrl;
  final String _clientId;
  String? _jwtToken;

  ApiClient({
    required String workerUrl,
    required String clientId,
    Dio? dio,
  })  : _workerUrl = workerUrl,
        _clientId = clientId,
        _dio = dio ?? Dio() {
    _inicializarDio();
  }

  /// Configurar opciones base e interceptores de seguridad
  void _inicializarDio() {
    _dio.options.baseUrl = _workerUrl;
    _dio.options.connectTimeout = const Duration(milliseconds: 10000);
    _dio.options.receiveTimeout = const Duration(milliseconds: 15000);

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          // 🛡️ CAPA 1: EDGE SECURITY HEADERS
          options.headers['x-client-id'] = _clientId;
          if (_jwtToken != null && _jwtToken!.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $_jwtToken';
          }
          options.headers['Content-Type'] = 'application/json';
          return handler.next(options);
        },
        onError: (DioException e, handler) {
          // Centralizador de logs de red
          print('❌ [API Client Error] URL: ${e.requestOptions.path} | MSG: ${e.message}');
          return handler.next(e);
        },
      ),
    );
  }

  /// Actualizar el JWT Token de Firebase tras iniciar/renovar sesión
  void actualizarToken(String? token) {
    _jwtToken = token;
  }

  /// 🔌 POST /db/query — Ejecutar SQL atómico con aislamiento de Tenant
  Future<Map<String, dynamic>> queryD1(String sql, {List<dynamic>? args}) async {
    try {
      final response = await _dio.post(
        '/db/query',
        data: {
          'sql': sql,
          if (args != null) 'args': args,
        },
      );
      return response.data as Map<String, dynamic>;
    } catch (e) {
      rethrow;
    }
  }

  /// 🔌 POST /db/batch — Ejecutar transacciones SQL agrupadas (Atomic SQLite)
  Future<Map<String, dynamic>> batchD1(List<Map<String, dynamic>> queries) async {
    try {
      final response = await _dio.post(
        '/db/batch',
        data: {
          'queries': queries,
        },
      );
      return response.data as Map<String, dynamic>;
    } catch (e) {
      rethrow;
    }
  }

  /// 🔌 POST /db/pull — Descarga de deltas selectiva (Selective Pull)
  /// payload: { "tables": [ { "name": "tabla", "lastSync": "timestamp" } ] }
  Future<Map<String, dynamic>> pullD1(List<Map<String, dynamic>> tables) async {
    try {
      final response = await _dio.post(
        '/db/pull',
        data: {
          'tables': tables,
        },
      );
      return response.data as Map<String, dynamic>;
    } catch (e) {
      rethrow;
    }
  }

  /// 💱 GET /api/utils/exchange-rate — Obtener tipo de cambio SBS oficial diario
  Future<Map<String, dynamic>> getExchangeRate() async {
    try {
      final response = await _dio.get('/api/utils/exchange-rate');
      return response.data as Map<String, dynamic>;
    } catch (e) {
      rethrow;
    }
  }

  /// 📸 POST /api/utils/parse-receipt — Mapeo inteligente de comprobantes vía Gemini
  Future<Map<String, dynamic>> parseReceipt(String base64Image) async {
    try {
      final response = await _dio.post(
        '/api/utils/parse-receipt',
        data: {
          'image': base64Image,
        },
      );
      return response.data as Map<String, dynamic>;
    } catch (e) {
      rethrow;
    }
  }

  /// 📸 PUT /upload/:key — Subida de comprobantes a R2 por stream de alta eficiencia
  /// Realiza un HEAD previo para evitar subir duplicados si la clave hash ya existe.
  Future<Map<String, dynamic>> uploadToR2(String key, Uint8List fileBytes, String contentType) async {
    try {
      // 🧠 DEDUPLICACIÓN INTELIGENTE (Check-Before-Upload)
      // Realizamos una petición rápida HEAD a la llave
      try {
        final headResponse = await _dio.head('/file/$key');
        if (headResponse.statusCode == 200) {
          // El archivo ya existe en R2 (deduplicación exitosa)
          // Obtenemos la URL del CDN servida
          final publicUrl = headResponse.headers.value('x-public-url') ?? '';
          return {
            'success': true,
            'key': key,
            'url': publicUrl.isNotEmpty ? publicUrl : '${_dio.options.baseUrl}/file/$key',
            'cached': true,
          };
        }
      } catch (headError) {
        // Un error 404 es lo esperado: significa que la clave hash no existe y debemos subirla.
      }

      // MAGIA DE STREAMS: Subir bytes de forma pura usando las opciones de stream de Dio
      final response = await _dio.put(
        '/upload/$key',
        data: Stream.fromIterable([fileBytes]),
        options: Options(
          headers: {
            'Content-Type': contentType,
            'Content-Length': fileBytes.length,
          },
        ),
      );

      return response.data as Map<String, dynamic>;
    } catch (e) {
      rethrow;
    }
  }
}
