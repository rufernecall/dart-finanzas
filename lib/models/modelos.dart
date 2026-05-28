// --- BASE ENTIDAD (CAMPOS COMUNES DE SINCRONIZACIÓN Y TENANT) ---
abstract class BaseEntidad {
  String get id;
  String? get idUsuario;
  int? get pendienteSincronizar; // 1 = Pendiente local, 0 = Sincronizado
  String? get actualizadoEn;     // ISO Timestamp
}

// --- USUARIO (ESPEJO D1 / FIREBASE) ---
class Usuario {
  final String id;
  final String email;
  final String nombre;
  final String? avatarUrl;
  final String creadoEn;
  final String? eliminadoEn;
  final bool esAdmin;

  Usuario({
    required this.id,
    required this.email,
    required this.nombre,
    this.avatarUrl,
    required this.creadoEn,
    this.eliminadoEn,
    this.esAdmin = false,
  });

  Usuario copyWith({
    String? id,
    String? email,
    String? nombre,
    String? avatarUrl,
    String? creadoEn,
    String? eliminadoEn,
    bool? esAdmin,
  }) {
    return Usuario(
      id: id ?? this.id,
      email: email ?? this.email,
      nombre: nombre ?? this.nombre,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      creadoEn: creadoEn ?? this.creadoEn,
      eliminadoEn: eliminadoEn ?? this.eliminadoEn,
      esAdmin: esAdmin ?? this.esAdmin,
    );
  }

  factory Usuario.fromJson(Map<String, dynamic> json) {
    final rawAdmin = json['esAdmin'] ?? json['es_admin'];
    return Usuario(
      id: json['id'] as String,
      email: json['email'] as String,
      nombre: json['nombre'] as String,
      avatarUrl: json['avatarUrl'] ?? json['avatar_url'] as String?,
      creadoEn: json['creadoEn'] ?? json['creado_en'] as String,
      eliminadoEn: json['eliminadoEn'] ?? json['eliminado_en'] as String?,
      esAdmin: rawAdmin is bool ? rawAdmin : (rawAdmin == 1 || rawAdmin == true),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'nombre': nombre,
      'avatar_url': avatarUrl,
      'creado_en': creadoEn,
      'eliminado_en': eliminadoEn,
      'es_admin': esAdmin ? 1 : 0,
    };
  }
}

// --- INSTITUCIÓN (BANCOS, CAJAS, FINTECHS) ---
class Institucion implements BaseEntidad {
  @override
  final String id;
  @override
  final String? idUsuario;
  @override
  final int? pendienteSincronizar;
  @override
  final String? actualizadoEn;

  final String nombre;
  final String icono;
  final String? fondoHex;
  final int tipo; // 1: Banco, 2: Caja, 3: Fintech, etc.
  final String? pais;
  final String creadoEn;
  final String? eliminadoEn;

  Institucion({
    required this.id,
    this.idUsuario,
    this.pendienteSincronizar = 0,
    this.actualizadoEn,
    required this.nombre,
    required this.icono,
    this.fondoHex,
    required this.tipo,
    this.pais,
    required this.creadoEn,
    this.eliminadoEn,
  });

  Institucion copyWith({
    String? id,
    String? idUsuario,
    int? pendienteSincronizar,
    String? actualizadoEn,
    String? nombre,
    String? icono,
    String? fondoHex,
    int? tipo,
    String? pais,
    String? creadoEn,
    String? eliminadoEn,
  }) {
    return Institucion(
      id: id ?? this.id,
      idUsuario: idUsuario ?? this.idUsuario,
      pendienteSincronizar: pendienteSincronizar ?? this.pendienteSincronizar,
      actualizadoEn: actualizadoEn ?? this.actualizadoEn,
      nombre: nombre ?? this.nombre,
      icono: icono ?? this.icono,
      fondoHex: fondoHex ?? this.fondoHex,
      tipo: tipo ?? this.tipo,
      pais: pais ?? this.pais,
      creadoEn: creadoEn ?? this.creadoEn,
      eliminadoEn: eliminadoEn ?? this.eliminadoEn,
    );
  }

  factory Institucion.fromJson(Map<String, dynamic> json) {
    return Institucion(
      id: json['id'] as String,
      idUsuario: json['id_usuario'] as String?,
      pendienteSincronizar: json['pendienteSincronizar'] ?? json['pendiente_sincronizar'] ?? 0 as int?,
      actualizadoEn: json['actualizadoEn'] ?? json['actualizado_en'] as String?,
      nombre: json['nombre'] as String,
      icono: json['icono'] as String,
      fondoHex: json['fondoHex'] ?? json['fondo_hex'] as String?,
      tipo: json['tipo'] as int,
      pais: json['pais'] as String?,
      creadoEn: json['creadoEn'] ?? json['creado_en'] as String,
      eliminadoEn: json['eliminadoEn'] ?? json['eliminado_en'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'id_usuario': idUsuario,
      'nombre': nombre,
      'icono': icono,
      'fondo_hex': fondoHex,
      'tipo': tipo,
      'pais': pais,
      'creado_en': creadoEn,
      'eliminado_en': eliminadoEn,
      'actualizado_en': actualizadoEn,
    };
  }
}

// --- CUENTAS (BÓVEDAS DE DINERO O TC) ---
class Cuenta implements BaseEntidad {
  @override
  final String id;
  @override
  final String? idUsuario;
  @override
  final int? pendienteSincronizar;
  @override
  final String? actualizadoEn;

  final String nombre;
  final String icono;
  final String moneda;
  final int tipo; // 1: EFECTIVO, 2: AHORROS, 3: CORRIENTE, 4: INVERSIÓN, 5: PASIVO/CRÉDITO
  final bool archivada;

  final String? idInstitucion;
  final String? numeroCuenta;
  final String? cci;

  final double saldoActual;
  final double saldoDisponible;
  final double lineaCredito;
  final double deudaTotal;
  final double deudaPEN;
  final double deudaUSD;

  final double? tasaRendimientoAnual;
  final double? limiteRetiroDiario;

  final int? diaCorte;
  final int? diaPago;
  final double? tea;
  final double? tcea;
  final String? tipoSeguroDesgravamen;
  final double? seguroDesgravamen;

  final String creadoEn;
  final String? eliminadoEn;

  Cuenta({
    required this.id,
    this.idUsuario,
    this.pendienteSincronizar = 0,
    this.actualizadoEn,
    required this.nombre,
    required this.icono,
    required this.moneda,
    required this.tipo,
    this.archivada = false,
    this.idInstitucion,
    this.numeroCuenta,
    this.cci,
    required this.saldoActual,
    required this.saldoDisponible,
    required this.lineaCredito,
    required this.deudaTotal,
    required this.deudaPEN,
    required this.deudaUSD,
    this.tasaRendimientoAnual,
    this.limiteRetiroDiario,
    this.diaCorte,
    this.diaPago,
    this.tea,
    this.tcea,
    this.tipoSeguroDesgravamen,
    this.seguroDesgravamen,
    required this.creadoEn,
    this.eliminadoEn,
  });

  Cuenta copyWith({
    String? id,
    String? idUsuario,
    int? pendienteSincronizar,
    String? actualizadoEn,
    String? nombre,
    String? icono,
    String? moneda,
    int? tipo,
    bool? archivada,
    String? idInstitucion,
    String? numeroCuenta,
    String? cci,
    double? saldoActual,
    double? saldoDisponible,
    double? lineaCredito,
    double? deudaTotal,
    double? deudaPEN,
    double? deudaUSD,
    double? tasaRendimientoAnual,
    double? limiteRetiroDiario,
    int? diaCorte,
    int? diaPago,
    double? tea,
    double? tcea,
    String? tipoSeguroDesgravamen,
    double? seguroDesgravamen,
    String? creadoEn,
    String? eliminadoEn,
  }) {
    return Cuenta(
      id: id ?? this.id,
      idUsuario: idUsuario ?? this.idUsuario,
      pendienteSincronizar: pendienteSincronizar ?? this.pendienteSincronizar,
      actualizadoEn: actualizadoEn ?? this.actualizadoEn,
      nombre: nombre ?? this.nombre,
      icono: icono ?? this.icono,
      moneda: moneda ?? this.moneda,
      tipo: tipo ?? this.tipo,
      archivada: archivada ?? this.archivada,
      idInstitucion: idInstitucion ?? this.idInstitucion,
      numeroCuenta: numeroCuenta ?? this.numeroCuenta,
      cci: cci ?? this.cci,
      saldoActual: saldoActual ?? this.saldoActual,
      saldoDisponible: saldoDisponible ?? this.saldoDisponible,
      lineaCredito: lineaCredito ?? this.lineaCredito,
      deudaTotal: deudaTotal ?? this.deudaTotal,
      deudaPEN: deudaPEN ?? this.deudaPEN,
      deudaUSD: deudaUSD ?? this.deudaUSD,
      tasaRendimientoAnual: tasaRendimientoAnual ?? this.tasaRendimientoAnual,
      limiteRetiroDiario: limiteRetiroDiario ?? this.limiteRetiroDiario,
      diaCorte: diaCorte ?? this.diaCorte,
      diaPago: diaPago ?? this.diaPago,
      tea: tea ?? this.tea,
      tcea: tcea ?? this.tcea,
      tipoSeguroDesgravamen: tipoSeguroDesgravamen ?? this.tipoSeguroDesgravamen,
      seguroDesgravamen: seguroDesgravamen ?? this.seguroDesgravamen,
      creadoEn: creadoEn ?? this.creadoEn,
      eliminadoEn: eliminadoEn ?? this.eliminadoEn,
    );
  }

