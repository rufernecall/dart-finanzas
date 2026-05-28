import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';
import 'package:drift/drift.dart'; 
import 'package:dart_finanzas/models/modelos.dart' as Models;
import 'package:dart_finanzas/db/database.dart';

import 'package:dart_finanzas/services/api_client.dart';

/// DATA SERVICE — DART CORE INTEGRITY
/// Gestor de datos unificado. Maneja memoria reactiva, sincronización
/// asíncrona en batches con Cloudflare y base de datos local.
class DataService {
  final AppDatabase database;
  final ApiClient? apiClient;
  String? _currentUserToken;

  // --- ESTADO DE SINCRONIZACIÓN REACTIVO ---
  final ValueNotifier<String> syncStatus = ValueNotifier<String>('OFFLINE');

  // --- STREAMS DE MEMORIA REACTIVA (CONTENEDORES EN MEMORIA) ---
  final ValueNotifier<List<Models.Cuenta>> cuentasList = ValueNotifier<List<Models.Cuenta>>([]);
  final ValueNotifier<List<Models.Transaccion>> transaccionesList = ValueNotifier<List<Models.Transaccion>>([]);
  final ValueNotifier<List<Models.Prestamo>> prestamosList = ValueNotifier<List<Models.Prestamo>>([]);

  // Instancia única del generador de UUIDs
  final _uuid = const Uuid();

  DataService({required this.database, this.apiClient}) {
    // _cargarDatosDesdeDB();
  }

  Future<void> inicializar() async {
    await _cargarDatosDesdeDB();
  }

  /// Establecer token de Google/Firebase autenticado y sincronizar cambios deltas
  void iniciarSesionUsuario(String token) {
    _currentUserToken = token;
    apiClient?.actualizarToken(token);
    syncStatus.value = 'CONECTADO';
    debugPrint('ℹ️ [Sync Engine] Sesión iniciada. Disparando motor de sincronización de segundo plano...');
    sincronizarDeltasConWorker();
  }

  /// Cerrar sesión y forzar modo local offline
  void cerrarSesionUsuario() {
    _currentUserToken = null;
    apiClient?.actualizarToken(null);
    syncStatus.value = 'OFFLINE';
    debugPrint('ℹ️ [Sync Engine] Sesión cerrada. Retornando a modo local puro.');
  }

  bool get estaLogueado => _currentUserToken != null && apiClient != null;


  /// Cargar datos almacenados localmente de Drift en los streams reactivos
  Future<void> _cargarDatosDesdeDB() async {
    try {
      // 1. Cargar Cuentas locales de Drift
      final listCuentas = await (database.select(database.cuentas)..where((t) => t.eliminadoEn.isNull())).get();
      if (listCuentas.isNotEmpty) {
        cuentasList.value = listCuentas.map((c) => Models.Cuenta(
          id: c.id,
          nombre: c.nombre,
          icono: c.icono,
          moneda: c.moneda,
          tipo: c.tipo,
          saldoActual: c.saldoActual,
          saldoDisponible: c.saldoDisponible,
          lineaCredito: c.lineaCredito,
          deudaTotal: c.deudaTotal,
          deudaPEN: c.deudaPEN,
          deudaUSD: c.deudaUSD,
          tea: c.tea,
          tcea: c.tcea,
          diaCorte: c.diaCorte,
          diaPago: c.diaPago,
          creadoEn: c.creadoEn,
        )).toList();
      }

      // 2. Cargar Transacciones locales de Drift
      final listTx = await (database.select(database.transacciones)..where((t) => t.eliminadoEn.isNull())).get();
      if (listTx.isNotEmpty) {
        transaccionesList.value = listTx.map((t) => Models.Transaccion(
          id: t.id,
          tipo: t.tipo,
          monto: t.monto,
          moneda: t.moneda,
          descripcion: t.descripcion,
          fecha: t.fecha,
          estado: t.estado,
          idCuentaOrigen: t.idCuentaOrigen,
          idCuentaDestino: t.idCuentaDestino,
          idCategoria: t.idCategoria,
          esCompraCuotas: t.esCompraCuotas,
          creadoEn: t.creadoEn ?? DateTime.now().toUtc().toIso8601String(),
        )).toList();
      }
    } catch (e) {
      print('❌ [Drift Load Error] Omitiendo carga inicial: $e');
    }
  }

