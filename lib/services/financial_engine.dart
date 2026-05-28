import 'package:dart_finanzas/models/modelos.dart' as M;
import 'package:dart_finanzas/services/data_service.dart';

/// FINANCIAL ENGINE v18.0 - DART EDGE INTEGRITY
/// Orquestador de lógica bimonetaria y amortización.
/// Traducido con tipado estricto nulo (Null Safety) y optimizaciones en memoria.
class FinancialEngine {
  final DataService data;

  FinancialEngine({required this.data});

  // Envoltorio de redondeo estricto para mitigar derivas de coma flotante de D1
  double _round(double val) => (val * 100).roundToDouble() / 100;

  // --- KPIs CONSOLIDADOS (REACTIVOS MEDIANTE GETTERS) ---

  double get netWorth {
    final liquidez = _round(data.totalLiquidezPEN());
    final deudaTC = _round(data.totalDeudaTCPEN());

    // Préstamos con estado 1 (ACTIVO)
    final prestamos = data.prestamosTotal().where((p) => p.estado == 1).toList();

    double balanceExternoPEN = 0.0;
    for (final p in prestamos) {
      final montoPEN = data.convertirAPEN(
        p.saldoPendiente,
        p.moneda,
        p.dado ? 'COMPRA' : 'VENTA',
      );
      if (p.dado) {
        balanceExternoPEN += montoPEN;
      } else {
        balanceExternoPEN -= montoPEN;
      }
    }

    return _round(liquidez + balanceExternoPEN - deudaTC);
  }

  List<M.Transaccion> get comprasEnCuotas {
    // Tipo Gasto (2), Estado 1 (PROCESADO)
    return data.transaccionesRecientes().where((t) {
      final config = t.configCuotas;
      return t.esCompraCuotas &&
          t.estado == 1 &&
          config != null &&
          config.cuotasPagadas < config.cuotasTotales;
    }).toList();
  }

  // --- PROCESAR OPERACIÓN ATÓMICA ---

  Future<void> procesarOperacion(M.Transaccion tx) async {
    try {
      // 1. Auditoría Previa: Si es edición, revertimos impacto anterior
      M.Transaccion? txPrevia;
      try {
        txPrevia = data.transaccionesRecientes().firstWhere((t) => t.id == tx.id);
      } catch (_) {
        txPrevia = null;
      }

      if (txPrevia != null) {
        await revertirImpacto(txPrevia);
      }

      // 2. Validación de Solvencia (Solo para Gastos y Traslados)
      if (tx.tipo != 1 && tx.estado == 1) { // 1 = INGRESO
        validarLiquidez(tx);
      }

      // 3. Inyectores de Estructura (Splits y Cuotas)
      if (tx.estado == 1) {
        final colabs = tx.colaboradores;
        if (colabs != null && colabs.isNotEmpty) {
          await inyectarCuentasPorCobrar(tx);
        }
      }

      // 4. Persistencia Final en Bóveda
      // Aseguramos redondeo estricto del monto transaccionado antes de persistir
      final roundedTx = tx.copyWith(monto: _round(tx.monto));
      await data.procesarOperacion(roundedTx);
    } catch (error) {
      rethrow;
    }
  }

  // --- ANULAR OPERACIÓN EXISTENTE ---

  Future<void> anularOperacion(M.Transaccion tx) async {
    if (tx.estado == 2) {
      throw Exception('La operación ya se encuentra anulada.');
    }

    try {
      // 1. Revertir impacto monetario en cuentas
      await revertirImpacto(tx);

      // 2. Marcar la transacción original como Anulada (2)
      final nvaTx = tx.copyWith(
        estado: 2,
        descripcion: '[ANULADA] ${tx.descripcion}',
        actualizadoEn: DateTime.now().toUtc().toIso8601String(),
      );

      await data.procesarOperacion(nvaTx);
    } catch (error) {
      rethrow;
    }
  }

  Future<void> revertirImpacto(M.Transaccion tx) async {
    // Invertir flujo
    int tipoReversa = 2; // Gasto
    if (tx.tipo == 1) {
      tipoReversa = 2; // Gasto revierte Ingreso
    } else if (tx.tipo == 2) {
      tipoReversa = 1; // Ingreso revierte Gasto
    } else {
      tipoReversa = 3; // Traslado revierte Traslado
    }

    // Crear una transacción espejo inversa
    M.Transaccion txReversa = tx.copyWith(
      id: '${tx.id}_REV',
      tipo: tipoReversa,
      descripcion: '[SISTEMA] REVERSIÓN AUDITORÍA: ${tx.id}',
      estado: 1,
    );

    // Si era traslado, invertimos origen y destino
    if (tx.tipo == 3) {
      txReversa = txReversa.copyWith(
        idCuentaOrigen: tx.idCuentaDestino,
        idCuentaDestino: tx.idCuentaOrigen,
      );
    }

    await data.procesarImpactoSaldos(txReversa);
    await limpiarHijos(tx.id);
  }