  factory Cuenta.fromJson(Map<String, dynamic> json) {
    final rawArchivada = json['archivada'];
    return Cuenta(
      id: json['id'] as String,
      idUsuario: json['id_usuario'] as String?,
      pendienteSincronizar: json['pendienteSincronizar'] ?? json['pendiente_sincronizar'] ?? 0 as int?,
      actualizadoEn: json['actualizadoEn'] ?? json['actualizado_en'] as String?,
      nombre: json['nombre'] as String,
      icono: json['icono'] as String,
      moneda: json['moneda'] as String,
      tipo: json['tipo'] as int,
      archivada: rawArchivada is bool ? rawArchivada : (rawArchivada == 1),
      idInstitucion: json['id_institucion'] as String?,
      numeroCuenta: json['numero_cuenta'] as String?,
      cci: json['cci'] as String?,
      saldoActual: (json['saldo_actual'] as num?)?.toDouble() ?? 0.0,
      saldoDisponible: (json['saldo_disponible'] as num?)?.toDouble() ?? 0.0,
      lineaCredito: (json['linea_credito'] as num?)?.toDouble() ?? 0.0,
      deudaTotal: (json['deuda_total'] as num?)?.toDouble() ?? 0.0,
      deudaPEN: (json['deuda_pen'] as num?)?.toDouble() ?? 0.0,
      deudaUSD: (json['deuda_usd'] as num?)?.toDouble() ?? 0.0,
      tasaRendimientoAnual: (json['tasa_rendimiento_anual'] as num?)?.toDouble(),
      limiteRetiroDiario: (json['limite_retiro_diario'] as num?)?.toDouble(),
      diaCorte: json['dia_corte'] as int?,
      diaPago: json['dia_pago'] as int?,
      tea: (json['tea'] as num?)?.toDouble(),
      tcea: (json['tcea'] as num?)?.toDouble(),
      tipoSeguroDesgravamen: json['tipo_seguro_desgravamen'] as String?,
      seguroDesgravamen: (json['seguro_desgravamen'] as num?)?.toDouble(),
      creadoEn: json['creadoEn'] ?? json['creado_en'] as String,
      eliminadoEn: json['eliminadoEn'] ?? json['eliminado_en'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'id_usuario': idUsuario,
      'nombre': nombre,
      'icono': icono,
      'moneda': moneda,
      'tipo': tipo,
      'archivada': archivada ? 1 : 0,
      'id_institucion': idInstitucion,
      'numero_cuenta': numeroCuenta,
      'cci': cci,
      'saldo_actual': saldoActual,
      'saldo_disponible': saldoDisponible,
      'linea_credito': lineaCredito,
      'deuda_total': deudaTotal,
      'deuda_pen': deudaPEN,
      'deuda_usd': deudaUSD,
      'tasa_rendimiento_anual': tasaRendimientoAnual,
      'limite_retiro_diario': limiteRetiroDiario,
      'dia_corte': diaCorte,
      'dia_pago': diaPago,
      'tea': tea,
      'tcea': tcea,
      'tipo_seguro_desgravamen': tipoSeguroDesgravamen,
      'seguro_desgravamen': seguroDesgravamen,
      'creado_en': creadoEn,
      'eliminado_en': eliminadoEn,
      'actualizado_en': actualizadoEn,
    };
  }
}

// --- TARJETAS (PLÁSTICOS FÍSICOS/DIGITALES) ---
class Tarjeta implements BaseEntidad {
  @override
  final String id;
  @override
  final String? idUsuario;
  @override
  final int? pendienteSincronizar;
  @override
  final String? actualizadoEn;

  final String nombre;
  final int tipo; // 1: DÉBITO, 2: CRÉDITO TITULAR, 3: CRÉDITO ADICIONAL
  final String? ultimosCuatro;
  final String? fechaVencimiento;
  final String? marca; // VISA, MASTERCARD, AMEX
  final String? nombreTitularExterior;
  final double limiteTransaccionPersonalizado;
  final String? icono;
  final String? fondoHex;
  final String creadoEn;
  final String? eliminadoEn;

  Tarjeta({
    required this.id,
    this.idUsuario,
    this.pendienteSincronizar = 0,
    this.actualizadoEn,
    required this.nombre,
    required this.tipo,
    this.ultimosCuatro,
    this.fechaVencimiento,
    this.marca,
    this.nombreTitularExterior,
    this.limiteTransaccionPersonalizado = 0.0,
    this.icono,
    this.fondoHex,
    required this.creadoEn,
    this.eliminadoEn,
  });

  Tarjeta copyWith({
    String? id,
    String? idUsuario,
    int? pendienteSincronizar,
    String? actualizadoEn,
    String? nombre,
    int? tipo,
    String? ultimosCuatro,
    String? fechaVencimiento,
    String? marca,
    String? nombreTitularExterior,
    double? limiteTransaccionPersonalizado,
    String? icono,
    String? fondoHex,
    String? creadoEn,
    String? eliminadoEn,
  }) {
    return Tarjeta(
      id: id ?? this.id,
      idUsuario: idUsuario ?? this.idUsuario,
      pendienteSincronizar: pendienteSincronizar ?? this.pendienteSincronizar,
      actualizadoEn: actualizadoEn ?? this.actualizadoEn,
      nombre: nombre ?? this.nombre,
      tipo: tipo ?? this.tipo,
      ultimosCuatro: ultimosCuatro ?? this.ultimosCuatro,
      fechaVencimiento: fechaVencimiento ?? this.fechaVencimiento,
      marca: marca ?? this.marca,
      nombreTitularExterior: nombreTitularExterior ?? this.nombreTitularExterior,
      limiteTransaccionPersonalizado: limiteTransaccionPersonalizado ?? this.limiteTransaccionPersonalizado,
      icono: icono ?? this.icono,
      fondoHex: fondoHex ?? this.fondoHex,
      creadoEn: creadoEn ?? this.creadoEn,
      eliminadoEn: eliminadoEn ?? this.eliminadoEn,
    );
  }

  factory Tarjeta.fromJson(Map<String, dynamic> json) {
    return Tarjeta(
      id: json['id'] as String,
      idUsuario: json['id_usuario'] as String?,
      pendienteSincronizar: json['pendienteSincronizar'] ?? json['pendiente_sincronizar'] ?? 0 as int?,
      actualizadoEn: json['actualizadoEn'] ?? json['actualizado_en'] as String?,
      nombre: json['nombre'] as String,
      tipo: json['tipo'] as int,
      ultimosCuatro: json['ultimos_cuatro'] as String?,
      fechaVencimiento: json['fecha_vencimiento'] as String?,
      marca: json['marca'] as String?,
      nombreTitularExterior: json['nombre_titular_exterior'] as String?,
      limiteTransaccionPersonalizado: (json['limite_transaccion_personalizado'] as num?)?.toDouble() ?? 0.0,
      icono: json['icono'] as String?,
      fondoHex: json['fondo_hex'] as String?,
      creadoEn: json['creadoEn'] ?? json['creado_en'] as String,
      eliminadoEn: json['eliminadoEn'] ?? json['eliminado_en'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'id_usuario': idUsuario,
      'nombre': nombre,
      'tipo': tipo,
      'ultimos_cuatro': ultimosCuatro,
      'fecha_vencimiento': fechaVencimiento,
      'marca': marca,
      'nombre_titular_exterior': nombreTitularExterior,
      'limite_transaccion_personalizado': limiteTransaccionPersonalizado,
      'icono': icono,
      'fondo_hex': fondoHex,
      'creado_en': creadoEn,
      'eliminado_en': eliminadoEn,
      'actualizado_en': actualizadoEn,
    };
  }
}

// --- VÍNCULO N:M (TARJETA-CUENTAS) ---
class TarjetaCuenta implements BaseEntidad {
  @override
  final String id;
  @override
  final String? idUsuario;
  @override
  final int? pendienteSincronizar;
  @override
  final String? actualizadoEn;

  final String idTarjeta;
  final String idCuenta;
  final bool esPrincipal;
  final int ordenPrioridad;
  final bool preguntarSiempre;
  final String creadoEn;
  final String? eliminadoEn;

  TarjetaCuenta({
    required this.id,
    this.idUsuario,
    this.pendienteSincronizar = 0,
    this.actualizadoEn,
    required this.idTarjeta,
    required this.idCuenta,
    required this.esPrincipal,
    required this.ordenPrioridad,
    required this.preguntarSiempre,
    required this.creadoEn,
    this.eliminadoEn,
  });