  // Getters auxiliares para emular reactividad fluida
  List<Models.Cuenta> cuentas() => cuentasList.value;
  List<Models.Transaccion> transaccionesRecientes() => transaccionesList.value;
  List<Models.Prestamo> prestamosTotal() => prestamosList.value;


  // Envoltorio utilitario para redondeo a dos decimales y mitigar desborde de floats
  double _round(double val) => (val * 100).roundToDouble() / 100;

  // --- MÉTODOS DE CÁLCULO FINANCIERO (USADOS POR EL ENGINE) ---

  double totalLiquidezPEN() {
    // Suma cuentas de tipo Debito/Ahorros/Efectivo (tipos 1, 2, 3, 4) convertidas a PEN
    double total = 0.0;
    for (final c in cuentas()) {
      if (c.tipo != 5) { // 5 es Pasivo/Crédito
        total = _round(total + convertirAPEN(c.saldoActual, c.moneda, 'COMPRA'));
      }
    }
    return _round(total);
  }

  double totalDeudaTCPEN() {
    // Suma deudas de tarjetas de crédito (tipo 5) convertidas a PEN
    double total = 0.0;
    for (final c in cuentas()) {
      if (c.tipo == 5) {
        // En créditos, los saldos deudores se guardan consolidando saldos
        total = _round(total + convertirAPEN(c.deudaTotal, c.moneda, 'VENTA'));
      }
    }
    return _round(total);
  }

  double convertirAPEN(double monto, String moneda, String tipoCambio) {
    final cleanMonto = _round(monto);
    if (moneda.toUpperCase() == 'PEN') return cleanMonto;

    // TODO: Integrar con la tabla local de tipo de cambio (Cotizacion)
    // De momento, aplicamos un tipo de cambio estándar de resguardo (3.75)
    const tipoCambioEstandar = 3.75;
    return _round(cleanMonto * tipoCambioEstandar);
  }

  String generarId() {
    return _uuid.v4();
  }

  // --- PIPELINES DE PERSISTENCIA Y AJUSTE DE SALDOS (PROVISIONALES) ---

  Future<void> procesarOperacion(Models.Transaccion tx) async {
    // 1. Añadir/Actualizar en la lista en memoria (Mantenimiento de estado)
    final roundedTx = tx.copyWith(monto: _round(tx.monto));
    final lista = List<Models.Transaccion>.from(transaccionesList.value);
    lista.removeWhere((t) => t.id == roundedTx.id);
    lista.add(roundedTx);
    transaccionesList.value = lista;

    // 2. Persistir de forma real en la base de datos Drift local marcando como pendiente de sincronizar (1)
    try {
      final companion = TransaccionesCompanion(
        id: Value(roundedTx.id),
        tipo: Value(roundedTx.tipo),
        monto: Value(roundedTx.monto),
        moneda: Value(roundedTx.moneda),
        descripcion: Value(roundedTx.descripcion),
        fecha: Value(roundedTx.fecha),
        estado: Value(roundedTx.estado),
        idCuentaOrigen: Value(roundedTx.idCuentaOrigen),
        idCuentaDestino: Value(roundedTx.idCuentaDestino),
        idCategoria: Value(roundedTx.idCategoria),
        esCompraCuotas: Value(roundedTx.esCompraCuotas),
        creadoEn: Value(roundedTx.creadoEn),
        pendienteSincronizar: const Value(1),
      );
      await database.into(database.transacciones).insertOnConflictUpdate(companion);
    } catch (e) {
      debugPrint('❌ [Drift Save Transaction Error] Error al persistir transacción localmente: $e');
    }

    // 3. Procesar el impacto real en los saldos de las cuentas vinculadas
    await procesarImpactoSaldos(roundedTx);

    // 4. Intentar sincronizar en segundo plano si hay sesión activa
    if (estaLogueado) {
      sincronizarDeltasConWorker();
    }
  }

