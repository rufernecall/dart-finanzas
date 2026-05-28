import 'package:drift/drift.dart';

part 'database.g.dart';

// ==========================================
// DEFINICION DE TABLAS LOCALES (DRIFT ORM)
// ==========================================

class Usuarios extends Table {
  TextColumn get id => text()();
  TextColumn get email => text()();
  TextColumn get nombre => text()();
  TextColumn get avatarUrl => text().nullable()();
  TextColumn get creadoEn => text()();
  TextColumn get eliminadoEn => text().nullable()();
  BoolColumn get esAdmin => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}

class Instituciones extends Table {
  @override
  String get tableName => 'catalogo_instituciones';

  TextColumn get id => text()();
  TextColumn get idUsuario => text().nullable()();
  IntColumn get pendienteSincronizar => integer().nullable().withDefault(const Constant(0))();
  TextColumn get actualizadoEn => text().nullable()();
  TextColumn get nombre => text()();
  TextColumn get icono => text()();
  TextColumn get fondoHex => text().nullable()();
  IntColumn get tipo => integer()();
  TextColumn get pais => text().nullable()();
  TextColumn get creadoEn => text()();
  TextColumn get eliminadoEn => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class Cuentas extends Table {
  TextColumn get id => text()();
  TextColumn get idUsuario => text().nullable()();
  IntColumn get pendienteSincronizar => integer().nullable().withDefault(const Constant(0))();
  TextColumn get actualizadoEn => text().nullable()();
  TextColumn get nombre => text()();
  TextColumn get icono => text()();
  TextColumn get moneda => text()();
  IntColumn get tipo => integer()(); // 1: EFECTIVO, 2: AHORROS, 3: CORRIENTE, 4: INVERSION, 5: PASIVO
  BoolColumn get archivada => boolean().withDefault(const Constant(false))();
  TextColumn get idInstitucion => text().nullable()();
  TextColumn get numeroCuenta => text().nullable()();
  TextColumn get cci => text().nullable()();
  RealColumn get saldoActual => real()();
  RealColumn get saldoDisponible => real()();
  RealColumn get lineaCredito => real()();
  RealColumn get deudaTotal => real()();
  RealColumn get deudaPEN => real()();
  RealColumn get deudaUSD => real()();
  RealColumn get tasaRendimientoAnual => real().nullable()();
  RealColumn get limiteRetiroDiario => real().nullable()();
  IntColumn get diaCorte => integer().nullable()();
  IntColumn get diaPago => integer().nullable()();
  RealColumn get tea => real().nullable()();
  RealColumn get tcea => real().nullable()();
  TextColumn get tipoSeguroDesgravamen => text().nullable()();
  RealColumn get seguroDesgravamen => real().nullable()();
  TextColumn get creadoEn => text()();
  TextColumn get eliminadoEn => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class Tarjetas extends Table {
  TextColumn get id => text()();
  TextColumn get idUsuario => text().nullable()();
  IntColumn get pendienteSincronizar => integer().nullable().withDefault(const Constant(0))();
  TextColumn get actualizadoEn => text().nullable()();
  TextColumn get nombre => text()();
  IntColumn get tipo => integer()(); // 1: DEBITO, 2: CREDITO TITULAR, 3: CREDITO ADICIONAL
  TextColumn get ultimosCuatro => text().nullable()();
  TextColumn get fechaVencimiento => text().nullable()();
  TextColumn get marca => text().nullable()();
  TextColumn get nombreTitularExterior => text().nullable()();
  RealColumn get limiteTransaccionPersonalizado => real().nullable().withDefault(const Constant(0.0))();
  TextColumn get icono => text().nullable()();
  TextColumn get fondoHex => text().nullable()();
  TextColumn get creadoEn => text()();
  TextColumn get eliminadoEn => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class TarjetaCuentas extends Table {
  TextColumn get id => text()();
  TextColumn get idUsuario => text().nullable()();
  IntColumn get pendienteSincronizar => integer().nullable().withDefault(const Constant(0))();
  TextColumn get actualizadoEn => text().nullable()();
  TextColumn get idTarjeta => text()();
  TextColumn get idCuenta => text()();
  BoolColumn get esPrincipal => boolean().withDefault(const Constant(false))();
  IntColumn get ordenPrioridad => integer().withDefault(const Constant(1))();
  BoolColumn get preguntarSiempre => boolean().withDefault(const Constant(false))();
  TextColumn get creadoEn => text()();
  TextColumn get eliminadoEn => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class Categorias extends Table {
  TextColumn get id => text()();
  TextColumn get idUsuario => text().nullable()();
  IntColumn get pendienteSincronizar => integer().nullable().withDefault(const Constant(0))();
  TextColumn get actualizadoEn => text().nullable()();
  TextColumn get nombre => text()();
  IntColumn get tipo => integer()(); // 1: Ingreso, 2: Gasto
  TextColumn get icono => text()();
  TextColumn get moneda => text()();
  RealColumn get montoPresupuesto => real()();
  TextColumn get idPadre => text().nullable()();
  TextColumn get creadoEn => text()();
  TextColumn get eliminadoEn => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class Transacciones extends Table {
  TextColumn get id => text()();
  TextColumn get idUsuario => text().nullable()();
  IntColumn get pendienteSincronizar => integer().nullable().withDefault(const Constant(0))();
  TextColumn get actualizadoEn => text().nullable()();
  IntColumn get tipo => integer()(); // 1: INGRESO, 2: GASTO, 3: TRASLADO
  RealColumn get monto => real()();
  TextColumn get moneda => text()();
  TextColumn get descripcion => text()();
  TextColumn get fecha => text()();
  IntColumn get estado => integer()(); // 1: PROCESADO, 2: ANULADO, 3: PENDIENTE
  TextColumn get idCuentaOrigen => text().nullable()();
  TextColumn get idCuentaDestino => text().nullable()();
  TextColumn get idTarjeta => text().nullable()();
  TextColumn get idCategoria => text().nullable()();
  TextColumn get creadoEn => text().nullable()();
  TextColumn get detallesJson => text().nullable()();
  TextColumn get colaboradoresJson => text().nullable()();
  BoolColumn get esCompraCuotas => boolean().withDefault(const Constant(false))();
  TextColumn get configCuotasJson => text().nullable()();
  TextColumn get idDeudaAsociada => text().nullable()();
  TextColumn get comprobanteUrl => text().nullable()();
  BoolColumn get pendienteSubidaImagen => boolean().withDefault(const Constant(false))();
  TextColumn get ubicacion => text().nullable()();
  TextColumn get etiquetas => text().nullable()();
  RealColumn get tipoCambioAplicado => real().nullable()();
  RealColumn get feeTransferencia => real().nullable().withDefault(const Constant(0.0))();
  BoolColumn get conciliada => boolean().withDefault(const Constant(false))();
  TextColumn get idTransaccionRed => text().nullable()();
  TextColumn get eliminadoEn => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class Prestamos extends Table {
  TextColumn get id => text()();
  TextColumn get idUsuario => text().nullable()();
  IntColumn get pendienteSincronizar => integer().nullable().withDefault(const Constant(0))();
  TextColumn get actualizadoEn => text().nullable()();
  BoolColumn get dado => boolean()(); // true: Me deben, false: Yo debo
  TextColumn get idUsuarioContraparte => text().nullable()();
  TextColumn get nombrePersona => text()();
  TextColumn get descripcion => text()();
  RealColumn get montoOriginal => real()();
  RealColumn get saldoPendiente => real()();
  RealColumn get interesesAcumulados => real().nullable().withDefault(const Constant(0.0))();
  TextColumn get moneda => text()();
  TextColumn get fechaPrestamo => text()();
  TextColumn get fechaVencimientoEsperada => text().nullable()();
  RealColumn get tasaInteres => real().nullable().withDefault(const Constant(0.0))();
  IntColumn get tipoTasa => integer().nullable().withDefault(const Constant(0))();
  TextColumn get creadoEn => text()();
  TextColumn get idTransaccionOrigen => text().nullable()();
  IntColumn get estado => integer()(); // 1: ACTIVO, 2: PAGADO, 3: CONDONADO
  TextColumn get eliminadoEn => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class Recurrentes extends Table {
  TextColumn get id => text()();
  TextColumn get idUsuario => text().nullable()();
  IntColumn get pendienteSincronizar => integer().nullable().withDefault(const Constant(0))();
  TextColumn get actualizadoEn => text().nullable()();
  TextColumn get nombre => text()();
  IntColumn get tipo => integer()(); // 1: SUSCRIPCION (Fijo), 2: SERVICIO (Variable), 3: INGRESO RECURRENTE (Salario)
  RealColumn get montoEstimado => real()();
  RealColumn get montoUltimoRecibo => real().nullable()();
  TextColumn get moneda => text()();
  IntColumn get frecuenciaTipo => integer()(); // 1: DIARIO, 2: SEMANAL, 3: QUINCENAL, 4: MENSUAL, 5: BIMESTRAL, 6: ANUAL
  IntColumn get frecuenciaIntervalo => integer().nullable().withDefault(const Constant(1))();
  IntColumn get diaCobroEstimado => integer().nullable()();
  TextColumn get fechaInicio => text()();
  TextColumn get fechaFin => text().nullable()();
  TextColumn get fechaProximoPago => text()();
  IntColumn get estado => integer()(); // 1: PENDIENTE_PAGO, 2: AL_DIA, 3: VENCIDO_MOROSO
  TextColumn get idCategoria => text()();
  TextColumn get idCuentaCargoAuto => text().nullable()();
  IntColumn get diasAvisoPrevio => integer().nullable().withDefault(const Constant(3))();
  TextColumn get icono => text()();
  BoolColumn get esAutomatico => boolean().withDefault(const Constant(false))();
  BoolColumn get activo => boolean().withDefault(const Constant(true))();
  TextColumn get creadoEn => text()();
  TextColumn get eliminadoEn => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class Metas extends Table {
  TextColumn get id => text()();
  TextColumn get idUsuario => text().nullable()();
  IntColumn get pendienteSincronizar => integer().nullable().withDefault(const Constant(0))();
  TextColumn get actualizadoEn => text().nullable()();
  TextColumn get nombre => text()();
  RealColumn get montoObjetivo => real()();
  RealColumn get montoActual => real()();
  TextColumn get moneda => text()();
  TextColumn get fechaLimite => text()();
  TextColumn get icono => text()();
  TextColumn get creadoEn => text()();
  TextColumn get eliminadoEn => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class Cotizaciones extends Table {
  @override
  String get tableName => 'catalogo_tipo_cambio';

  TextColumn get id => text()();
  TextColumn get idUsuario => text().nullable()();
  IntColumn get pendienteSincronizar => integer().nullable().withDefault(const Constant(0))();
  TextColumn get actualizadoEn => text().nullable()();
  TextColumn get tipo => text()();
  RealColumn get compra => real()();
  RealColumn get venta => real()();
  TextColumn get fuente => text()();
  TextColumn get fecha => text()();

  @override
  Set<Column> get primaryKey => {id};
}

class Presets extends Table {
  TextColumn get id => text()();
  TextColumn get idUsuario => text().nullable()();
  IntColumn get pendienteSincronizar => integer().nullable().withDefault(const Constant(0))();
  TextColumn get actualizadoEn => text().nullable()();
  TextColumn get nombre => text()();
  TextColumn get icono => text()();
  TextColumn get color => text()();
  IntColumn get tipo => integer()();
  TextColumn get moneda => text()();
  RealColumn get montoBase => real().nullable()();
  TextColumn get descripcionBase => text().nullable()();
  TextColumn get idCategoria => text().nullable()();
  TextColumn get idCuentaOrigen => text().nullable()();
  TextColumn get idCuentaDestino => text().nullable()();
  TextColumn get idTarjeta => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class SyncMetadata extends Table {
  TextColumn get id => text()();
  TextColumn get valor => text()();

  @override
  Set<Column> get primaryKey => {id};
}

// --- NUEVAS TABLAS DE ALINEACION CON D1 ---

class CatalogoCategorias extends Table {
  @override
  String get tableName => 'catalogo_categorias';

  TextColumn get id => text()();
  TextColumn get nombre => text()();
  IntColumn get tipo => integer()();
  TextColumn get icono => text()();
  TextColumn get creadoEn => text()();
  TextColumn get actualizadoEn => text().nullable()();
  TextColumn get eliminadoEn => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class Etiquetas extends Table {
  TextColumn get id => text()();
  TextColumn get idUsuario => text()();
  TextColumn get nombre => text()();
  TextColumn get color => text()();
  TextColumn get creadoEn => text()();
  TextColumn get eliminadoEn => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class TransaccionColaboradores extends Table {
  @override
  String get tableName => 'transaccion_colaboradores';

  TextColumn get id => text()();
  TextColumn get idUsuario => text()();
  TextColumn get idTransaccion => text()();
  TextColumn get idUsuarioColaborador => text().nullable()();
  TextColumn get nombreExterno => text().nullable()();
  RealColumn get montoParticipacion => real()();
  IntColumn get estadoPago => integer()(); // 1: PENDIENTE, 2: PAGADO, 3: PARCIAL
  TextColumn get idPrestamoGenerado => text().nullable()();
  TextColumn get creadoEn => text()();
  TextColumn get actualizadoEn => text().nullable()();
  TextColumn get eliminadoEn => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class TransaccionDetalles extends Table {
  @override
  String get tableName => 'transaccion_detalles';

  TextColumn get id => text()();
  TextColumn get idUsuario => text()();
  TextColumn get idTransaccion => text()();
  TextColumn get descripcion => text()();
  IntColumn get cantidad => integer().withDefault(const Constant(1))();
  RealColumn get precioUnitario => real()();
  RealColumn get precioTotal => real()();
  TextColumn get creadoEn => text()();
  TextColumn get actualizadoEn => text().nullable()();
  TextColumn get eliminadoEn => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class TransaccionCuotas extends Table {
  @override
  String get tableName => 'transaccion_cuotas';

  TextColumn get id => text()();
  TextColumn get idUsuario => text()();
  TextColumn get idTransaccionMadre => text()();
  IntColumn get numeroCuota => integer()();
  RealColumn get cuotaBase => real()();
  RealColumn get interes => real()();
  RealColumn get amortizacionPrincipal => real()();
  RealColumn get seguro => real()();
  RealColumn get totalCuota => real()();
  RealColumn get saldoRestante => real()();
  TextColumn get fechaCobroEstimada => text()();
  IntColumn get estadoPago => integer()(); // 1: PENDIENTE, 2: PAGADO, 3: VENCIDO
  TextColumn get idTransaccionPago => text().nullable()();
  TextColumn get creadoEn => text()();
  TextColumn get actualizadoEn => text().nullable()();
  TextColumn get eliminadoEn => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class CierresMensuales extends Table {
  @override
  String get tableName => 'cierres_mensuales';

  TextColumn get id => text()();
  TextColumn get idUsuario => text()();
  IntColumn get periodoAnio => integer()();
  IntColumn get periodoMes => integer()();
  RealColumn get patrimonioLiquidoCierre => real()();
  RealColumn get deudaTcCierre => real()();
  RealColumn get totalIngresos => real()();
  RealColumn get totalEgresos => real()();
  RealColumn get ahorroNeto => real()();
  IntColumn get estado => integer()();
  TextColumn get timestampCierre => text()();

  @override
  Set<Column> get primaryKey => {id};
}

class HistorialPresupuestosCategorias extends Table {
  @override
  String get tableName => 'historial_presupuestos_categorias';

  TextColumn get id => text()();
  TextColumn get idUsuario => text()();
  TextColumn get idCategoria => text()();
  IntColumn get periodoAnio => integer()();
  IntColumn get periodoMes => integer()();
  RealColumn get montoPresupuesto => real()();
  RealColumn get montoEjecutado => real().withDefault(const Constant(0.0))();
  TextColumn get creadoEn => text()();

  @override
  Set<Column> get primaryKey => {id};
}

class HistorialMetas extends Table {
  @override
  String get tableName => 'historial_metas';

  TextColumn get id => text()();
  TextColumn get idUsuario => text()();
  TextColumn get idMeta => text()();
  IntColumn get periodoAnio => integer()();
  IntColumn get periodoMes => integer()();
  RealColumn get montoObjetivo => real()();
  RealColumn get montoActualCierre => real()();
  TextColumn get creadoEn => text()();

  @override
  Set<Column> get primaryKey => {id};
}

class HistorialPagosRecurrentes extends Table {
  @override
  String get tableName => 'historial_pagos_recurrentes';

  TextColumn get id => text()();
  TextColumn get idUsuario => text()();
  TextColumn get idRecurrente => text()();
  IntColumn get periodoAnio => integer()();
  IntColumn get periodoMes => integer()();
  RealColumn get montoPagado => real()();
  TextColumn get idTransaccionPago => text().nullable()();
  TextColumn get creadoEn => text()();

  @override
  Set<Column> get primaryKey => {id};
}

// ==========================================
// BASE DE DATOS DE DRIFT CONSTRUCTOR
// ==========================================

@DriftDatabase(tables: [
  Usuarios,
  Instituciones,
  Cuentas,
  Tarjetas,
  TarjetaCuentas,
  Categorias,
  Transacciones,
  Prestamos,
  Recurrentes,
  Metas,
  Cotizaciones,
  Presets,
  SyncMetadata,
  CatalogoCategorias,
  Etiquetas,
  TransaccionColaboradores,
  TransaccionDetalles,
  TransaccionCuotas,
  CierresMensuales,
  HistorialPresupuestosCategorias,
  HistorialMetas,
  HistorialPagosRecurrentes,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase(QueryExecutor e) : super(e);

  @override
  int get schemaVersion => 1;
}