  TarjetaCuenta copyWith({
    String? id,
    String? idUsuario,
    int? pendienteSincronizar,
    String? actualizadoEn,
    String? idTarjeta,
    String? idCuenta,
    bool? esPrincipal,
    int? ordenPrioridad,
    bool? preguntarSiempre,
    String? creadoEn,
    String? eliminadoEn,
  }) {
    return TarjetaCuenta(
      id: id ?? this.id,
      idUsuario: idUsuario ?? this.idUsuario,
      pendienteSincronizar: pendienteSincronizar ?? this.pendienteSincronizar,
      actualizadoEn: actualizadoEn ?? this.actualizadoEn,
      idTarjeta: idTarjeta ?? this.idTarjeta,
      idCuenta: idCuenta ?? this.idCuenta,
      esPrincipal: esPrincipal ?? this.esPrincipal,
      ordenPrioridad: ordenPrioridad ?? this.ordenPrioridad,
      preguntarSiempre: preguntarSiempre ?? this.preguntarSiempre,
      creadoEn: creadoEn ?? this.creadoEn,
      eliminadoEn: eliminadoEn ?? this.eliminadoEn,
    );
  }

  factory TarjetaCuenta.fromJson(Map<String, dynamic> json) {
    final rawPrincipal = json['es_principal'];
    final rawPreguntar = json['preguntar_siempre'];
    return TarjetaCuenta(
      id: json['id'] as String,
      idUsuario: json['id_usuario'] as String?,
      pendienteSincronizar: json['pendienteSincronizar'] ?? json['pendiente_sincronizar'] ?? 0 as int?,
      actualizadoEn: json['actualizadoEn'] ?? json['actualizado_en'] as String?,
      idTarjeta: json['id_tarjeta'] as String,
      idCuenta: json['id_cuenta'] as String,
      esPrincipal: rawPrincipal is bool ? rawPrincipal : (rawPrincipal == 1),
      ordenPrioridad: json['orden_prioridad'] as int? ?? 1,
      preguntarSiempre: rawPreguntar is bool ? rawPreguntar : (rawPreguntar == 1),
      creadoEn: json['creadoEn'] ?? json['creado_en'] as String,
      eliminadoEn: json['eliminadoEn'] ?? json['eliminado_en'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'id_usuario': idUsuario,
      'id_tarjeta': idTarjeta,
      'id_cuenta': idCuenta,
      'es_principal': esPrincipal ? 1 : 0,
      'orden_prioridad': ordenPrioridad,
      'preguntar_siempre': preguntarSiempre ? 1 : 0,
      'creado_en': creadoEn,
      'eliminado_en': eliminadoEn,
      'actualizado_en': actualizadoEn,
    };
  }
}

// --- ESTRATEGIA / CATEGORÍA (TIPO: 1=INGRESO, 2=GASTO) ---
class Categoria implements BaseEntidad {
  @override
  final String id;
  @override
  final String? idUsuario;
  @override
  final int? pendienteSincronizar;
  @override
  final String? actualizadoEn;

  final String nombre;
  final int tipo; // 1: Ingreso, 2: Gasto
  final String icono;
  final String moneda;
  final double montoPresupuesto;
  final String? idPadre;
  final String creadoEn;
  final String? eliminadoEn;

  Categoria({
    required this.id,
    this.idUsuario,
    this.pendienteSincronizar = 0,
    this.actualizadoEn,
    required this.nombre,
    required this.tipo,
    required this.icono,
    required this.moneda,
    required this.montoPresupuesto,
    this.idPadre,
    required this.creadoEn,
    this.eliminadoEn,
  });

  Categoria copyWith({
    String? id,
    String? idUsuario,
    int? pendienteSincronizar,
    String? actualizadoEn,
    String? nombre,
    int? tipo,
    String? icono,
    String? moneda,
    double? montoPresupuesto,
    String? idPadre,
    String? creadoEn,
    String? eliminadoEn,
  }) {
    return Categoria(
      id: id ?? this.id,
      idUsuario: idUsuario ?? this.idUsuario,
      pendienteSincronizar: pendienteSincronizar ?? this.pendienteSincronizar,
      actualizadoEn: actualizadoEn ?? this.actualizadoEn,
      nombre: nombre ?? this.nombre,
      tipo: tipo ?? this.tipo,
      icono: icono ?? this.icono,
      moneda: moneda ?? this.moneda,
      montoPresupuesto: montoPresupuesto ?? this.montoPresupuesto,
      idPadre: idPadre ?? this.idPadre,
      creadoEn: creadoEn ?? this.creadoEn,
      eliminadoEn: eliminadoEn ?? this.eliminadoEn,
    );
  }

  factory Categoria.fromJson(Map<String, dynamic> json) {
    return Categoria(
      id: json['id'] as String,
      idUsuario: json['id_usuario'] as String?,
      pendienteSincronizar: json['pendienteSincronizar'] ?? json['pendiente_sincronizar'] ?? 0 as int?,
      actualizadoEn: json['actualizadoEn'] ?? json['actualizado_en'] as String?,
      nombre: json['nombre'] as String,
      tipo: json['tipo'] as int,
      icono: json['icono'] as String,
      moneda: json['moneda'] as String,
      montoPresupuesto: (json['monto_presupuesto'] as num?)?.toDouble() ?? 0.0,
      idPadre: json['id_padre'] as String?,
      creadoEn: json['creadoEn'] ?? json['creado_en'] as String,
      eliminadoEn: json['eliminado_en'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'id_usuario': idUsuario,
      'nombre': nombre,
      'tipo': tipo,
      'icono': icono,
      'moneda': moneda,
      'monto_presupuesto': montoPresupuesto,
      'id_padre': idPadre,
      'creado_en': creadoEn,
      'eliminado_en': eliminadoEn,
      'actualizado_en': actualizadoEn,
    };
  }
}

// --- SUB-MODELOS COMPUESTOS DE TRANSACCIONES ---
class MetodoPago {
  final String idCuenta;
  final double monto;

  MetodoPago({required this.idCuenta, required this.monto});