  Future<void> procesarImpactoSaldos(Models.Transaccion tx) async {
    final tipo = tx.tipo;
    final monto = _round(tx.monto);

    // Encontrar cuenta de origen
    if (tx.idCuentaOrigen != null) {
      final lista = List<Models.Cuenta>.from(cuentasList.value);
      final idx = lista.indexWhere((c) => c.id == tx.idCuentaOrigen);
      if (idx != -1) {
        final c = lista[idx];
        double nuevoSaldoActual = c.saldoActual;
        double nuevoSaldoDisponible = c.saldoDisponible;

        if (tipo == 2) { // Gasto
          nuevoSaldoActual = _round(nuevoSaldoActual - monto);
          nuevoSaldoDisponible = _round(nuevoSaldoDisponible - monto);
        } else if (tipo == 1) { // Ingreso
          nuevoSaldoActual = _round(nuevoSaldoActual + monto);
          nuevoSaldoDisponible = _round(nuevoSaldoDisponible + monto);
        }

        final updatedCuenta = c.copyWith(
          saldoActual: nuevoSaldoActual,
          saldoDisponible: nuevoSaldoDisponible,
        );
        lista[idx] = updatedCuenta;
        cuentasList.value = lista;

        // Persistir cambio de saldo en Drift local marcando como pendiente de sincronizar (1)
        try {
          final companion = CuentasCompanion(
            id: Value(updatedCuenta.id),
            nombre: Value(updatedCuenta.nombre),
            icono: Value(updatedCuenta.icono),
            moneda: Value(updatedCuenta.moneda),
            tipo: Value(updatedCuenta.tipo),
            saldoActual: Value(updatedCuenta.saldoActual),
            saldoDisponible: Value(updatedUpdatedCuentaDisponible(updatedCuenta)),
            lineaCredito: Value(updatedCuenta.lineaCredito),
            deudaTotal: Value(updatedCuenta.deudaTotal),
            deudaPEN: Value(updatedCuenta.deudaPEN),
            deudaUSD: Value(updatedCuenta.deudaUSD),
            creadoEn: Value(updatedCuenta.creadoEn),
            pendienteSincronizar: const Value(1),
          );
          await database.into(database.cuentas).insertOnConflictUpdate(companion);
        } catch (e) {
          debugPrint('❌ [Drift Save Balance Error] Error al persistir cuenta localmente: $e');
        }
      }
    }

    // Encontrar cuenta de destino (para traslados/transferencias)
    if (tipo == 3 && tx.idCuentaDestino != null) { // 3 = Traslado
      final lista = List<Models.Cuenta>.from(cuentasList.value);
      final idx = lista.indexWhere((c) => c.id == tx.idCuentaDestino);
      if (idx != -1) {
        final c = lista[idx];
        final updatedCuenta = c.copyWith(
          saldoActual: _round(c.saldoActual + monto),
          saldoDisponible: _round(c.saldoDisponible + monto),
        );
        lista[idx] = updatedCuenta;
        cuentasList.value = lista;

        // Persistir cambio de saldo en Drift local marcando como pendiente de sincronizar (1)
        try {
          final companion = CuentasCompanion(
            id: Value(updatedCuenta.id),
            nombre: Value(updatedCuenta.nombre),
            icono: Value(updatedCuenta.icono),
            moneda: Value(updatedCuenta.moneda),
            tipo: Value(updatedCuenta.tipo),
            saldoActual: Value(updatedCuenta.saldoActual),
            saldoDisponible: Value(updatedCuenta.saldoDisponible),
            lineaCredito: Value(updatedCuenta.lineaCredito),
            deudaTotal: Value(updatedCuenta.deudaTotal),
            deudaPEN: Value(updatedCuenta.deudaPEN),
            deudaUSD: Value(updatedCuenta.deudaUSD),
            creadoEn: Value(updatedCuenta.creadoEn),
            pendienteSincronizar: const Value(1),
          );
          await database.into(database.cuentas).insertOnConflictUpdate(companion);
        } catch (e) {
          debugPrint('❌ [Drift Save Destination Balance Error] $e');
        }
      }
    }
  }

