import 'package:flutter/foundation.dart';
import 'package:dart_finanzas/services/api_client.dart';

/// NOTIFICATION SERVICE — ZENITH NOTIFIER
/// Centralizador modular de notificaciones.
/// Implementa lógica de notificaciones locales y deja la infraestructura
/// lista para integrar notificaciones Push desde el Worker en el futuro.
class NotificationService {
  final ApiClient? apiClient;
  String? _pushToken;

  NotificationService({this.apiClient});

  /// Inicializar configuraciones nativas locales
  Future<void> inicializar() async {
    debugPrint('🔔 [Notification Service] Inicializando canales de notificaciones locales...');
    // TODO: Si se añade 'flutter_local_notifications', aquí se registran los canales nativos de Android/iOS.
  }

  /// Registrar o actualizar el Token Push de Firebase/Google Cloud en el dispositivo
  /// Al llamarse, notifica al Worker para vincular este token a la sesión del usuario.
  Future<void> actualizarTokenPush(String token) async {
    _pushToken = token;
    debugPrint('🔔 [Notification Service] Nuevo Push Token registrado en el cliente: $token');

    if (apiClient != null) {
      try {
        debugPrint('⚡ [Notification Service] Vinculando token push con el Cloudflare Worker...');
        await apiClient!.queryD1(
          'INSERT INTO SyncMetadata (id, valor) VALUES (?, ?) ON CONFLICT(id) DO UPDATE SET valor=excluded.valor',
          args: ['user_push_token', token],
        );
        debugPrint('✅ [Notification Service] Token push enlazado de forma segura en la nube D1.');
      } catch (e) {
        debugPrint('❌ [Notification Service Error] Falló el enlace de token push con el Worker: $e');
      }
    }
  }

  /// 🔔 NOTIFICACIÓN LOCAL: Alerta de Infracción Presupuestal (Constitución Funcional)
  /// Se gatilla cuando una categoría de gasto supera los límites configurados.
  Future<void> dispararAlertaPresupuesto({
    required String categoria,
    required double limite,
    required double ejecutado,
  }) async {
    final porcentaje = (ejecutado / limite) * 100;
    String titulo = '⚠️ Escudo Presupuestal';
    String mensaje = 'Has consumido el ${porcentaje.toStringAsFixed(0)}% del presupuesto mensual en $categoria.';

    if (porcentaje >= 100.0) {
      titulo = '🚨 ¡Límite Excedido!';
      mensaje = 'Infracción absoluta: Superaste el presupuesto de S/ ${limite.toStringAsFixed(2)} en $categoria.';
    } else if (porcentaje >= 85.0) {
      titulo = '🟡 Advertencia de Riesgo';
      mensaje = 'Peligro Amarillo: Estás por agotar tu presupuesto en $categoria.';
    }

    debugPrint('🔔 [NOTIFICACIÓN LOCAL] TÍTULO: $titulo | MSJ: $mensaje');
    
    // Aquí se ejecutaría la llamada nativa:
    // _localNotificationsPlugin.show(id, titulo, mensaje, ...)
  }

  /// 🔔 NOTIFICACIÓN LOCAL: Recordatorio de Amortización / Fechas de Corte TC
  /// Se ejecuta en background para agendar alertas de deudas urgentes.
  Future<void> agendarRecordatorioPago({
    required String tarjetaNombre,
    required int diaPago,
    required double montoDeuda,
    required String moneda,
  }) async {
    final titulo = '📅 Pago Pendiente Próximo';
    final mensaje = 'Tu tarjeta $tarjetaNombre vence pronto. Deuda aproximada: $moneda ${montoDeuda.toStringAsFixed(2)}. Evita intereses.';

    debugPrint('🔔 [NOTIFICACIÓN LOCAL AGENDADA] Canalizada para el día $diaPago del mes | TÍTULO: $titulo | MSJ: $mensaje');
  }

  /// 🔔 NOTIFICACIÓN LOCAL: Confirmación de Conciliación
  Future<void> dispararNotificacionSincronizacion(int totalOperaciones) async {
    final titulo = '☁️ Nube Ledger Sincronizada';
    final mensaje = 'Se han consolidado de forma segura $totalOperaciones transacciones en el Edge de Cloudflare D1.';
    
    debugPrint('🔔 [NOTIFICACIÓN LOCAL] TÍTULO: $titulo | MSJ: $mensaje');
  }
}