  factory MetodoPago.fromJson(Map<String, dynamic> json) {
    return MetodoPago(
      idCuenta: json['idCuenta'] as String,
      monto: (json['monto'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {'idCuenta': idCuenta, 'monto': monto};
  }
}

class DetalleItem {
  final String descripcion;
  final double precio;
  final double cantidad;

  DetalleItem({
    required this.descripcion,
    required this.precio,
    required this.cantidad,
  });

  factory DetalleItem.fromJson(Map<String, dynamic> json) {
    return DetalleItem(
      descripcion: json['descripcion'] as String,
      precio: (json['precio'] as num?)?.toDouble() ?? 0.0,
      cantidad: (json['cantidad'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {'descripcion': descripcion, 'precio': precio, 'cantidad': cantidad};
  }
}

class Colaborador {
  final String nombre;
  final double monto;
  final int estado; // 1: PENDIENTE, 2: PAGADO, 3: PARCIAL
  final String? idPrestamo;
  final List<MetodoPago>? pagosIniciales;

  Colaborador({
    required this.nombre,
    required this.monto,
    required this.estado,
    this.idPrestamo,
    this.pagosIniciales,
  });

  factory Colaborador.fromJson(Map<String, dynamic> json) {
    final rawPagos = json['pagosIniciales'] as List?;
    return Colaborador(
      nombre: json['nombre'] as String,
      monto: (json['monto'] as num?)?.toDouble() ?? 0.0,
      estado: json['estado'] as int? ?? 1,
      idPrestamo: json['idPrestamo'] as String?,
      pagosIniciales: rawPagos?.map((p) => MetodoPago.fromJson(p as Map<String, dynamic>)).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'nombre': nombre,
      'monto': monto,
      'estado': estado,
      'idPrestamo': idPrestamo,
      'pagosIniciales': pagosIniciales?.map((p) => p.toJson()).toList(),
    };
  }
}

class PlanCuotas {
  final int cuotasTotales;
  final int cuotasPagadas;
  final double montoCuota;

  PlanCuotas({
    required this.cuotasTotales,
    required this.cuotasPagadas,
    required this.montoCuota,
  });

  PlanCuotas copyWith({
    int? cuotasTotales,
    int? cuotasPagadas,
    double? montoCuota,
  }) {
    return PlanCuotas(
      cuotasTotales: cuotasTotales ?? this.cuotasTotales,
      cuotasPagadas: cuotasPagadas ?? this.cuotasPagadas,
      montoCuota: montoCuota ?? this.montoCuota,
    );
  }

  factory PlanCuotas.fromJson(Map<String, dynamic> json) {
    return PlanCuotas(
      cuotasTotales: json['cuotasTotales'] as int,
      cuotasPagadas: json['cuotasPagadas'] as int,
      montoCuota: (json['montoCuota'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'cuotasTotales': cuotasTotales,
      'cuotasPagadas': cuotasPagadas,
      'montoCuota': montoCuota,
    };
  }
}

// --- TRANSACCIONES ---
class Transaccion implements BaseEntidad {
  @override
  final String id;
  @override
  final String? idUsuario;
  @override
  final int? pendienteSincronizar;
  @override
  final String? actualizadoEn;

  final int tipo; // 1: INGRESO, 2: GASTO, 3: TRASLADO
  final double monto;
  final String moneda;
  final String descripcion;
  final String fecha;
  final int estado; // 1: PROCESADO, 2: ANULADO, 3: PENDIENTE

  final String? idCuentaOrigen;
  final String? idCuentaDestino;
  final String? idTarjeta;
  final String? idCategoria;
  final String? creadoEn;

  final List<DetalleItem>? detalles;
  final List<Colaborador>? colaboradores;
  final bool esCompraCuotas;
  final PlanCuotas? configCuotas;
  final String? idDeudaAsociada;
  final String? comprobanteUrl;
  final bool pendienteSubidaImagen;

  final String? ubicacion;
  final String? etiquetas;
  final double? tipoCambioAplicado;
  final double? feeTransferencia;
  final bool conciliada;
  final String? idTransaccionRed;
  final String? eliminadoEn;

  Transaccion({
    required this.id,
    this.idUsuario,
    this.pendienteSincronizar = 0,
    this.actualizadoEn,
    required this.tipo,
    required this.monto,
    required this.moneda,
    required this.descripcion,
    required this.fecha,
    required this.estado,
    this.idCuentaOrigen,
    this.idCuentaDestino,
    this.idTarjeta,
    this.idCategoria,
    this.creadoEn,
    this.detalles,
    this.colaboradores,
    this.esCompraCuotas = false,
    this.configCuotas,
    this.idDeudaAsociada,
    this.comprobanteUrl,
    this.pendienteSubidaImagen = false,
    this.ubicacion,
    this.etiquetas,
    this.tipoCambioAplicado,
    this.feeTransferencia,
    this.conciliada = false,
    this.idTransaccionRed,
    this.eliminadoEn,
  });

  Transaccion copyWith({
    String? id,
    String? idUsuario,
    int? pendienteSincronizar,
    String? actualizadoEn,
    int? tipo,
    double? monto,
    String? moneda,
    String? descripcion,
    String? fecha,
    int? estado,
    String? idCuentaOrigen,
    String? idCuentaDestino,
    String? idTarjeta,
    String? idCategoria,
    String? creadoEn,
    List<DetalleItem>? detalles,
    List<Colaborador>? colaboradores,
    bool? esCompraCuotas,
    PlanCuotas? configCuotas,
    String? idDeudaAsociada,
    String? comprobanteUrl,
    bool? pendienteSubidaImagen,
    String? ubicacion,
    String? etiquetas,
    double? tipoCambioAplicado,
    double? feeTransferencia,
    bool? conciliada,
    String? idTransaccionRed,
    String? eliminadoEn,
  }) {
    return Transaccion(
      id: id ?? this.id,
      idUsuario: idUsuario ?? this.idUsuario,
      pendienteSincronizar: pendienteSincronizar ?? this.pendienteSincronizar,
      actualizadoEn: actualizadoEn ?? this.actualizadoEn,
      tipo: tipo ?? this.tipo,
      monto: monto ?? this.monto,
      moneda: moneda ?? this.moneda,
      descripcion: descripcion ?? this.descripcion,
      fecha: fecha ?? this.fecha,
      estado: estado ?? this.estado,
      idCuentaOrigen: idCuentaOrigen ?? this.idCuentaOrigen,
      idCuentaDestino: idCuentaDestino ?? this.idCuentaDestino,
      idTarjeta: idTarjeta ?? this.idTarjeta,
      idCategoria: idCategoria ?? this.idCategoria,
      creadoEn: creadoEn ?? this.creadoEn,
      detalles: detalles ?? this.detalles,
      colaboradores: colaboradores ?? this.colaboradores,
      esCompraCuotas: esCompraCuotas ?? this.esCompraCuotas,
      configCuotas: configCuotas ?? this.configCuotas,
      idDeudaAsociada: idDeudaAsociada ?? this.idDeudaAsociada,
      comprobanteUrl: comprobanteUrl ?? this.comprobanteUrl,
      pendienteSubidaImagen: pendienteSubidaImagen ?? this.pendienteSubidaImagen,
      ubicacion: ubicacion ?? this.ubicacion,
      etiquetas: etiquetas ?? this.etiquetas,
      tipoCambioAplicado: tipoCambioAplicado ?? this.tipoCambioAplicado,
      feeTransferencia: feeTransferencia ?? this.feeTransferencia,
      conciliada: conciliada ?? this.conciliada,
      idTransaccionRed: idTransaccionRed ?? this.idTransaccionRed,
      eliminadoEn: eliminadoEn ?? this.eliminadoEn,
    );
  }

  factory Transaccion.fromJson(Map<String, dynamic> json) {
    final rawDetalles = json['detalles'] as List?;
    final rawColabs = json['colaboradores'] as List?;
    final rawCuotas = json['configCuotas'] ?? json['config_cuotas'];
    final rawConciliada = json['conciliada'];
    final rawTipo = json['tipo'];

    int parsedTipo = 2; // Default to Gasto (2)
    if (rawTipo is int) {
      parsedTipo = rawTipo;
    } else if (rawTipo is String) {
      if (rawTipo == 'income' || rawTipo == '1') {
        parsedTipo = 1;
      } else if (rawTipo == 'expense' || rawTipo == '2') {
        parsedTipo = 2;
      } else if (rawTipo == 'transfer' || rawTipo == '3') {
        parsedTipo = 3;
      }
    }

    return Transaccion(
      id: json['id'] as String,
      idUsuario: json['id_usuario'] as String?,
      pendienteSincronizar: json['pendienteSincronizar'] ?? json['pendiente_sincronizar'] ?? 0 as int?,
      actualizadoEn: json['actualizadoEn'] ?? json['actualizado_en'] as String?,
      tipo: parsedTipo,
      monto: (json['monto'] as num?)?.toDouble() ?? 0.0,
      moneda: json['moneda'] as String,
      descripcion: json['descripcion'] as String,
      fecha: json['fecha'] as String,
      estado: json['estado'] as int? ?? 1,
      idCuentaOrigen: json['id_cuenta_origen'] as String?,
      idCuentaDestino: json['id_cuenta_destino'] as String?,
      idTarjeta: json['id_tarjeta'] as String?,
      idCategoria: json['id_categoria'] as String?,
      creadoEn: json['creadoEn'] ?? json['creado_en'] as String?,
      detalles: rawDetalles?.map((d) => DetalleItem.fromJson(d as Map<String, dynamic>)).toList(),
      colaboradores: rawColabs?.map((c) => Colaborador.fromJson(c as Map<String, dynamic>)).toList(),
      esCompraCuotas: json['es_compra_cuotas'] == 1 || json['esCompraCuotas'] == true,
      configCuotas: rawCuotas != null ? PlanCuotas.fromJson(rawCuotas as Map<String, dynamic>) : null,
      idDeudaAsociada: json['id_deuda_asociada'] as String?,
      comprobanteUrl: json['comprobante_url'] as String?,
      pendienteSubidaImagen: json['pendiente_subida_imagen'] == 1 || json['pendienteSubidaImagen'] == true,
      ubicacion: json['ubicacion'] as String?,
      etiquetas: json['etiquetas'] as String?,
      tipoCambioAplicado: (json['tipo_cambio_aplicado'] as num?)?.toDouble(),
      feeTransferencia: (json['fee_transferencia'] as num?)?.toDouble(),
      conciliada: rawConciliada is bool ? rawConciliada : (rawConciliada == 1),
      idTransaccionRed: json['id_transaccion_red'] as String?,
      eliminadoEn: json['eliminadoEn'] ?? json['eliminado_en'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'id_usuario': idUsuario,
      'tipo': tipo,
      'monto': monto,
      'moneda': moneda,
      'descripcion': descripcion,
      'fecha': fecha,
      'estado': estado,
      'id_cuenta_origen': idCuentaOrigen,
      'id_cuenta_destino': idCuentaDestino,
      'id_tarjeta': idTarjeta,
      'id_categoria': idCategoria,
      'creado_en': creadoEn,
      'es_compra_cuotas': esCompraCuotas ? 1 : 0,
      'config_cuotas': configCuotas?.toJson(),
      'id_deuda_asociada': idDeudaAsociada,
      'comprobante_url': comprobanteUrl,
      'pendiente_subida_imagen': pendienteSubidaImagen ? 1 : 0,
      'ubicacion': ubicacion,
      'etiquetas': etiquetas,
      'tipo_cambio_aplicado': tipoCambioAplicado,
      'fee_transferencia': feeTransferencia,
      'conciliada': conciliada ? 1 : 0,
      'id_transaccion_red': idTransaccionRed,
      'eliminado_en': eliminadoEn,
      'actualizado_en': actualizadoEn,
    };
  }
}

// --- PRESTAMOS / DEUDAS ---
class Prestamo implements BaseEntidad {
  @override
  final String id;
  @override
  final String? idUsuario;
  @override
  final int? pendienteSincronizar;
  @override
  final String? actualizadoEn;

  final bool dado; // true = Me deben, false = Debo
  final String? idUsuarioContraparte;
  final String nombrePersona;
  final String descripcion;
  final double montoOriginal;
  final double saldoPendiente;
  final double? interesesAcumulados;
  final String moneda;
  final String fechaPrestamo;
  final String? fechaVencimientoEsperada;
  final double? tasaInteres;
  final int? tipoTasa;
  final String creadoEn;
  final String? idTransaccionOrigen;
  final int estado; // 1: ACTIVO, 2: PAGADO, 3: CONDONADO
  final String? eliminadoEn;

  Prestamo({
    required this.id,
    this.idUsuario,
    this.pendienteSincronizar = 0,
    this.actualizadoEn,
    required this.dado,
    this.idUsuarioContraparte,
    required this.nombrePersona,
    required this.descripcion,
    required this.montoOriginal,
    required this.saldoPendiente,
    this.interesesAcumulados,
    required this.moneda,
    required this.fechaPrestamo,
    this.fechaVencimientoEsperada,
    this.tasaInteres,
    this.tipoTasa,
    required this.creadoEn,
    this.idTransaccionOrigen,
    required this.estado,
    this.eliminadoEn,
  });

  Prestamo copyWith({
    String? id,
    String? idUsuario,
    int? pendienteSincronizar,
    String? actualizadoEn,
    bool? dado,
    String? idUsuarioContraparte,
    String? nombrePersona,
    String? descripcion,
    double? montoOriginal,
    double? saldoPendiente,
    double? interesesAcumulados,
    String? moneda,
    String? fechaPrestamo,
    String? fechaVencimientoEsperada,
    double? tasaInteres,
    int? tipoTasa,
    String? creadoEn,
    String? idTransaccionOrigen,
    int? estado,
    String? eliminadoEn,
  }) {
    return Prestamo(
      id: id ?? this.id,
      idUsuario: idUsuario ?? this.idUsuario,
      pendienteSincronizar: pendienteSincronizar ?? this.pendienteSincronizar,
      actualizadoEn: actualizadoEn ?? this.actualizadoEn,
      dado: dado ?? this.dado,
      idUsuarioContraparte: idUsuarioContraparte ?? this.idUsuarioContraparte,
      nombrePersona: nombrePersona ?? this.nombrePersona,
      descripcion: descripcion ?? this.descripcion,
      montoOriginal: montoOriginal ?? this.montoOriginal,
      saldoPendiente: saldoPendiente ?? this.saldoPendiente,
      interesesAcumulados: interesesAcumulados ?? this.interesesAcumulados,
      moneda: moneda ?? this.moneda,
      fechaPrestamo: fechaPrestamo ?? this.fechaPrestamo,
      fechaVencimientoEsperada: fechaVencimientoEsperada ?? this.fechaVencimientoEsperada,
      tasaInteres: tasaInteres ?? this.tasaInteres,
      tipoTasa: tipoTasa ?? this.tipoTasa,
      creadoEn: creadoEn ?? this.creadoEn,
      idTransaccionOrigen: idTransaccionOrigen ?? this.idTransaccionOrigen,
      estado: estado ?? this.estado,
      eliminadoEn: eliminadoEn ?? this.eliminadoEn,
    );
  }

  factory Prestamo.fromJson(Map<String, dynamic> json) {
    final rawDado = json['dado'];
    return Prestamo(
      id: json['id'] as String,
      idUsuario: json['id_usuario'] as String?,
      pendienteSincronizar: json['pendienteSincronizar'] ?? json['pendiente_sincronizar'] ?? 0 as int?,
      actualizadoEn: json['actualizadoEn'] ?? json['actualizado_en'] as String?,
      dado: rawDado is bool ? rawDado : (rawDado == 1),
      idUsuarioContraparte: json['id_usuario_contraparte'] as String?,
      nombrePersona: json['nombre_persona'] as String,
      descripcion: json['descripcion'] as String,
      montoOriginal: (json['monto_original'] as num?)?.toDouble() ?? 0.0,
      saldoPendiente: (json['saldo_pendiente'] as num?)?.toDouble() ?? 0.0,
      interesesAcumulados: (json['intereses_acumulados'] as num?)?.toDouble(),
      moneda: json['moneda'] as String,
      fechaPrestamo: json['fecha_prestamo'] as String,
      fechaVencimientoEsperada: json['fecha_vencimiento_esperada'] as String?,
      tasaInteres: (json['tasa_interes'] as num?)?.toDouble(),
      tipoTasa: json['tipo_tasa'] as int?,
      creadoEn: json['creadoEn'] ?? json['creado_en'] as String,
      idTransaccionOrigen: json['id_transaccion_orig'] ?? json['id_transaccion_origen'] as String?,
      estado: json['estado'] as int? ?? 1,
      eliminadoEn: json['eliminadoEn'] ?? json['eliminado_en'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'id_usuario': idUsuario,
      'dado': dado ? 1 : 0,
      'id_usuario_contraparte': idUsuarioContraparte,
      'nombre_persona': nombrePersona,
      'descripcion': descripcion,
      'monto_original': montoOriginal,
      'saldo_pendiente': saldoPendiente,
      'intereses_acumulados': interesesAcumulados,
      'moneda': moneda,
      'fecha_prestamo': fechaPrestamo,
      'fecha_vencimiento_esperada': fechaVencimientoEsperada,
      'tasa_interes': tasaInteres,
      'tipo_tasa': tipoTasa,
      'creado_en': creadoEn,
      'id_transaccion_origen': idTransaccionOrigen,
      'estado': estado,
      'eliminado_en': eliminadoEn,
      'actualizado_en': actualizadoEn,
    };
  }
}

// --- RECURRENTES (PAGOS COMPROMETIDOS O SERVICIOS) ---
class Recurrente implements BaseEntidad {
  @override
  final String id;
  @override
  final String? idUsuario;
  @override
  final int? pendienteSincronizar;
  @override
  final String? actualizadoEn;

  final String nombre;
  final int tipo; // 1: SUSCRIPCION, 2: SERVICIO, 3: INGRESO RECURRENTE
  final double montoEstimado;
  final double? montoUltimoRecibo;
  final String moneda;
  final int frecuenciaTipo; // 1: Diario, 2: Semanal, 3: Quincenal, 4: Mensual, 5: Bimestral, 6: Anual
  final int? frecuenciaIntervalo;
  final int? diaCobroEstimado;
  final String fechaInicio;
  final String? fechaFin;
  final String fechaProximoPago;
  final int estado;
  final String idCategoria;
  final String? idCuentaCargoAuto;
  final int? diasAvisoPrevio;
  final String icono;
  final bool esAutomatico;
  final bool activo;
  final String creadoEn;
  final String? eliminadoEn;

  Recurrente({
    required this.id,
    this.idUsuario,
    this.pendienteSincronizar = 0,
    this.actualizadoEn,
    required this.nombre,
    required this.tipo,
    required this.montoEstimado,
    this.montoUltimoRecibo,
    required this.moneda,
    required this.frecuenciaTipo,
    this.frecuenciaIntervalo = 1,
    this.diaCobroEstimado,
    required this.fechaInicio,
    this.fechaFin,
    required this.fechaProximoPago,
    required this.estado,
    required this.idCategoria,
    this.idCuentaCargoAuto,
    this.diasAvisoPrevio = 3,
    required this.icono,
    required this.esAutomatico,
    required this.activo,
    required this.creadoEn,
    this.eliminadoEn,
  });

  Recurrente copyWith({
    String? id,
    String? idUsuario,
    int? pendienteSincronizar,
    String? actualizadoEn,
    String? nombre,
    int? tipo,
    double? montoEstimado,
    double? montoUltimoRecibo,
    String? moneda,
    int? frecuenciaTipo,
    int? frecuenciaIntervalo,
    int? diaCobroEstimado,
    String? fechaInicio,
    String? fechaFin,
    String? fechaProximoPago,
    int? estado,
    String? idCategoria,
    String? idCuentaCargoAuto,
    int? diasAvisoPrevio,
    String? icono,
    bool? esAutomatico,
    bool? activo,
    String? creadoEn,
    String? eliminadoEn,
  }) {
    return Recurrente(
      id: id ?? this.id,
      idUsuario: idUsuario ?? this.idUsuario,
      pendienteSincronizar: pendienteSincronizar ?? this.pendienteSincronizar,
      actualizadoEn: actualizadoEn ?? this.actualizadoEn,
      nombre: nombre ?? this.nombre,
      tipo: tipo ?? this.tipo,
      montoEstimado: montoEstimado ?? this.montoEstimado,
      montoUltimoRecibo: montoUltimoRecibo ?? this.montoUltimoRecibo,
      moneda: moneda ?? this.moneda,
      frecuenciaTipo: frecuenciaTipo ?? this.frecuenciaTipo,
      frecuenciaIntervalo: frecuenciaIntervalo ?? this.frecuenciaIntervalo,
      diaCobroEstimado: diaCobroEstimado ?? this.diaCobroEstimado,
      fechaInicio: fechaInicio ?? this.fechaInicio,
      fechaFin: fechaFin ?? this.fechaFin,
      fechaProximoPago: fechaProximoPago ?? this.fechaProximoPago,
      estado: estado ?? this.estado,
      idCategoria: idCategoria ?? this.idCategoria,
      idCuentaCargoAuto: idCuentaCargoAuto ?? this.idCuentaCargoAuto,
      diasAvisoPrevio: diasAvisoPrevio ?? this.diasAvisoPrevio,
      icono: icono ?? this.icono,
      esAutomatico: esAutomatico ?? this.esAutomatico,
      activo: activo ?? this.activo,
      creadoEn: creadoEn ?? this.creadoEn,
      eliminadoEn: eliminadoEn ?? this.eliminadoEn,
    );
  }

  factory Recurrente.fromJson(Map<String, dynamic> json) {
    final rawAuto = json['es_automatico'];
    final rawActivo = json['activo'];
    return Recurrente(
      id: json['id'] as String,
      idUsuario: json['id_usuario'] as String?,
      pendienteSincronizar: json['pendienteSincronizar'] ?? json['pendiente_sincronizar'] ?? 0 as int?,
      actualizadoEn: json['actualizadoEn'] ?? json['actualizado_en'] as String?,
      nombre: json['nombre'] as String,
      tipo: json['tipo'] as int? ?? 1,
      montoEstimado: (json['monto_estimado'] as num?)?.toDouble() ?? 0.0,
      montoUltimoRecibo: (json['monto_ultimo_recibo'] as num?)?.toDouble(),
      moneda: json['moneda'] as String,
      frecuenciaTipo: json['frecuencia_tipo'] as int,
      frecuenciaIntervalo: json['frecuencia_intervalo'] as int? ?? 1,
      diaCobroEstimado: json['dia_cobro_estimado'] as int?,
      fechaInicio: json['fecha_inicio'] as String,
      fechaFin: json['fecha_fin'] as String?,
      fechaProximoPago: json['fecha_proximo_pago'] as String,
      estado: json['estado'] as int? ?? 1,
      idCategoria: json['id_categoria'] as String,
      idCuentaCargoAuto: json['id_cuenta_cargo_auto'] as String?,
      diasAvisoPrevio: json['dias_aviso_previo'] as int? ?? 3,
      icono: json['icono'] as String,
      esAutomatico: rawAuto is bool ? rawAuto : (rawAuto == 1),
      activo: rawActivo is bool ? rawActivo : (rawActivo == 1),
      creadoEn: json['creadoEn'] ?? json['creado_en'] as String,
      eliminadoEn: json['eliminadoEn'] ?? json['eliminado_en'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'id_usuario': idUsuario,
      'nombre': nombre,
      'tipo': tipo,
      'monto_estimado': montoEstimado,
      'monto_ultimo_recibo': montoUltimoRecibo,
      'moneda': moneda,
      'frecuencia_tipo': frecuenciaTipo,
      'frecuencia_intervalo': frecuenciaIntervalo,
      'dia_cobro_estimado': diaCobroEstimado,
      'fecha_inicio': fechaInicio,
      'fecha_fin': fechaFin,
      'fecha_proximo_pago': fechaProximoPago,
      'estado': estado,
      'id_categoria': idCategoria,
      'id_cuenta_cargo_auto': idCuentaCargoAuto,
      'dias_aviso_previo': diasAvisoPrevio,
      'icono': icono,
      'es_automatico': esAutomatico ? 1 : 0,
      'activo': activo ? 1 : 0,
      'creado_en': creadoEn,
      'eliminado_en': eliminadoEn,
      'actualizado_en': actualizadoEn,
    };
  }
}

// --- METAS DE AHORRO ---
class Meta implements BaseEntidad {
  @override
  final String id;
  @override
  final String? idUsuario;
  @override
  final int? pendienteSincronizar;
  @override
  final String? actualizadoEn;

  final String nombre;
  final double montoObjetivo;
  final double montoActual;
  final String moneda;
  final String fechaLimite;
  final String icono;
  final String creadoEn;
  final String? eliminadoEn;

  Meta({
    required this.id,
    this.idUsuario,
    this.pendienteSincronizar = 0,
    this.actualizadoEn,
    required this.nombre,
    required this.montoObjetivo,
    required this.montoActual,
    required this.moneda,
    required this.fechaLimite,
    required this.icono,
    required this.creadoEn,
    this.eliminadoEn,
  });

  Meta copyWith({
    String? id,
    String? idUsuario,
    int? pendienteSincronizar,
    String? actualizadoEn,
    String? nombre,
    double? montoObjetivo,
    double? montoActual,
    String? moneda,
    String? fechaLimite,
    String? icono,
    String? creadoEn,
    String? eliminadoEn,
  }) {
    return Meta(
      id: id ?? this.id,
      idUsuario: idUsuario ?? this.idUsuario,
      pendienteSincronizar: pendienteSincronizar ?? this.pendienteSincronizar,
      actualizadoEn: actualizadoEn ?? this.actualizadoEn,
      nombre: nombre ?? this.nombre,
      montoObjetivo: montoObjetivo ?? this.montoObjetivo,
      montoActual: montoActual ?? this.montoActual,
      moneda: moneda ?? this.moneda,
      fechaLimite: fechaLimite ?? this.fechaLimite,
      icono: icono ?? this.icono,
      creadoEn: creadoEn ?? this.creadoEn,
      eliminadoEn: eliminadoEn ?? this.eliminadoEn,
    );
  }

  factory Meta.fromJson(Map<String, dynamic> json) {
    return Meta(
      id: json['id'] as String,
      idUsuario: json['id_usuario'] as String?,
      pendienteSincronizar: json['pendienteSincronizar'] ?? json['pendiente_sincronizar'] ?? 0 as int?,
      actualizadoEn: json['actualizadoEn'] ?? json['actualizado_en'] as String?,
      nombre: json['nombre'] as String,
      montoObjetivo: (json['monto_objetivo'] as num?)?.toDouble() ?? 0.0,
      montoActual: (json['monto_actual'] as num?)?.toDouble() ?? 0.0,
      moneda: json['moneda'] as String,
      fechaLimite: json['fecha_limite'] as String,
      icono: json['icono'] as String,
      creadoEn: json['creadoEn'] ?? json['creado_en'] as String,
      eliminadoEn: json['eliminadoEn'] ?? json['eliminado_en'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'id_usuario': idUsuario,
      'nombre': nombre,
      'monto_objetivo': montoObjetivo,
      'monto_actual': montoActual,
      'moneda': moneda,
      'fecha_limite': fechaLimite,
      'icono': icono,
      'creado_en': creadoEn,
      'eliminado_en': eliminadoEn,
      'actualizado_en': actualizadoEn,
    };
  }
}

// --- COTIZACIÓN / TIPO DE CAMBIO (HISTORIAL DIARIO) ---
class Cotizacion implements BaseEntidad {
  @override
  final String id;
  @override
  final String? idUsuario;
  @override
  final int? pendienteSincronizar;
  @override
  final String? actualizadoEn;

  final String tipo; // 'USD_PEN'
  final double compra;
  final double venta;
  final String fuente;
  final String fecha; // 'YYYY-MM-DD'

  Cotizacion({
    required this.id,
    this.idUsuario,
    this.pendienteSincronizar = 0,
    this.actualizadoEn,
    required this.tipo,
    required this.compra,
    required this.venta,
    required this.fuente,
    required this.fecha,
  });

  Cotizacion copyWith({
    String? id,
    String? idUsuario,
    int? pendienteSincronizar,
    String? actualizadoEn,
    String? tipo,
    double? compra,
    double? venta,
    String? fuente,
    String? fecha,
  }) {
    return Cotizacion(
      id: id ?? this.id,
      idUsuario: idUsuario ?? this.idUsuario,
      pendienteSincronizar: pendienteSincronizar ?? this.pendienteSincronizar,
      actualizadoEn: actualizadoEn ?? this.actualizadoEn,
      tipo: tipo ?? this.tipo,
      compra: compra ?? this.compra,
      venta: venta ?? this.venta,
      fuente: fuente ?? this.fuente,
      fecha: fecha ?? this.fecha,
    );
  }

  factory Cotizacion.fromJson(Map<String, dynamic> json) {
    return Cotizacion(
      id: json['id'] as String,
      idUsuario: json['id_usuario'] as String?,
      pendienteSincronizar: json['pendienteSincronizar'] ?? json['pendiente_sincronizar'] ?? 0 as int?,
      actualizadoEn: json['actualizadoEn'] ?? json['actualizado_en'] as String?,
      tipo: json['tipo'] as String,
      compra: (json['compra'] as num?)?.toDouble() ?? 0.0,
      venta: (json['venta'] as num?)?.toDouble() ?? 0.0,
      fuente: json['fuente'] as String,
      fecha: json['fecha'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'id_usuario': idUsuario,
      'tipo': tipo,
      'compra': compra,
      'venta': venta,
      'fuente': fuente,
      'fecha': fecha,
      'actualizado_en': actualizadoEn,
    };
  }
}

// --- PRESET TRANSACCIÓN ---
class PresetTransaccion implements BaseEntidad {
  @override
  final String id;
  @override
  final String? idUsuario;
  @override
  final int? pendienteSincronizar;
  @override
  final String? actualizadoEn;

  final String nombre;
  final String icono;
  final String color;
  final int tipo; // 1: Ingreso, 2: Gasto, 3: Traslado
  final String moneda;
  final double? montoBase;
  final String? descripcionBase;
  final String? idCategoria;
  final String? idCuentaOrigen;
  final String? idCuentaDestino;
  final String? idTarjeta;

  PresetTransaccion({
    required this.id,
    this.idUsuario,
    this.pendienteSincronizar = 0,
    this.actualizadoEn,
    required this.nombre,
    required this.icono,
    required this.color,
    required this.tipo,
    required this.moneda,
    this.montoBase,
    this.descripcionBase,
    this.idCategoria,
    this.idCuentaOrigen,
    this.idCuentaDestino,
    this.idTarjeta,
  });

  PresetTransaccion copyWith({
    String? id,
    String? idUsuario,
    int? pendienteSincronizar,
    String? actualizadoEn,
    String? nombre,
    String? icono,
    String? color,
    int? tipo,
    String? moneda,
    double? montoBase,
    String? descripcionBase,
    String? idCategoria,
    String? idCuentaOrigen,
    String? idCuentaDestino,
    String? idTarjeta,
  }) {
    return PresetTransaccion(
      id: id ?? this.id,
      idUsuario: idUsuario ?? this.idUsuario,
      pendienteSincronizar: pendienteSincronizar ?? this.pendienteSincronizar,
      actualizadoEn: actualizadoEn ?? this.actualizadoEn,
      nombre: nombre ?? this.nombre,
      icono: icono ?? this.icono,
      color: color ?? this.color,
      tipo: tipo ?? this.tipo,
      moneda: moneda ?? this.moneda,
      montoBase: montoBase ?? this.montoBase,
      descripcionBase: descripcionBase ?? this.descripcionBase,
      idCategoria: idCategoria ?? this.idCategoria,
      idCuentaOrigen: idCuentaOrigen ?? this.idCuentaOrigen,
      idCuentaDestino: idCuentaDestino ?? this.idCuentaDestino,
      idTarjeta: idTarjeta ?? this.idTarjeta,
    );
  }

  factory PresetTransaccion.fromJson(Map<String, dynamic> json) {
    return PresetTransaccion(
      id: json['id'] as String,
      idUsuario: json['id_usuario'] as String?,
      pendienteSincronizar: json['pendienteSincronizar'] ?? json['pendiente_sincronizar'] ?? 0 as int?,
      actualizadoEn: json['actualizadoEn'] ?? json['actualizado_en'] as String?,
      nombre: json['nombre'] as String,
      icono: json['icono'] as String,
      color: json['color'] as String,
      tipo: json['tipo'] as int,
      moneda: json['moneda'] as String,
      montoBase: (json['monto_base'] ?? json['montoBase'] as num?)?.toDouble(),
      descripcionBase: json['descripcion_base'] ?? json['descripcionBase'] as String?,
      idCategoria: json['id_categoria'] ?? json['idCategoria'] as String?,
      idCuentaOrigen: json['id_cuenta_origen'] ?? json['idCuentaOrigen'] as String?,
      idCuentaDestino: json['id_cuenta_destino'] ?? json['idCuentaDestino'] as String?,
      idTarjeta: json['id_tarjeta'] ?? json['idTarjeta'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'id_usuario': idUsuario,
      'nombre': nombre,
      'icono': icono,
      'color': color,
      'tipo': tipo,
      'moneda': moneda,
      'monto_base': montoBase,
      'descripcion_base': descripcionBase,
      'id_categoria': idCategoria,
      'id_cuenta_origen': idCuentaOrigen,
      'id_cuenta_destino': idCuentaDestino,
      'id_tarjeta': idTarjeta,
      'actualizado_en': actualizadoEn,
    };
  }
}

// --- CATALOGO CATEGORIA ---
class CatalogoCategoria {
  final String id;
  final String nombre;
  final int tipo;
  final String icono;
  final String creadoEn;
  final String? actualizadoEn;
  final String? eliminadoEn;

  CatalogoCategoria({
    required this.id,
    required this.nombre,
    required this.tipo,
    required this.icono,
    required this.creadoEn,
    this.actualizadoEn,
    this.eliminadoEn,
  });

  factory CatalogoCategoria.fromJson(Map<String, dynamic> json) {
    return CatalogoCategoria(
      id: json['id'] as String,
      nombre: json['nombre'] as String,
      tipo: json['tipo'] as int,
      icono: json['icono'] as String,
      creadoEn: json['creado_en'] as String,
      actualizadoEn: json['actualizado_en'] as String?,
      eliminadoEn: json['eliminado_en'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nombre': nombre,
      'tipo': tipo,
      'icono': icono,
      'creado_en': creadoEn,
      'actualizado_en': actualizadoEn,
      'eliminado_en': eliminadoEn,
    };
  }
}

// --- ETIQUETA ---
class Etiqueta {
  final String id;
  final String idUsuario;
  final String nombre;
  final String color;
  final String creadoEn;
  final String? eliminadoEn;

  Etiqueta({
    required this.id,
    required this.idUsuario,
    required this.nombre,
    required this.color,
    required this.creadoEn,
    this.eliminadoEn,
  });

  factory Etiqueta.fromJson(Map<String, dynamic> json) {
    return Etiqueta(
      id: json['id'] as String,
      idUsuario: json['id_usuario'] as String,
      nombre: json['nombre'] as String,
      color: json['color'] as String,
      creadoEn: json['creado_en'] as String,
      eliminadoEn: json['eliminado_en'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'id_usuario': idUsuario,
      'nombre': nombre,
      'color': color,
      'creado_en': creadoEn,
      'eliminado_en': eliminadoEn,
    };
  }
}

// --- TRANSACCION COLABORADOR ---
class TransaccionColaborador {
  final String id;
  final String idUsuario;
  final String idTransaccion;
  final String? idUsuarioColaborador;
  final String? nombreExterno;
  final double montoParticipacion;
  final int estadoPago; // 1: PENDIENTE, 2: PAGADO, 3: PARCIAL
  final String? idPrestamoGenerado;
  final String creadoEn;
  final String? actualizadoEn;
  final String? eliminadoEn;

  TransaccionColaborador({
    required this.id,
    required this.idUsuario,
    required this.idTransaccion,
    this.idUsuarioColaborador,
    this.nombreExterno,
    required this.montoParticipacion,
    required this.estadoPago,
    this.idPrestamoGenerado,
    required this.creadoEn,
    this.actualizadoEn,
    this.eliminadoEn,
  });

  factory TransaccionColaborador.fromJson(Map<String, dynamic> json) {
    return TransaccionColaborador(
      id: json['id'] as String,
      idUsuario: json['id_usuario'] as String,
      idTransaccion: json['id_transaccion'] as String,
      idUsuarioColaborador: json['id_usuario_colaborador'] as String?,
      nombreExterno: json['nombre_externo'] as String?,
      montoParticipacion: (json['monto_participacion'] as num?)?.toDouble() ?? 0.0,
      estadoPago: json['estado_pago'] as int? ?? 1,
      idPrestamoGenerado: json['id_prestamo_generado'] as String?,
      creadoEn: json['creado_en'] as String,
      actualizadoEn: json['actualizado_en'] as String?,
      eliminadoEn: json['eliminado_en'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'id_usuario': idUsuario,
      'id_transaccion': idTransaccion,
      'id_usuario_colaborador': idUsuarioColaborador,
      'nombre_externo': nombreExterno,
      'monto_participacion': montoParticipacion,
      'estado_pago': estadoPago,
      'id_prestamo_generado': idPrestamoGenerado,
      'creado_en': creadoEn,
      'actualizado_en': actualizadoEn,
      'eliminado_en': eliminadoEn,
    };
  }
}

// --- TRANSACCION DETALLE ---
class TransaccionDetalle {
  final String id;
  final String idUsuario;
  final String idTransaccion;
  final String descripcion;
  final int cantidad;
  final double precioUnitario;
  final double precioTotal;
  final String creadoEn;
  final String? actualizadoEn;
  final String? eliminadoEn;

  TransaccionDetalle({
    required this.id,
    required this.idUsuario,
    required this.idTransaccion,
    required this.descripcion,
    required this.cantidad,
    required this.precioUnitario,
    required this.precioTotal,
    required this.creadoEn,
    this.actualizadoEn,
    this.eliminadoEn,
  });

  factory TransaccionDetalle.fromJson(Map<String, dynamic> json) {
    return TransaccionDetalle(
      id: json['id'] as String,
      idUsuario: json['id_usuario'] as String,
      idTransaccion: json['id_transaccion'] as String,
      descripcion: json['descripcion'] as String,
      cantidad: json['cantidad'] as int? ?? 1,
      precioUnitario: (json['precio_unitario'] as num?)?.toDouble() ?? 0.0,
      precioTotal: (json['precio_total'] as num?)?.toDouble() ?? 0.0,
      creadoEn: json['creado_en'] as String,
      actualizadoEn: json['actualizado_en'] as String?,
      eliminadoEn: json['eliminado_en'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'id_usuario': idUsuario,
      'id_transaccion': idTransaccion,
      'descripcion': descripcion,
      'cantidad': cantidad,
      'precio_unitario': precioUnitario,
      'precio_total': precioTotal,
      'creado_en': creadoEn,
      'actualizado_en': actualizadoEn,
      'eliminado_en': eliminadoEn,
    };
  }
}

// --- TRANSACCION CUOTA ---
class TransaccionCuota {
  final String id;
  final String idUsuario;
  final String idTransaccionMadre;
  final int numeroCuota;
  final double cuotaBase;
  final double interes;
  final double amortizacionPrincipal;
  final double seguro;
  final double totalCuota;
  final double saldoRestante;
  final String fechaCobroEstimada;
  final int estadoPago; // 1: PENDIENTE, 2: PAGADO, 3: VENCIDO
  final String? idTransaccionPago;
  final String creadoEn;
  final String? actualizadoEn;
  final String? eliminadoEn;

  TransaccionCuota({
    required this.id,
    required this.idUsuario,
    required this.idTransaccionMadre,
    required this.numeroCuota,
    required this.cuotaBase,
    required this.interes,
    required this.amortizacionPrincipal,
    required this.seguro,
    required this.totalCuota,
    required this.saldoRestante,
    required this.fechaCobroEstimada,
    required this.estadoPago,
    this.idTransaccionPago,
    required this.creadoEn,
    this.actualizadoEn,
    this.eliminadoEn,
  });

  factory TransaccionCuota.fromJson(Map<String, dynamic> json) {
    return TransaccionCuota(
      id: json['id'] as String,
      idUsuario: json['id_usuario'] as String,
      idTransaccionMadre: json['id_transaccion_madre'] as String,
      numeroCuota: json['numero_cuota'] as int,
      cuotaBase: (json['cuota_base'] as num?)?.toDouble() ?? 0.0,
      interes: (json['interes'] as num?)?.toDouble() ?? 0.0,
      amortizacionPrincipal: (json['amortizacion_principal'] as num?)?.toDouble() ?? 0.0,
      seguro: (json['seguro'] as num?)?.toDouble() ?? 0.0,
      totalCuota: (json['total_cuota'] as num?)?.toDouble() ?? 0.0,
      saldoRestante: (json['saldo_restante'] as num?)?.toDouble() ?? 0.0,
      fechaCobroEstimada: json['fecha_cobro_estimada'] as String,
      estadoPago: json['estado_pago'] as int? ?? 1,
      idTransaccionPago: json['id_transaccion_pago'] as String?,
      creadoEn: json['creado_en'] as String,
      actualizadoEn: json['actualizado_en'] as String?,
      eliminadoEn: json['eliminado_en'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'id_usuario': idUsuario,
      'id_transaccion_madre': idTransaccionMadre,
      'numero_cuota': numeroCuota,
      'cuota_base': cuotaBase,
      'interes': interes,
      'amortizacion_principal': amortizacionPrincipal,
      'seguro': seguro,
      'total_cuota': totalCuota,
      'saldo_restante': saldoRestante,
      'fecha_cobro_estimada': fechaCobroEstimada,
      'estado_pago': estadoPago,
      'id_transaccion_pago': idTransaccionPago,
      'creado_en': creadoEn,
      'actualizado_en': actualizadoEn,
      'eliminado_en': eliminadoEn,
    };
  }
}

// --- CIERRE MENSUAL ---
class CierreMensual {
  final String id;
  final String idUsuario;
  final int periodoAnio;
  final int periodoMes;
  final double patrimonioLiquidoCierre;
  final double deudaTcCierre;
  final double totalIngresos;
  final double totalEgresos;
  final double ahorroNeto;
  final int estado;
  final String timestampCierre;

  CierreMensual({
    required this.id,
    required this.idUsuario,
    required this.periodoAnio,
    required this.periodoMes,
    required this.patrimonioLiquidoCierre,
    required this.deudaTcCierre,
    required this.totalIngresos,
    required this.totalEgresos,
    required this.ahorroNeto,
    required this.estado,
    required this.timestampCierre,
  });

  factory CierreMensual.fromJson(Map<String, dynamic> json) {
    return CierreMensual(
      id: json['id'] as String,
      idUsuario: json['id_usuario'] as String,
      periodoAnio: json['periodo_anio'] as int,
      periodoMes: json['periodo_mes'] as int,
      patrimonioLiquidoCierre: (json['patrimonio_liquido_cierre'] as num?)?.toDouble() ?? 0.0,
      deudaTcCierre: (json['deuda_tc_cierre'] as num?)?.toDouble() ?? 0.0,
      totalIngresos: (json['total_ingresos'] as num?)?.toDouble() ?? 0.0,
      totalEgresos: (json['total_egresos'] as num?)?.toDouble() ?? 0.0,
      ahorroNeto: (json['ahorro_neto'] as num?)?.toDouble() ?? 0.0,
      estado: json['estado'] as int? ?? 1,
      timestampCierre: json['timestamp_cierre'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'id_usuario': idUsuario,
      'periodo_anio': periodoAnio,
      'periodo_mes': periodoMes,
      'patrimonio_liquido_cierre': patrimonioLiquidoCierre,
      'deuda_tc_cierre': deudaTcCierre,
      'total_ingresos': totalIngresos,
      'total_egresos': totalEgresos,
      'ahorro_neto': ahorroNeto,
      'estado': estado,
      'timestamp_cierre': timestampCierre,
    };
  }
}

// --- HISTORIAL PRESUPUESTO CATEGORIA ---
class HistorialPresupuestoCategoria {
  final String id;
  final String idUsuario;
  final String idCategoria;
  final int periodoAnio;
  final int periodoMes;
  final double montoPresupuesto;
  final double montoEjecutado;
  final String creadoEn;

  HistorialPresupuestoCategoria({
    required this.id,
    required this.idUsuario,
    required this.idCategoria,
    required this.periodoAnio,
    required this.periodoMes,
    required this.montoPresupuesto,
    required this.montoEjecutado,
    required this.creadoEn,
  });

  factory HistorialPresupuestoCategoria.fromJson(Map<String, dynamic> json) {
    return HistorialPresupuestoCategoria(
      id: json['id'] as String,
      idUsuario: json['id_usuario'] as String,
      idCategoria: json['id_categoria'] as String,
      periodoAnio: json['periodo_anio'] as int,
      periodoMes: json['periodo_mes'] as int,
      montoPresupuesto: (json['monto_presupuesto'] as num?)?.toDouble() ?? 0.0,
      montoEjecutado: (json['monto_ejecutado'] as num?)?.toDouble() ?? 0.0,
      creadoEn: json['creado_en'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'id_usuario': idUsuario,
      'id_categoria': idCategoria,
      'periodo_anio': periodoAnio,
      'periodo_mes': periodoMes,
      'monto_presupuesto': montoPresupuesto,
      'monto_ejecutado': montoEjecutado,
      'creado_en': creadoEn,
    };
  }
}

// --- HISTORIAL META ---
class HistorialMeta {
  final String id;
  final String idUsuario;
  final String idMeta;
  final int periodoAnio;
  final int periodoMes;
  final double montoObjetivo;
  final double montoActualCierre;
  final String creadoEn;

  HistorialMeta({
    required this.id,
    required this.idUsuario,
    required this.idMeta,
    required this.periodoAnio,
    required this.periodoMes,
    required this.montoObjetivo,
    required this.montoActualCierre,
    required this.creadoEn,
  });

  factory HistorialMeta.fromJson(Map<String, dynamic> json) {
    return HistorialMeta(
      id: json['id'] as String,
      idUsuario: json['id_usuario'] as String,
      idMeta: json['id_meta'] as String,
      periodoAnio: json['periodo_anio'] as int,
      periodoMes: json['periodo_mes'] as int,
      montoObjetivo: (json['monto_objetivo'] as num?)?.toDouble() ?? 0.0,
      montoActualCierre: (json['monto_actual_cierre'] as num?)?.toDouble() ?? 0.0,
      creadoEn: json['creado_en'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'id_usuario': idUsuario,
      'id_meta': idMeta,
      'periodo_anio': periodoAnio,
      'periodo_mes': periodoMes,
      'monto_objetivo': montoObjetivo,
      'monto_actual_cierre': montoActualCierre,
      'creado_en': creadoEn,
    };
  }
}

// --- HISTORIAL PAGO RECURRENTE ---
class HistorialPagoRecurrente {
  final String id;
  final String idUsuario;
  final String idRecurrente;
  final int periodoAnio;
  final int periodoMes;
  final double montoPagado;
  final String? idTransaccionPago;
  final String creadoEn;

  HistorialPagoRecurrente({
    required this.id,
    required this.idUsuario,
    required this.idRecurrente,
    required this.periodoAnio,
    required this.periodoMes,
    required this.montoPagado,
    this.idTransaccionPago,
    required this.creadoEn,
  });

  factory HistorialPagoRecurrente.fromJson(Map<String, dynamic> json) {
    return HistorialPagoRecurrente(
      id: json['id'] as String,
      idUsuario: json['id_usuario'] as String,
      idRecurrente: json['id_recurrente'] as String,
      periodoAnio: json['periodo_anio'] as int,
      periodoMes: json['periodo_mes'] as int,
      montoPagado: (json['monto_pagado'] as num?)?.toDouble() ?? 0.0,
      idTransaccionPago: json['id_transaccion_pago'] as String?,
      creadoEn: json['creado_en'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'id_usuario': idUsuario,
      'id_recurrente': idRecurrente,
      'periodo_anio': periodoAnio,
      'periodo_mes': periodoMes,
      'monto_pagado': montoPagado,
      'id_transaccion_pago': idTransaccionPago,
      'creado_en': creadoEn,
    };
  }
}