  /// MOTOR DE SINCRONIZACIÓN DE SEGUNDO PLANO (OFFLINE-FIRST)
  /// Lee lotes de deltas locales pendientes de sincronizar y los sube en batch a D1
  Future<void> sincronizarDeltasConWorker() async {
    if (!estaLogueado) return;

    try {
      syncStatus.value = 'SINCRONIZANDO';

      // 1. Filtrar transacciones pendientes
      final txPendientes = await (database.select(database.transacciones)
            ..where((t) => t.pendienteSincronizar.equals(1)))
          .get();

      // 2. Filtrar cuentas pendientes
      final cPendientes = await (database.select(database.cuentas)
            ..where((c) => c.pendienteSincronizar.equals(1)))
          .get();

      if (txPendientes.isEmpty && cPendientes.isEmpty) {
        syncStatus.value = 'SINC_OK';
        return;
      }

      debugPrint('⚡ [Sync Engine] Subiendo ${txPendientes.length} transacciones y ${cPendientes.length} cuentas pendientes al Worker...');

      // Construir payload agrupado en batch SQL compatible con Worker D1
      final List<Map<String, dynamic>> queriesBatch = [];

      for (final tx in txPendientes) {
        queriesBatch.add({
          'sql': 'INSERT INTO Transacciones (id, tipo, monto, moneda, descripcion, fecha, estado, idCuentaOrigen, idCuentaDestino, idCategoria, esCompraCuotas, creadoEn) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) ON CONFLICT(id) DO UPDATE SET tipo=excluded.tipo, monto=excluded.monto, estado=excluded.estado',
          'args': [tx.id, tx.tipo, tx.monto, tx.moneda, tx.descripcion, tx.fecha, tx.estado, tx.idCuentaOrigen, tx.idCuentaDestino, tx.idCategoria, tx.esCompraCuotas ? 1 : 0, tx.creadoEn]
        });
      }

      for (final c in cPendientes) {
        queriesBatch.add({
          'sql': 'INSERT INTO Cuentas (id, nombre, icono, moneda, tipo, saldoActual, saldoDisponible, lineaCredito, deudaTotal, deudaPEN, deudaUSD, creadoEn) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?) ON CONFLICT(id) DO UPDATE SET saldoActual=excluded.saldoActual, saldoDisponible=excluded.saldoDisponible',
          'args': [c.id, c.nombre, c.icono, c.moneda, c.tipo, c.saldoActual, c.saldoDisponible, c.lineaCredito, c.deudaTotal, c.deudaPEN, c.deudaUSD, c.creadoEn]
        });
      }

      // Enviar transacciones agrupadas atómicamente por red al Worker D1
      final response = await apiClient!.batchD1(queriesBatch);

      if (response['success'] == true) {
        // Actualizar estado local a sincronizado (0) en SQLite
        await database.transaction(() async {
          for (final tx in txPendientes) {
            await (database.update(database.transacciones)
                  ..where((t) => t.id.equals(tx.id)))
                .write(const TransaccionesCompanion(pendienteSincronizar: Value(0)));
          }
          for (final c in cPendientes) {
            await (database.update(database.cuentas)
                  ..where((co) => co.id.equals(c.id)))
                .write(const CuentasCompanion(pendienteSincronizar: Value(0)));
          }
        });

        debugPrint('✅ [Sync Engine] Lote sincronizado con Cloudflare D1 de forma exitosa.');
        syncStatus.value = 'SINC_OK';
      } else {
        syncStatus.value = 'ERROR';
      }
    } catch (e) {
      debugPrint('❌ [Sync Engine Error] Falló sincronización asíncrona: $e');
      syncStatus.value = 'ERROR';
    }
  }