  Future<void> limpiarHijos(String txId) async {
    final vinculados = data.prestamosTotal().where((p) => p.idTransaccionOrigen == txId).toList();
    for (final item in vinculados) {
      await data.eliminarPrestamo(item.id);
    }
  }

  void validarLiquidez(M.Transaccion tx) {
    M.Cuenta? cta;
    try {
      cta = data.cuentas().firstWhere((c) => c.id == tx.idCuentaOrigen);
    } catch (_) {
      cta = null;
    }

    if (cta == null) return;

    // Tarjeta de crédito (tipo 5 = credit) usa saldoDisponible, los demás saldoActual
    final esCredito = cta.tipo == 5;
    final fondos = _round(esCredito ? cta.saldoDisponible : cta.saldoActual);

    double montoEfectivo = _round(tx.monto);
    final colabs = tx.colaboradores;
    if (colabs != null && colabs.isNotEmpty) {
      double reembolsos = 0.0;
      for (final colab in colabs) {
        final pagos = colab.pagosIniciales;
        if (pagos != null && pagos.isNotEmpty) {
          final suma = pagos
              .where((p) => p.idCuenta == tx.idCuentaOrigen)
              .fold<double>(0.0, (acc, p) => acc + p.monto);
          reembolsos += suma;
        }
      }
      montoEfectivo = _round(montoEfectivo - reembolsos);
    }

    final montoConvertido = _round(data.convertirAPEN(montoEfectivo, tx.moneda, 'VENTA'));

    if (fondos < montoConvertido && !esCredito) {
      throw Exception('Fondos insuficientes en ${cta.nombre}.');
    }

    if (esCredito && cta.saldoDisponible < montoConvertido) {
      throw Exception('Línea de crédito insuficiente en ${cta.nombre}.');
    }
  }

  Future<void> inyectarCuentasPorCobrar(M.Transaccion tx) async {
    final colabs = tx.colaboradores;
    if (colabs == null) return;

    for (final colab in colabs) {
      double saldoPendiente = _round(colab.monto);
      final pagos = colab.pagosIniciales;

      if (pagos != null && pagos.isNotEmpty) {
        for (final pago in pagos) {
          saldoPendiente = _round(saldoPendiente - pago.monto);

          // Generar Transacción de Ingreso (Abono Atómico)
          final txPago = M.Transaccion(
            id: data.generarId(),
            tipo: 1, // INGRESO
            monto: _round(pago.monto),
            moneda: tx.moneda,
            descripcion: 'PAGO INMED.: ${colab.nombre} REEMBOLSO ${tx.descripcion}'.substring(0, 100),
            fecha: tx.fecha,
            idCuentaOrigen: pago.idCuenta,
            idCategoria: 'RECAUDACION',
            estado: 1,
            creadoEn: DateTime.now().toUtc().toIso8601String(),
            idUsuario: tx.idUsuario,
          );

          await data.procesarOperacion(txPago);
        }
      }

      if (saldoPendiente <= 0.0) continue;

      final p = M.Prestamo(
        id: 'SPLIT-${tx.id}-${data.generarId()}',
        dado: true,
        nombrePersona: colab.nombre,
        descripcion: 'REEMBOLSO: ${tx.descripcion}',
        montoOriginal: _round(colab.monto),
        saldoPendiente: _round(saldoPendiente),
        moneda: tx.moneda,
        fechaPrestamo: tx.fecha,
        creadoEn: DateTime.now().toUtc().toIso8601String(),
        idTransaccionOrigen: tx.id,
        estado: 1,
      );
      await data.guardarPrestamo(p);
    }
  }

  Future<void> abonarACuota(M.Transaccion txCompra, double monto, dynamic fuenteFondo) async {
    final idOrigen = fuenteFondo.tipoItem == 'TARJETA' ? fuenteFondo.idCuentaMadre : fuenteFondo.id;
    final idTarjeta = fuenteFondo.tipoItem == 'TARJETA' ? fuenteFondo.id : null;

    final pago = M.Transaccion(
      id: data.generarId(),
      tipo: 3, // TRASLADO
      monto: _round(monto),
      moneda: txCompra.moneda,
      descripcion: 'ABONO CUOTA: ${txCompra.descripcion}',
      fecha: DateTime.now().toUtc().toIso8601String(),
      idCuentaOrigen: idOrigen,
      idTarjeta: idTarjeta,
      idCuentaDestino: txCompra.idCuentaOrigen,
      estado: 1,
      creadoEn: DateTime.now().toUtc().toIso8601String(),
    );

    final config = txCompra.configCuotas;
    if (config == null) return;

    final nvaConfig = config.copyWith(
      cuotasPagadas: config.cuotasPagadas + 1,
    );

    await procesarOperacion(pago);
    await data.procesarOperacion(txCompra.copyWith(configCuotas: nvaConfig));
  }
}