  /// 🔌 SELECTIVE PULL: Descargar cambios desde D1 e insertarlos en el SQLite local
  Future<void> descargarDeltasDesdeWorker() async {
    if (!estaLogueado) return;

    try {
      syncStatus.value = 'DESCARGANDO';
      debugPrint('⚡ [Sync Engine] Iniciando descarga selectiva (Pull) desde Cloudflare D1...');

      // Consultar deltas del Worker. Se envían los metadatos de sincronización
      final response = await apiClient!.pullD1([
        {'name': 'Cuentas', 'lastSync': '1970-01-01T00:00:00.000Z'},
        {'name': 'Transacciones', 'lastSync': '1970-01-01T00:00:00.000Z'},
      ]);

      if (response['success'] == true && response['data'] != null) {
        final dataMap = response['data'] as Map<String, dynamic>;

        // 1. Procesar cuentas recibidas
        if (dataMap['Cuentas'] != null) {
          final List cuentasRaw = dataMap['Cuentas'];
          await database.transaction(() async {
            for (final cMap in cuentasRaw) {
              final c = Models.Cuenta.fromJson(cMap);
              final companion = CuentasCompanion(
                id: Value(c.id),
                nombre: Value(c.nombre),
                icono: Value(c.icono),
                moneda: Value(c.moneda),
                tipo: Value(c.tipo),
                saldoActual: Value(c.saldoActual),
                saldoDisponible: Value(c.saldoDisponible),
                lineaCredito: Value(c.lineaCredito),
                deudaTotal: Value(c.deudaTotal),
                deudaPEN: Value(c.deudaPEN),
                deudaUSD: Value(c.deudaUSD),
                creadoEn: Value(c.creadoEn),
                pendienteSincronizar: const Value(0),
              );
              await database.into(database.cuentas).insertOnConflictUpdate(companion);
            }
          });
        }

        // 2. Procesar transacciones recibidas
        if (dataMap['Transacciones'] != null) {
          final List txsRaw = dataMap['Transacciones'];
          await database.transaction(() async {
            for (final txMap in txsRaw) {
              final tx = Models.Transaccion.fromJson(txMap);
              final companion = TransaccionesCompanion(
                id: Value(tx.id),
                tipo: Value(tx.tipo),
                monto: Value(tx.monto),
                moneda: Value(tx.moneda),
                descripcion: Value(tx.descripcion),
                fecha: Value(tx.fecha),
                estado: Value(tx.estado),
                idCuentaOrigen: Value(tx.idCuentaOrigen),
                idCuentaDestino: Value(tx.idCuentaDestino),
                idCategoria: Value(tx.idCategoria),
                esCompraCuotas: Value(tx.esCompraCuotas),
                creadoEn: Value(tx.creadoEn),
                pendienteSincronizar: const Value(0),
              );
              await database.into(database.transacciones).insertOnConflictUpdate(companion);
            }
          });
        }

        // Refrescar reactividad en memoria volviendo a cargar desde la DB local
        await _cargarDatosDesdeDB();
        syncStatus.value = 'SINC_OK';
        debugPrint('✅ [Sync Engine] Descarga inicial de D1 exitosa. UI refrescada.');
      } else {
        syncStatus.value = 'ERROR';
      }
    } catch (e) {
      debugPrint('❌ [Sync Engine Pull Error] Falló pull selectivo: $e');
      syncStatus.value = 'ERROR';
    }
  }

  double updatedUpdatedCuentaDisponible(Models.Cuenta c) => c.saldoDisponible;


  Future<void> guardarPrestamo(Models.Prestamo p) async {
    final cleanP = p.copyWith(
      montoOriginal: _round(p.montoOriginal),
      saldoPendiente: _round(p.saldoPendiente),
      interesesAcumulados: p.interesesAcumulados != null ? _round(p.interesesAcumulados!) : null,
    );
    final lista = List<Models.Prestamo>.from(prestamosList.value);
    lista.removeWhere((item) => item.id == cleanP.id);
    lista.add(cleanP);
    prestamosList.value = lista;
  }

  Future<void> eliminarPrestamo(String id) async {
    final lista = List<Models.Prestamo>.from(prestamosList.value);
    lista.removeWhere((p) => p.id == id);
    prestamosList.value = lista;
  }

  /// PERSISTIR CUENTA DE MANERA REAL EN SQLITE
  Future<void> guardarCuenta(Models.Cuenta c) async {
    final cleanC = c.copyWith(
      saldoActual: _round(c.saldoActual),
      saldoDisponible: _round(c.saldoDisponible),
      lineaCredito: _round(c.lineaCredito),
      deudaTotal: _round(c.deudaTotal),
      deudaPEN: _round(c.deudaPEN),
      deudaUSD: _round(c.deudaUSD),
    );

    // Actualizar lista reactiva en memoria
    final lista = List<Models.Cuenta>.from(cuentasList.value);
    lista.removeWhere((item) => item.id == cleanC.id);
    lista.add(cleanC);
    cuentasList.value = lista;

    try {
      final companion = CuentasCompanion(
        id: Value(cleanC.id),
        nombre: Value(cleanC.nombre),
        icono: Value(cleanC.icono),
        moneda: Value(cleanC.moneda),
        tipo: Value(cleanC.tipo),
        saldoActual: Value(cleanC.saldoActual),
        saldoDisponible: Value(cleanC.saldoDisponible),
        lineaCredito: Value(cleanC.lineaCredito),
        deudaTotal: Value(cleanC.deudaTotal),
        deudaPEN: Value(cleanC.deudaPEN),
        deudaUSD: Value(cleanC.deudaUSD),
        creadoEn: Value(cleanC.creadoEn),
        pendienteSincronizar: const Value(1),
      );
      await database.into(database.cuentas).insertOnConflictUpdate(companion);
    } catch (e) {
      debugPrint('❌ [Drift Save Cuenta Error] $e');
    }
  }
}
