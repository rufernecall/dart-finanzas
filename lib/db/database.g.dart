// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $UsuariosTable extends Usuarios with TableInfo<$UsuariosTable, Usuario> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UsuariosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
    'email',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
    'nombre',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _avatarUrlMeta = const VerificationMeta(
    'avatarUrl',
  );
  @override
  late final GeneratedColumn<String> avatarUrl = GeneratedColumn<String>(
    'avatar_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _creadoEnMeta = const VerificationMeta(
    'creadoEn',
  );
  @override
  late final GeneratedColumn<String> creadoEn = GeneratedColumn<String>(
    'creado_en',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _eliminadoEnMeta = const VerificationMeta(
    'eliminadoEn',
  );
  @override
  late final GeneratedColumn<String> eliminadoEn = GeneratedColumn<String>(
    'eliminado_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _esAdminMeta = const VerificationMeta(
    'esAdmin',
  );
  @override
  late final GeneratedColumn<bool> esAdmin = GeneratedColumn<bool>(
    'es_admin',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("es_admin" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    email,
    nombre,
    avatarUrl,
    creadoEn,
    eliminadoEn,
    esAdmin,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'usuarios';
  @override
  VerificationContext validateIntegrity(
    Insertable<Usuario> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
      );
    } else if (isInserting) {
      context.missing(_emailMeta);
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('avatar_url')) {
      context.handle(
        _avatarUrlMeta,
        avatarUrl.isAcceptableOrUnknown(data['avatar_url']!, _avatarUrlMeta),
      );
    }
    if (data.containsKey('creado_en')) {
      context.handle(
        _creadoEnMeta,
        creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta),
      );
    } else if (isInserting) {
      context.missing(_creadoEnMeta);
    }
    if (data.containsKey('eliminado_en')) {
      context.handle(
        _eliminadoEnMeta,
        eliminadoEn.isAcceptableOrUnknown(
          data['eliminado_en']!,
          _eliminadoEnMeta,
        ),
      );
    }
    if (data.containsKey('es_admin')) {
      context.handle(
        _esAdminMeta,
        esAdmin.isAcceptableOrUnknown(data['es_admin']!, _esAdminMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Usuario map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Usuario(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      )!,
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      )!,
      avatarUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}avatar_url'],
      ),
      creadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}creado_en'],
      )!,
      eliminadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}eliminado_en'],
      ),
      esAdmin: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}es_admin'],
      )!,
    );
  }

  @override
  $UsuariosTable createAlias(String alias) {
    return $UsuariosTable(attachedDatabase, alias);
  }
}

class Usuario extends DataClass implements Insertable<Usuario> {
  final String id;
  final String email;
  final String nombre;
  final String? avatarUrl;
  final String creadoEn;
  final String? eliminadoEn;
  final bool esAdmin;
  const Usuario({
    required this.id,
    required this.email,
    required this.nombre,
    this.avatarUrl,
    required this.creadoEn,
    this.eliminadoEn,
    required this.esAdmin,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['email'] = Variable<String>(email);
    map['nombre'] = Variable<String>(nombre);
    if (!nullToAbsent || avatarUrl != null) {
      map['avatar_url'] = Variable<String>(avatarUrl);
    }
    map['creado_en'] = Variable<String>(creadoEn);
    if (!nullToAbsent || eliminadoEn != null) {
      map['eliminado_en'] = Variable<String>(eliminadoEn);
    }
    map['es_admin'] = Variable<bool>(esAdmin);
    return map;
  }

  UsuariosCompanion toCompanion(bool nullToAbsent) {
    return UsuariosCompanion(
      id: Value(id),
      email: Value(email),
      nombre: Value(nombre),
      avatarUrl: avatarUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(avatarUrl),
      creadoEn: Value(creadoEn),
      eliminadoEn: eliminadoEn == null && nullToAbsent
          ? const Value.absent()
          : Value(eliminadoEn),
      esAdmin: Value(esAdmin),
    );
  }

  factory Usuario.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Usuario(
      id: serializer.fromJson<String>(json['id']),
      email: serializer.fromJson<String>(json['email']),
      nombre: serializer.fromJson<String>(json['nombre']),
      avatarUrl: serializer.fromJson<String?>(json['avatarUrl']),
      creadoEn: serializer.fromJson<String>(json['creadoEn']),
      eliminadoEn: serializer.fromJson<String?>(json['eliminadoEn']),
      esAdmin: serializer.fromJson<bool>(json['esAdmin']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'email': serializer.toJson<String>(email),
      'nombre': serializer.toJson<String>(nombre),
      'avatarUrl': serializer.toJson<String?>(avatarUrl),
      'creadoEn': serializer.toJson<String>(creadoEn),
      'eliminadoEn': serializer.toJson<String?>(eliminadoEn),
      'esAdmin': serializer.toJson<bool>(esAdmin),
    };
  }

  Usuario copyWith({
    String? id,
    String? email,
    String? nombre,
    Value<String?> avatarUrl = const Value.absent(),
    String? creadoEn,
    Value<String?> eliminadoEn = const Value.absent(),
    bool? esAdmin,
  }) => Usuario(
    id: id ?? this.id,
    email: email ?? this.email,
    nombre: nombre ?? this.nombre,
    avatarUrl: avatarUrl.present ? avatarUrl.value : this.avatarUrl,
    creadoEn: creadoEn ?? this.creadoEn,
    eliminadoEn: eliminadoEn.present ? eliminadoEn.value : this.eliminadoEn,
    esAdmin: esAdmin ?? this.esAdmin,
  );
  Usuario copyWithCompanion(UsuariosCompanion data) {
    return Usuario(
      id: data.id.present ? data.id.value : this.id,
      email: data.email.present ? data.email.value : this.email,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      avatarUrl: data.avatarUrl.present ? data.avatarUrl.value : this.avatarUrl,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
      eliminadoEn: data.eliminadoEn.present
          ? data.eliminadoEn.value
          : this.eliminadoEn,
      esAdmin: data.esAdmin.present ? data.esAdmin.value : this.esAdmin,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Usuario(')
          ..write('id: $id, ')
          ..write('email: $email, ')
          ..write('nombre: $nombre, ')
          ..write('avatarUrl: $avatarUrl, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('eliminadoEn: $eliminadoEn, ')
          ..write('esAdmin: $esAdmin')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, email, nombre, avatarUrl, creadoEn, eliminadoEn, esAdmin);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Usuario &&
          other.id == this.id &&
          other.email == this.email &&
          other.nombre == this.nombre &&
          other.avatarUrl == this.avatarUrl &&
          other.creadoEn == this.creadoEn &&
          other.eliminadoEn == this.eliminadoEn &&
          other.esAdmin == this.esAdmin);
}

class UsuariosCompanion extends UpdateCompanion<Usuario> {
  final Value<String> id;
  final Value<String> email;
  final Value<String> nombre;
  final Value<String?> avatarUrl;
  final Value<String> creadoEn;
  final Value<String?> eliminadoEn;
  final Value<bool> esAdmin;
  final Value<int> rowid;
  const UsuariosCompanion({
    this.id = const Value.absent(),
    this.email = const Value.absent(),
    this.nombre = const Value.absent(),
    this.avatarUrl = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.eliminadoEn = const Value.absent(),
    this.esAdmin = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UsuariosCompanion.insert({
    required String id,
    required String email,
    required String nombre,
    this.avatarUrl = const Value.absent(),
    required String creadoEn,
    this.eliminadoEn = const Value.absent(),
    this.esAdmin = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       email = Value(email),
       nombre = Value(nombre),
       creadoEn = Value(creadoEn);
  static Insertable<Usuario> custom({
    Expression<String>? id,
    Expression<String>? email,
    Expression<String>? nombre,
    Expression<String>? avatarUrl,
    Expression<String>? creadoEn,
    Expression<String>? eliminadoEn,
    Expression<bool>? esAdmin,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (email != null) 'email': email,
      if (nombre != null) 'nombre': nombre,
      if (avatarUrl != null) 'avatar_url': avatarUrl,
      if (creadoEn != null) 'creado_en': creadoEn,
      if (eliminadoEn != null) 'eliminado_en': eliminadoEn,
      if (esAdmin != null) 'es_admin': esAdmin,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UsuariosCompanion copyWith({
    Value<String>? id,
    Value<String>? email,
    Value<String>? nombre,
    Value<String?>? avatarUrl,
    Value<String>? creadoEn,
    Value<String?>? eliminadoEn,
    Value<bool>? esAdmin,
    Value<int>? rowid,
  }) {
    return UsuariosCompanion(
      id: id ?? this.id,
      email: email ?? this.email,
      nombre: nombre ?? this.nombre,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      creadoEn: creadoEn ?? this.creadoEn,
      eliminadoEn: eliminadoEn ?? this.eliminadoEn,
      esAdmin: esAdmin ?? this.esAdmin,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (avatarUrl.present) {
      map['avatar_url'] = Variable<String>(avatarUrl.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<String>(creadoEn.value);
    }
    if (eliminadoEn.present) {
      map['eliminado_en'] = Variable<String>(eliminadoEn.value);
    }
    if (esAdmin.present) {
      map['es_admin'] = Variable<bool>(esAdmin.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UsuariosCompanion(')
          ..write('id: $id, ')
          ..write('email: $email, ')
          ..write('nombre: $nombre, ')
          ..write('avatarUrl: $avatarUrl, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('eliminadoEn: $eliminadoEn, ')
          ..write('esAdmin: $esAdmin, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $InstitucionesTable extends Instituciones
    with TableInfo<$InstitucionesTable, Institucione> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InstitucionesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idUsuarioMeta = const VerificationMeta(
    'idUsuario',
  );
  @override
  late final GeneratedColumn<String> idUsuario = GeneratedColumn<String>(
    'id_usuario',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pendienteSincronizarMeta =
      const VerificationMeta('pendienteSincronizar');
  @override
  late final GeneratedColumn<int> pendienteSincronizar = GeneratedColumn<int>(
    'pendiente_sincronizar',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _actualizadoEnMeta = const VerificationMeta(
    'actualizadoEn',
  );
  @override
  late final GeneratedColumn<String> actualizadoEn = GeneratedColumn<String>(
    'actualizado_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
    'nombre',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _iconoMeta = const VerificationMeta('icono');
  @override
  late final GeneratedColumn<String> icono = GeneratedColumn<String>(
    'icono',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fondoHexMeta = const VerificationMeta(
    'fondoHex',
  );
  @override
  late final GeneratedColumn<String> fondoHex = GeneratedColumn<String>(
    'fondo_hex',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tipoMeta = const VerificationMeta('tipo');
  @override
  late final GeneratedColumn<int> tipo = GeneratedColumn<int>(
    'tipo',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _paisMeta = const VerificationMeta('pais');
  @override
  late final GeneratedColumn<String> pais = GeneratedColumn<String>(
    'pais',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _creadoEnMeta = const VerificationMeta(
    'creadoEn',
  );
  @override
  late final GeneratedColumn<String> creadoEn = GeneratedColumn<String>(
    'creado_en',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _eliminadoEnMeta = const VerificationMeta(
    'eliminadoEn',
  );
  @override
  late final GeneratedColumn<String> eliminadoEn = GeneratedColumn<String>(
    'eliminado_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    idUsuario,
    pendienteSincronizar,
    actualizadoEn,
    nombre,
    icono,
    fondoHex,
    tipo,
    pais,
    creadoEn,
    eliminadoEn,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'catalogo_instituciones';
  @override
  VerificationContext validateIntegrity(
    Insertable<Institucione> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('id_usuario')) {
      context.handle(
        _idUsuarioMeta,
        idUsuario.isAcceptableOrUnknown(data['id_usuario']!, _idUsuarioMeta),
      );
    }
    if (data.containsKey('pendiente_sincronizar')) {
      context.handle(
        _pendienteSincronizarMeta,
        pendienteSincronizar.isAcceptableOrUnknown(
          data['pendiente_sincronizar']!,
          _pendienteSincronizarMeta,
        ),
      );
    }
    if (data.containsKey('actualizado_en')) {
      context.handle(
        _actualizadoEnMeta,
        actualizadoEn.isAcceptableOrUnknown(
          data['actualizado_en']!,
          _actualizadoEnMeta,
        ),
      );
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('icono')) {
      context.handle(
        _iconoMeta,
        icono.isAcceptableOrUnknown(data['icono']!, _iconoMeta),
      );
    } else if (isInserting) {
      context.missing(_iconoMeta);
    }
    if (data.containsKey('fondo_hex')) {
      context.handle(
        _fondoHexMeta,
        fondoHex.isAcceptableOrUnknown(data['fondo_hex']!, _fondoHexMeta),
      );
    }
    if (data.containsKey('tipo')) {
      context.handle(
        _tipoMeta,
        tipo.isAcceptableOrUnknown(data['tipo']!, _tipoMeta),
      );
    } else if (isInserting) {
      context.missing(_tipoMeta);
    }
    if (data.containsKey('pais')) {
      context.handle(
        _paisMeta,
        pais.isAcceptableOrUnknown(data['pais']!, _paisMeta),
      );
    }
    if (data.containsKey('creado_en')) {
      context.handle(
        _creadoEnMeta,
        creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta),
      );
    } else if (isInserting) {
      context.missing(_creadoEnMeta);
    }
    if (data.containsKey('eliminado_en')) {
      context.handle(
        _eliminadoEnMeta,
        eliminadoEn.isAcceptableOrUnknown(
          data['eliminado_en']!,
          _eliminadoEnMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Institucione map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Institucione(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      idUsuario: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_usuario'],
      ),
      pendienteSincronizar: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pendiente_sincronizar'],
      ),
      actualizadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}actualizado_en'],
      ),
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      )!,
      icono: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icono'],
      )!,
      fondoHex: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fondo_hex'],
      ),
      tipo: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tipo'],
      )!,
      pais: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pais'],
      ),
      creadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}creado_en'],
      )!,
      eliminadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}eliminado_en'],
      ),
    );
  }

  @override
  $InstitucionesTable createAlias(String alias) {
    return $InstitucionesTable(attachedDatabase, alias);
  }
}

class Institucione extends DataClass implements Insertable<Institucione> {
  final String id;
  final String? idUsuario;
  final int? pendienteSincronizar;
  final String? actualizadoEn;
  final String nombre;
  final String icono;
  final String? fondoHex;
  final int tipo;
  final String? pais;
  final String creadoEn;
  final String? eliminadoEn;
  const Institucione({
    required this.id,
    this.idUsuario,
    this.pendienteSincronizar,
    this.actualizadoEn,
    required this.nombre,
    required this.icono,
    this.fondoHex,
    required this.tipo,
    this.pais,
    required this.creadoEn,
    this.eliminadoEn,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || idUsuario != null) {
      map['id_usuario'] = Variable<String>(idUsuario);
    }
    if (!nullToAbsent || pendienteSincronizar != null) {
      map['pendiente_sincronizar'] = Variable<int>(pendienteSincronizar);
    }
    if (!nullToAbsent || actualizadoEn != null) {
      map['actualizado_en'] = Variable<String>(actualizadoEn);
    }
    map['nombre'] = Variable<String>(nombre);
    map['icono'] = Variable<String>(icono);
    if (!nullToAbsent || fondoHex != null) {
      map['fondo_hex'] = Variable<String>(fondoHex);
    }
    map['tipo'] = Variable<int>(tipo);
    if (!nullToAbsent || pais != null) {
      map['pais'] = Variable<String>(pais);
    }
    map['creado_en'] = Variable<String>(creadoEn);
    if (!nullToAbsent || eliminadoEn != null) {
      map['eliminado_en'] = Variable<String>(eliminadoEn);
    }
    return map;
  }

  InstitucionesCompanion toCompanion(bool nullToAbsent) {
    return InstitucionesCompanion(
      id: Value(id),
      idUsuario: idUsuario == null && nullToAbsent
          ? const Value.absent()
          : Value(idUsuario),
      pendienteSincronizar: pendienteSincronizar == null && nullToAbsent
          ? const Value.absent()
          : Value(pendienteSincronizar),
      actualizadoEn: actualizadoEn == null && nullToAbsent
          ? const Value.absent()
          : Value(actualizadoEn),
      nombre: Value(nombre),
      icono: Value(icono),
      fondoHex: fondoHex == null && nullToAbsent
          ? const Value.absent()
          : Value(fondoHex),
      tipo: Value(tipo),
      pais: pais == null && nullToAbsent ? const Value.absent() : Value(pais),
      creadoEn: Value(creadoEn),
      eliminadoEn: eliminadoEn == null && nullToAbsent
          ? const Value.absent()
          : Value(eliminadoEn),
    );
  }

  factory Institucione.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Institucione(
      id: serializer.fromJson<String>(json['id']),
      idUsuario: serializer.fromJson<String?>(json['idUsuario']),
      pendienteSincronizar: serializer.fromJson<int?>(
        json['pendienteSincronizar'],
      ),
      actualizadoEn: serializer.fromJson<String?>(json['actualizadoEn']),
      nombre: serializer.fromJson<String>(json['nombre']),
      icono: serializer.fromJson<String>(json['icono']),
      fondoHex: serializer.fromJson<String?>(json['fondoHex']),
      tipo: serializer.fromJson<int>(json['tipo']),
      pais: serializer.fromJson<String?>(json['pais']),
      creadoEn: serializer.fromJson<String>(json['creadoEn']),
      eliminadoEn: serializer.fromJson<String?>(json['eliminadoEn']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'idUsuario': serializer.toJson<String?>(idUsuario),
      'pendienteSincronizar': serializer.toJson<int?>(pendienteSincronizar),
      'actualizadoEn': serializer.toJson<String?>(actualizadoEn),
      'nombre': serializer.toJson<String>(nombre),
      'icono': serializer.toJson<String>(icono),
      'fondoHex': serializer.toJson<String?>(fondoHex),
      'tipo': serializer.toJson<int>(tipo),
      'pais': serializer.toJson<String?>(pais),
      'creadoEn': serializer.toJson<String>(creadoEn),
      'eliminadoEn': serializer.toJson<String?>(eliminadoEn),
    };
  }

  Institucione copyWith({
    String? id,
    Value<String?> idUsuario = const Value.absent(),
    Value<int?> pendienteSincronizar = const Value.absent(),
    Value<String?> actualizadoEn = const Value.absent(),
    String? nombre,
    String? icono,
    Value<String?> fondoHex = const Value.absent(),
    int? tipo,
    Value<String?> pais = const Value.absent(),
    String? creadoEn,
    Value<String?> eliminadoEn = const Value.absent(),
  }) => Institucione(
    id: id ?? this.id,
    idUsuario: idUsuario.present ? idUsuario.value : this.idUsuario,
    pendienteSincronizar: pendienteSincronizar.present
        ? pendienteSincronizar.value
        : this.pendienteSincronizar,
    actualizadoEn: actualizadoEn.present
        ? actualizadoEn.value
        : this.actualizadoEn,
    nombre: nombre ?? this.nombre,
    icono: icono ?? this.icono,
    fondoHex: fondoHex.present ? fondoHex.value : this.fondoHex,
    tipo: tipo ?? this.tipo,
    pais: pais.present ? pais.value : this.pais,
    creadoEn: creadoEn ?? this.creadoEn,
    eliminadoEn: eliminadoEn.present ? eliminadoEn.value : this.eliminadoEn,
  );
  Institucione copyWithCompanion(InstitucionesCompanion data) {
    return Institucione(
      id: data.id.present ? data.id.value : this.id,
      idUsuario: data.idUsuario.present ? data.idUsuario.value : this.idUsuario,
      pendienteSincronizar: data.pendienteSincronizar.present
          ? data.pendienteSincronizar.value
          : this.pendienteSincronizar,
      actualizadoEn: data.actualizadoEn.present
          ? data.actualizadoEn.value
          : this.actualizadoEn,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      icono: data.icono.present ? data.icono.value : this.icono,
      fondoHex: data.fondoHex.present ? data.fondoHex.value : this.fondoHex,
      tipo: data.tipo.present ? data.tipo.value : this.tipo,
      pais: data.pais.present ? data.pais.value : this.pais,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
      eliminadoEn: data.eliminadoEn.present
          ? data.eliminadoEn.value
          : this.eliminadoEn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Institucione(')
          ..write('id: $id, ')
          ..write('idUsuario: $idUsuario, ')
          ..write('pendienteSincronizar: $pendienteSincronizar, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('nombre: $nombre, ')
          ..write('icono: $icono, ')
          ..write('fondoHex: $fondoHex, ')
          ..write('tipo: $tipo, ')
          ..write('pais: $pais, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('eliminadoEn: $eliminadoEn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    idUsuario,
    pendienteSincronizar,
    actualizadoEn,
    nombre,
    icono,
    fondoHex,
    tipo,
    pais,
    creadoEn,
    eliminadoEn,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Institucione &&
          other.id == this.id &&
          other.idUsuario == this.idUsuario &&
          other.pendienteSincronizar == this.pendienteSincronizar &&
          other.actualizadoEn == this.actualizadoEn &&
          other.nombre == this.nombre &&
          other.icono == this.icono &&
          other.fondoHex == this.fondoHex &&
          other.tipo == this.tipo &&
          other.pais == this.pais &&
          other.creadoEn == this.creadoEn &&
          other.eliminadoEn == this.eliminadoEn);
}

class InstitucionesCompanion extends UpdateCompanion<Institucione> {
  final Value<String> id;
  final Value<String?> idUsuario;
  final Value<int?> pendienteSincronizar;
  final Value<String?> actualizadoEn;
  final Value<String> nombre;
  final Value<String> icono;
  final Value<String?> fondoHex;
  final Value<int> tipo;
  final Value<String?> pais;
  final Value<String> creadoEn;
  final Value<String?> eliminadoEn;
  final Value<int> rowid;
  const InstitucionesCompanion({
    this.id = const Value.absent(),
    this.idUsuario = const Value.absent(),
    this.pendienteSincronizar = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.nombre = const Value.absent(),
    this.icono = const Value.absent(),
    this.fondoHex = const Value.absent(),
    this.tipo = const Value.absent(),
    this.pais = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.eliminadoEn = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  InstitucionesCompanion.insert({
    required String id,
    this.idUsuario = const Value.absent(),
    this.pendienteSincronizar = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    required String nombre,
    required String icono,
    this.fondoHex = const Value.absent(),
    required int tipo,
    this.pais = const Value.absent(),
    required String creadoEn,
    this.eliminadoEn = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       nombre = Value(nombre),
       icono = Value(icono),
       tipo = Value(tipo),
       creadoEn = Value(creadoEn);
  static Insertable<Institucione> custom({
    Expression<String>? id,
    Expression<String>? idUsuario,
    Expression<int>? pendienteSincronizar,
    Expression<String>? actualizadoEn,
    Expression<String>? nombre,
    Expression<String>? icono,
    Expression<String>? fondoHex,
    Expression<int>? tipo,
    Expression<String>? pais,
    Expression<String>? creadoEn,
    Expression<String>? eliminadoEn,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (idUsuario != null) 'id_usuario': idUsuario,
      if (pendienteSincronizar != null)
        'pendiente_sincronizar': pendienteSincronizar,
      if (actualizadoEn != null) 'actualizado_en': actualizadoEn,
      if (nombre != null) 'nombre': nombre,
      if (icono != null) 'icono': icono,
      if (fondoHex != null) 'fondo_hex': fondoHex,
      if (tipo != null) 'tipo': tipo,
      if (pais != null) 'pais': pais,
      if (creadoEn != null) 'creado_en': creadoEn,
      if (eliminadoEn != null) 'eliminado_en': eliminadoEn,
      if (rowid != null) 'rowid': rowid,
    });
  }

  InstitucionesCompanion copyWith({
    Value<String>? id,
    Value<String?>? idUsuario,
    Value<int?>? pendienteSincronizar,
    Value<String?>? actualizadoEn,
    Value<String>? nombre,
    Value<String>? icono,
    Value<String?>? fondoHex,
    Value<int>? tipo,
    Value<String?>? pais,
    Value<String>? creadoEn,
    Value<String?>? eliminadoEn,
    Value<int>? rowid,
  }) {
    return InstitucionesCompanion(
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
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (idUsuario.present) {
      map['id_usuario'] = Variable<String>(idUsuario.value);
    }
    if (pendienteSincronizar.present) {
      map['pendiente_sincronizar'] = Variable<int>(pendienteSincronizar.value);
    }
    if (actualizadoEn.present) {
      map['actualizado_en'] = Variable<String>(actualizadoEn.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (icono.present) {
      map['icono'] = Variable<String>(icono.value);
    }
    if (fondoHex.present) {
      map['fondo_hex'] = Variable<String>(fondoHex.value);
    }
    if (tipo.present) {
      map['tipo'] = Variable<int>(tipo.value);
    }
    if (pais.present) {
      map['pais'] = Variable<String>(pais.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<String>(creadoEn.value);
    }
    if (eliminadoEn.present) {
      map['eliminado_en'] = Variable<String>(eliminadoEn.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InstitucionesCompanion(')
          ..write('id: $id, ')
          ..write('idUsuario: $idUsuario, ')
          ..write('pendienteSincronizar: $pendienteSincronizar, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('nombre: $nombre, ')
          ..write('icono: $icono, ')
          ..write('fondoHex: $fondoHex, ')
          ..write('tipo: $tipo, ')
          ..write('pais: $pais, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('eliminadoEn: $eliminadoEn, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CuentasTable extends Cuentas with TableInfo<$CuentasTable, Cuenta> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CuentasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idUsuarioMeta = const VerificationMeta(
    'idUsuario',
  );
  @override
  late final GeneratedColumn<String> idUsuario = GeneratedColumn<String>(
    'id_usuario',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pendienteSincronizarMeta =
      const VerificationMeta('pendienteSincronizar');
  @override
  late final GeneratedColumn<int> pendienteSincronizar = GeneratedColumn<int>(
    'pendiente_sincronizar',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _actualizadoEnMeta = const VerificationMeta(
    'actualizadoEn',
  );
  @override
  late final GeneratedColumn<String> actualizadoEn = GeneratedColumn<String>(
    'actualizado_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
    'nombre',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _iconoMeta = const VerificationMeta('icono');
  @override
  late final GeneratedColumn<String> icono = GeneratedColumn<String>(
    'icono',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _monedaMeta = const VerificationMeta('moneda');
  @override
  late final GeneratedColumn<String> moneda = GeneratedColumn<String>(
    'moneda',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tipoMeta = const VerificationMeta('tipo');
  @override
  late final GeneratedColumn<int> tipo = GeneratedColumn<int>(
    'tipo',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _archivadaMeta = const VerificationMeta(
    'archivada',
  );
  @override
  late final GeneratedColumn<bool> archivada = GeneratedColumn<bool>(
    'archivada',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("archivada" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _idInstitucionMeta = const VerificationMeta(
    'idInstitucion',
  );
  @override
  late final GeneratedColumn<String> idInstitucion = GeneratedColumn<String>(
    'id_institucion',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _numeroCuentaMeta = const VerificationMeta(
    'numeroCuenta',
  );
  @override
  late final GeneratedColumn<String> numeroCuenta = GeneratedColumn<String>(
    'numero_cuenta',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cciMeta = const VerificationMeta('cci');
  @override
  late final GeneratedColumn<String> cci = GeneratedColumn<String>(
    'cci',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _saldoActualMeta = const VerificationMeta(
    'saldoActual',
  );
  @override
  late final GeneratedColumn<double> saldoActual = GeneratedColumn<double>(
    'saldo_actual',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _saldoDisponibleMeta = const VerificationMeta(
    'saldoDisponible',
  );
  @override
  late final GeneratedColumn<double> saldoDisponible = GeneratedColumn<double>(
    'saldo_disponible',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lineaCreditoMeta = const VerificationMeta(
    'lineaCredito',
  );
  @override
  late final GeneratedColumn<double> lineaCredito = GeneratedColumn<double>(
    'linea_credito',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deudaTotalMeta = const VerificationMeta(
    'deudaTotal',
  );
  @override
  late final GeneratedColumn<double> deudaTotal = GeneratedColumn<double>(
    'deuda_total',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deudaPENMeta = const VerificationMeta(
    'deudaPEN',
  );
  @override
  late final GeneratedColumn<double> deudaPEN = GeneratedColumn<double>(
    'deuda_p_e_n',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deudaUSDMeta = const VerificationMeta(
    'deudaUSD',
  );
  @override
  late final GeneratedColumn<double> deudaUSD = GeneratedColumn<double>(
    'deuda_u_s_d',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tasaRendimientoAnualMeta =
      const VerificationMeta('tasaRendimientoAnual');
  @override
  late final GeneratedColumn<double> tasaRendimientoAnual =
      GeneratedColumn<double>(
        'tasa_rendimiento_anual',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _limiteRetiroDiarioMeta =
      const VerificationMeta('limiteRetiroDiario');
  @override
  late final GeneratedColumn<double> limiteRetiroDiario =
      GeneratedColumn<double>(
        'limite_retiro_diario',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _diaCorteMeta = const VerificationMeta(
    'diaCorte',
  );
  @override
  late final GeneratedColumn<int> diaCorte = GeneratedColumn<int>(
    'dia_corte',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _diaPagoMeta = const VerificationMeta(
    'diaPago',
  );
  @override
  late final GeneratedColumn<int> diaPago = GeneratedColumn<int>(
    'dia_pago',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _teaMeta = const VerificationMeta('tea');
  @override
  late final GeneratedColumn<double> tea = GeneratedColumn<double>(
    'tea',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tceaMeta = const VerificationMeta('tcea');
  @override
  late final GeneratedColumn<double> tcea = GeneratedColumn<double>(
    'tcea',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tipoSeguroDesgravamenMeta =
      const VerificationMeta('tipoSeguroDesgravamen');
  @override
  late final GeneratedColumn<String> tipoSeguroDesgravamen =
      GeneratedColumn<String>(
        'tipo_seguro_desgravamen',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _seguroDesgravamenMeta = const VerificationMeta(
    'seguroDesgravamen',
  );
  @override
  late final GeneratedColumn<double> seguroDesgravamen =
      GeneratedColumn<double>(
        'seguro_desgravamen',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _creadoEnMeta = const VerificationMeta(
    'creadoEn',
  );
  @override
  late final GeneratedColumn<String> creadoEn = GeneratedColumn<String>(
    'creado_en',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _eliminadoEnMeta = const VerificationMeta(
    'eliminadoEn',
  );
  @override
  late final GeneratedColumn<String> eliminadoEn = GeneratedColumn<String>(
    'eliminado_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    idUsuario,
    pendienteSincronizar,
    actualizadoEn,
    nombre,
    icono,
    moneda,
    tipo,
    archivada,
    idInstitucion,
    numeroCuenta,
    cci,
    saldoActual,
    saldoDisponible,
    lineaCredito,
    deudaTotal,
    deudaPEN,
    deudaUSD,
    tasaRendimientoAnual,
    limiteRetiroDiario,
    diaCorte,
    diaPago,
    tea,
    tcea,
    tipoSeguroDesgravamen,
    seguroDesgravamen,
    creadoEn,
    eliminadoEn,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cuentas';
  @override
  VerificationContext validateIntegrity(
    Insertable<Cuenta> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('id_usuario')) {
      context.handle(
        _idUsuarioMeta,
        idUsuario.isAcceptableOrUnknown(data['id_usuario']!, _idUsuarioMeta),
      );
    }
    if (data.containsKey('pendiente_sincronizar')) {
      context.handle(
        _pendienteSincronizarMeta,
        pendienteSincronizar.isAcceptableOrUnknown(
          data['pendiente_sincronizar']!,
          _pendienteSincronizarMeta,
        ),
      );
    }
    if (data.containsKey('actualizado_en')) {
      context.handle(
        _actualizadoEnMeta,
        actualizadoEn.isAcceptableOrUnknown(
          data['actualizado_en']!,
          _actualizadoEnMeta,
        ),
      );
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('icono')) {
      context.handle(
        _iconoMeta,
        icono.isAcceptableOrUnknown(data['icono']!, _iconoMeta),
      );
    } else if (isInserting) {
      context.missing(_iconoMeta);
    }
    if (data.containsKey('moneda')) {
      context.handle(
        _monedaMeta,
        moneda.isAcceptableOrUnknown(data['moneda']!, _monedaMeta),
      );
    } else if (isInserting) {
      context.missing(_monedaMeta);
    }
    if (data.containsKey('tipo')) {
      context.handle(
        _tipoMeta,
        tipo.isAcceptableOrUnknown(data['tipo']!, _tipoMeta),
      );
    } else if (isInserting) {
      context.missing(_tipoMeta);
    }
    if (data.containsKey('archivada')) {
      context.handle(
        _archivadaMeta,
        archivada.isAcceptableOrUnknown(data['archivada']!, _archivadaMeta),
      );
    }
    if (data.containsKey('id_institucion')) {
      context.handle(
        _idInstitucionMeta,
        idInstitucion.isAcceptableOrUnknown(
          data['id_institucion']!,
          _idInstitucionMeta,
        ),
      );
    }
    if (data.containsKey('numero_cuenta')) {
      context.handle(
        _numeroCuentaMeta,
        numeroCuenta.isAcceptableOrUnknown(
          data['numero_cuenta']!,
          _numeroCuentaMeta,
        ),
      );
    }
    if (data.containsKey('cci')) {
      context.handle(
        _cciMeta,
        cci.isAcceptableOrUnknown(data['cci']!, _cciMeta),
      );
    }
    if (data.containsKey('saldo_actual')) {
      context.handle(
        _saldoActualMeta,
        saldoActual.isAcceptableOrUnknown(
          data['saldo_actual']!,
          _saldoActualMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_saldoActualMeta);
    }
    if (data.containsKey('saldo_disponible')) {
      context.handle(
        _saldoDisponibleMeta,
        saldoDisponible.isAcceptableOrUnknown(
          data['saldo_disponible']!,
          _saldoDisponibleMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_saldoDisponibleMeta);
    }
    if (data.containsKey('linea_credito')) {
      context.handle(
        _lineaCreditoMeta,
        lineaCredito.isAcceptableOrUnknown(
          data['linea_credito']!,
          _lineaCreditoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lineaCreditoMeta);
    }
    if (data.containsKey('deuda_total')) {
      context.handle(
        _deudaTotalMeta,
        deudaTotal.isAcceptableOrUnknown(data['deuda_total']!, _deudaTotalMeta),
      );
    } else if (isInserting) {
      context.missing(_deudaTotalMeta);
    }
    if (data.containsKey('deuda_p_e_n')) {
      context.handle(
        _deudaPENMeta,
        deudaPEN.isAcceptableOrUnknown(data['deuda_p_e_n']!, _deudaPENMeta),
      );
    } else if (isInserting) {
      context.missing(_deudaPENMeta);
    }
    if (data.containsKey('deuda_u_s_d')) {
      context.handle(
        _deudaUSDMeta,
        deudaUSD.isAcceptableOrUnknown(data['deuda_u_s_d']!, _deudaUSDMeta),
      );
    } else if (isInserting) {
      context.missing(_deudaUSDMeta);
    }
    if (data.containsKey('tasa_rendimiento_anual')) {
      context.handle(
        _tasaRendimientoAnualMeta,
        tasaRendimientoAnual.isAcceptableOrUnknown(
          data['tasa_rendimiento_anual']!,
          _tasaRendimientoAnualMeta,
        ),
      );
    }
    if (data.containsKey('limite_retiro_diario')) {
      context.handle(
        _limiteRetiroDiarioMeta,
        limiteRetiroDiario.isAcceptableOrUnknown(
          data['limite_retiro_diario']!,
          _limiteRetiroDiarioMeta,
        ),
      );
    }
    if (data.containsKey('dia_corte')) {
      context.handle(
        _diaCorteMeta,
        diaCorte.isAcceptableOrUnknown(data['dia_corte']!, _diaCorteMeta),
      );
    }
    if (data.containsKey('dia_pago')) {
      context.handle(
        _diaPagoMeta,
        diaPago.isAcceptableOrUnknown(data['dia_pago']!, _diaPagoMeta),
      );
    }
    if (data.containsKey('tea')) {
      context.handle(
        _teaMeta,
        tea.isAcceptableOrUnknown(data['tea']!, _teaMeta),
      );
    }
    if (data.containsKey('tcea')) {
      context.handle(
        _tceaMeta,
        tcea.isAcceptableOrUnknown(data['tcea']!, _tceaMeta),
      );
    }
    if (data.containsKey('tipo_seguro_desgravamen')) {
      context.handle(
        _tipoSeguroDesgravamenMeta,
        tipoSeguroDesgravamen.isAcceptableOrUnknown(
          data['tipo_seguro_desgravamen']!,
          _tipoSeguroDesgravamenMeta,
        ),
      );
    }
    if (data.containsKey('seguro_desgravamen')) {
      context.handle(
        _seguroDesgravamenMeta,
        seguroDesgravamen.isAcceptableOrUnknown(
          data['seguro_desgravamen']!,
          _seguroDesgravamenMeta,
        ),
      );
    }
    if (data.containsKey('creado_en')) {
      context.handle(
        _creadoEnMeta,
        creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta),
      );
    } else if (isInserting) {
      context.missing(_creadoEnMeta);
    }
    if (data.containsKey('eliminado_en')) {
      context.handle(
        _eliminadoEnMeta,
        eliminadoEn.isAcceptableOrUnknown(
          data['eliminado_en']!,
          _eliminadoEnMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Cuenta map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Cuenta(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      idUsuario: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_usuario'],
      ),
      pendienteSincronizar: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pendiente_sincronizar'],
      ),
      actualizadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}actualizado_en'],
      ),
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      )!,
      icono: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icono'],
      )!,
      moneda: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}moneda'],
      )!,
      tipo: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tipo'],
      )!,
      archivada: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}archivada'],
      )!,
      idInstitucion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_institucion'],
      ),
      numeroCuenta: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}numero_cuenta'],
      ),
      cci: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cci'],
      ),
      saldoActual: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}saldo_actual'],
      )!,
      saldoDisponible: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}saldo_disponible'],
      )!,
      lineaCredito: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}linea_credito'],
      )!,
      deudaTotal: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}deuda_total'],
      )!,
      deudaPEN: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}deuda_p_e_n'],
      )!,
      deudaUSD: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}deuda_u_s_d'],
      )!,
      tasaRendimientoAnual: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}tasa_rendimiento_anual'],
      ),
      limiteRetiroDiario: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}limite_retiro_diario'],
      ),
      diaCorte: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dia_corte'],
      ),
      diaPago: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dia_pago'],
      ),
      tea: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}tea'],
      ),
      tcea: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}tcea'],
      ),
      tipoSeguroDesgravamen: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tipo_seguro_desgravamen'],
      ),
      seguroDesgravamen: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}seguro_desgravamen'],
      ),
      creadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}creado_en'],
      )!,
      eliminadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}eliminado_en'],
      ),
    );
  }

  @override
  $CuentasTable createAlias(String alias) {
    return $CuentasTable(attachedDatabase, alias);
  }
}

class Cuenta extends DataClass implements Insertable<Cuenta> {
  final String id;
  final String? idUsuario;
  final int? pendienteSincronizar;
  final String? actualizadoEn;
  final String nombre;
  final String icono;
  final String moneda;
  final int tipo;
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
  const Cuenta({
    required this.id,
    this.idUsuario,
    this.pendienteSincronizar,
    this.actualizadoEn,
    required this.nombre,
    required this.icono,
    required this.moneda,
    required this.tipo,
    required this.archivada,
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
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || idUsuario != null) {
      map['id_usuario'] = Variable<String>(idUsuario);
    }
    if (!nullToAbsent || pendienteSincronizar != null) {
      map['pendiente_sincronizar'] = Variable<int>(pendienteSincronizar);
    }
    if (!nullToAbsent || actualizadoEn != null) {
      map['actualizado_en'] = Variable<String>(actualizadoEn);
    }
    map['nombre'] = Variable<String>(nombre);
    map['icono'] = Variable<String>(icono);
    map['moneda'] = Variable<String>(moneda);
    map['tipo'] = Variable<int>(tipo);
    map['archivada'] = Variable<bool>(archivada);
    if (!nullToAbsent || idInstitucion != null) {
      map['id_institucion'] = Variable<String>(idInstitucion);
    }
    if (!nullToAbsent || numeroCuenta != null) {
      map['numero_cuenta'] = Variable<String>(numeroCuenta);
    }
    if (!nullToAbsent || cci != null) {
      map['cci'] = Variable<String>(cci);
    }
    map['saldo_actual'] = Variable<double>(saldoActual);
    map['saldo_disponible'] = Variable<double>(saldoDisponible);
    map['linea_credito'] = Variable<double>(lineaCredito);
    map['deuda_total'] = Variable<double>(deudaTotal);
    map['deuda_p_e_n'] = Variable<double>(deudaPEN);
    map['deuda_u_s_d'] = Variable<double>(deudaUSD);
    if (!nullToAbsent || tasaRendimientoAnual != null) {
      map['tasa_rendimiento_anual'] = Variable<double>(tasaRendimientoAnual);
    }
    if (!nullToAbsent || limiteRetiroDiario != null) {
      map['limite_retiro_diario'] = Variable<double>(limiteRetiroDiario);
    }
    if (!nullToAbsent || diaCorte != null) {
      map['dia_corte'] = Variable<int>(diaCorte);
    }
    if (!nullToAbsent || diaPago != null) {
      map['dia_pago'] = Variable<int>(diaPago);
    }
    if (!nullToAbsent || tea != null) {
      map['tea'] = Variable<double>(tea);
    }
    if (!nullToAbsent || tcea != null) {
      map['tcea'] = Variable<double>(tcea);
    }
    if (!nullToAbsent || tipoSeguroDesgravamen != null) {
      map['tipo_seguro_desgravamen'] = Variable<String>(tipoSeguroDesgravamen);
    }
    if (!nullToAbsent || seguroDesgravamen != null) {
      map['seguro_desgravamen'] = Variable<double>(seguroDesgravamen);
    }
    map['creado_en'] = Variable<String>(creadoEn);
    if (!nullToAbsent || eliminadoEn != null) {
      map['eliminado_en'] = Variable<String>(eliminadoEn);
    }
    return map;
  }

  CuentasCompanion toCompanion(bool nullToAbsent) {
    return CuentasCompanion(
      id: Value(id),
      idUsuario: idUsuario == null && nullToAbsent
          ? const Value.absent()
          : Value(idUsuario),
      pendienteSincronizar: pendienteSincronizar == null && nullToAbsent
          ? const Value.absent()
          : Value(pendienteSincronizar),
      actualizadoEn: actualizadoEn == null && nullToAbsent
          ? const Value.absent()
          : Value(actualizadoEn),
      nombre: Value(nombre),
      icono: Value(icono),
      moneda: Value(moneda),
      tipo: Value(tipo),
      archivada: Value(archivada),
      idInstitucion: idInstitucion == null && nullToAbsent
          ? const Value.absent()
          : Value(idInstitucion),
      numeroCuenta: numeroCuenta == null && nullToAbsent
          ? const Value.absent()
          : Value(numeroCuenta),
      cci: cci == null && nullToAbsent ? const Value.absent() : Value(cci),
      saldoActual: Value(saldoActual),
      saldoDisponible: Value(saldoDisponible),
      lineaCredito: Value(lineaCredito),
      deudaTotal: Value(deudaTotal),
      deudaPEN: Value(deudaPEN),
      deudaUSD: Value(deudaUSD),
      tasaRendimientoAnual: tasaRendimientoAnual == null && nullToAbsent
          ? const Value.absent()
          : Value(tasaRendimientoAnual),
      limiteRetiroDiario: limiteRetiroDiario == null && nullToAbsent
          ? const Value.absent()
          : Value(limiteRetiroDiario),
      diaCorte: diaCorte == null && nullToAbsent
          ? const Value.absent()
          : Value(diaCorte),
      diaPago: diaPago == null && nullToAbsent
          ? const Value.absent()
          : Value(diaPago),
      tea: tea == null && nullToAbsent ? const Value.absent() : Value(tea),
      tcea: tcea == null && nullToAbsent ? const Value.absent() : Value(tcea),
      tipoSeguroDesgravamen: tipoSeguroDesgravamen == null && nullToAbsent
          ? const Value.absent()
          : Value(tipoSeguroDesgravamen),
      seguroDesgravamen: seguroDesgravamen == null && nullToAbsent
          ? const Value.absent()
          : Value(seguroDesgravamen),
      creadoEn: Value(creadoEn),
      eliminadoEn: eliminadoEn == null && nullToAbsent
          ? const Value.absent()
          : Value(eliminadoEn),
    );
  }

  factory Cuenta.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Cuenta(
      id: serializer.fromJson<String>(json['id']),
      idUsuario: serializer.fromJson<String?>(json['idUsuario']),
      pendienteSincronizar: serializer.fromJson<int?>(
        json['pendienteSincronizar'],
      ),
      actualizadoEn: serializer.fromJson<String?>(json['actualizadoEn']),
      nombre: serializer.fromJson<String>(json['nombre']),
      icono: serializer.fromJson<String>(json['icono']),
      moneda: serializer.fromJson<String>(json['moneda']),
      tipo: serializer.fromJson<int>(json['tipo']),
      archivada: serializer.fromJson<bool>(json['archivada']),
      idInstitucion: serializer.fromJson<String?>(json['idInstitucion']),
      numeroCuenta: serializer.fromJson<String?>(json['numeroCuenta']),
      cci: serializer.fromJson<String?>(json['cci']),
      saldoActual: serializer.fromJson<double>(json['saldoActual']),
      saldoDisponible: serializer.fromJson<double>(json['saldoDisponible']),
      lineaCredito: serializer.fromJson<double>(json['lineaCredito']),
      deudaTotal: serializer.fromJson<double>(json['deudaTotal']),
      deudaPEN: serializer.fromJson<double>(json['deudaPEN']),
      deudaUSD: serializer.fromJson<double>(json['deudaUSD']),
      tasaRendimientoAnual: serializer.fromJson<double?>(
        json['tasaRendimientoAnual'],
      ),
      limiteRetiroDiario: serializer.fromJson<double?>(
        json['limiteRetiroDiario'],
      ),
      diaCorte: serializer.fromJson<int?>(json['diaCorte']),
      diaPago: serializer.fromJson<int?>(json['diaPago']),
      tea: serializer.fromJson<double?>(json['tea']),
      tcea: serializer.fromJson<double?>(json['tcea']),
      tipoSeguroDesgravamen: serializer.fromJson<String?>(
        json['tipoSeguroDesgravamen'],
      ),
      seguroDesgravamen: serializer.fromJson<double?>(
        json['seguroDesgravamen'],
      ),
      creadoEn: serializer.fromJson<String>(json['creadoEn']),
      eliminadoEn: serializer.fromJson<String?>(json['eliminadoEn']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'idUsuario': serializer.toJson<String?>(idUsuario),
      'pendienteSincronizar': serializer.toJson<int?>(pendienteSincronizar),
      'actualizadoEn': serializer.toJson<String?>(actualizadoEn),
      'nombre': serializer.toJson<String>(nombre),
      'icono': serializer.toJson<String>(icono),
      'moneda': serializer.toJson<String>(moneda),
      'tipo': serializer.toJson<int>(tipo),
      'archivada': serializer.toJson<bool>(archivada),
      'idInstitucion': serializer.toJson<String?>(idInstitucion),
      'numeroCuenta': serializer.toJson<String?>(numeroCuenta),
      'cci': serializer.toJson<String?>(cci),
      'saldoActual': serializer.toJson<double>(saldoActual),
      'saldoDisponible': serializer.toJson<double>(saldoDisponible),
      'lineaCredito': serializer.toJson<double>(lineaCredito),
      'deudaTotal': serializer.toJson<double>(deudaTotal),
      'deudaPEN': serializer.toJson<double>(deudaPEN),
      'deudaUSD': serializer.toJson<double>(deudaUSD),
      'tasaRendimientoAnual': serializer.toJson<double?>(tasaRendimientoAnual),
      'limiteRetiroDiario': serializer.toJson<double?>(limiteRetiroDiario),
      'diaCorte': serializer.toJson<int?>(diaCorte),
      'diaPago': serializer.toJson<int?>(diaPago),
      'tea': serializer.toJson<double?>(tea),
      'tcea': serializer.toJson<double?>(tcea),
      'tipoSeguroDesgravamen': serializer.toJson<String?>(
        tipoSeguroDesgravamen,
      ),
      'seguroDesgravamen': serializer.toJson<double?>(seguroDesgravamen),
      'creadoEn': serializer.toJson<String>(creadoEn),
      'eliminadoEn': serializer.toJson<String?>(eliminadoEn),
    };
  }

  Cuenta copyWith({
    String? id,
    Value<String?> idUsuario = const Value.absent(),
    Value<int?> pendienteSincronizar = const Value.absent(),
    Value<String?> actualizadoEn = const Value.absent(),
    String? nombre,
    String? icono,
    String? moneda,
    int? tipo,
    bool? archivada,
    Value<String?> idInstitucion = const Value.absent(),
    Value<String?> numeroCuenta = const Value.absent(),
    Value<String?> cci = const Value.absent(),
    double? saldoActual,
    double? saldoDisponible,
    double? lineaCredito,
    double? deudaTotal,
    double? deudaPEN,
    double? deudaUSD,
    Value<double?> tasaRendimientoAnual = const Value.absent(),
    Value<double?> limiteRetiroDiario = const Value.absent(),
    Value<int?> diaCorte = const Value.absent(),
    Value<int?> diaPago = const Value.absent(),
    Value<double?> tea = const Value.absent(),
    Value<double?> tcea = const Value.absent(),
    Value<String?> tipoSeguroDesgravamen = const Value.absent(),
    Value<double?> seguroDesgravamen = const Value.absent(),
    String? creadoEn,
    Value<String?> eliminadoEn = const Value.absent(),
  }) => Cuenta(
    id: id ?? this.id,
    idUsuario: idUsuario.present ? idUsuario.value : this.idUsuario,
    pendienteSincronizar: pendienteSincronizar.present
        ? pendienteSincronizar.value
        : this.pendienteSincronizar,
    actualizadoEn: actualizadoEn.present
        ? actualizadoEn.value
        : this.actualizadoEn,
    nombre: nombre ?? this.nombre,
    icono: icono ?? this.icono,
    moneda: moneda ?? this.moneda,
    tipo: tipo ?? this.tipo,
    archivada: archivada ?? this.archivada,
    idInstitucion: idInstitucion.present
        ? idInstitucion.value
        : this.idInstitucion,
    numeroCuenta: numeroCuenta.present ? numeroCuenta.value : this.numeroCuenta,
    cci: cci.present ? cci.value : this.cci,
    saldoActual: saldoActual ?? this.saldoActual,
    saldoDisponible: saldoDisponible ?? this.saldoDisponible,
    lineaCredito: lineaCredito ?? this.lineaCredito,
    deudaTotal: deudaTotal ?? this.deudaTotal,
    deudaPEN: deudaPEN ?? this.deudaPEN,
    deudaUSD: deudaUSD ?? this.deudaUSD,
    tasaRendimientoAnual: tasaRendimientoAnual.present
        ? tasaRendimientoAnual.value
        : this.tasaRendimientoAnual,
    limiteRetiroDiario: limiteRetiroDiario.present
        ? limiteRetiroDiario.value
        : this.limiteRetiroDiario,
    diaCorte: diaCorte.present ? diaCorte.value : this.diaCorte,
    diaPago: diaPago.present ? diaPago.value : this.diaPago,
    tea: tea.present ? tea.value : this.tea,
    tcea: tcea.present ? tcea.value : this.tcea,
    tipoSeguroDesgravamen: tipoSeguroDesgravamen.present
        ? tipoSeguroDesgravamen.value
        : this.tipoSeguroDesgravamen,
    seguroDesgravamen: seguroDesgravamen.present
        ? seguroDesgravamen.value
        : this.seguroDesgravamen,
    creadoEn: creadoEn ?? this.creadoEn,
    eliminadoEn: eliminadoEn.present ? eliminadoEn.value : this.eliminadoEn,
  );
  Cuenta copyWithCompanion(CuentasCompanion data) {
    return Cuenta(
      id: data.id.present ? data.id.value : this.id,
      idUsuario: data.idUsuario.present ? data.idUsuario.value : this.idUsuario,
      pendienteSincronizar: data.pendienteSincronizar.present
          ? data.pendienteSincronizar.value
          : this.pendienteSincronizar,
      actualizadoEn: data.actualizadoEn.present
          ? data.actualizadoEn.value
          : this.actualizadoEn,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      icono: data.icono.present ? data.icono.value : this.icono,
      moneda: data.moneda.present ? data.moneda.value : this.moneda,
      tipo: data.tipo.present ? data.tipo.value : this.tipo,
      archivada: data.archivada.present ? data.archivada.value : this.archivada,
      idInstitucion: data.idInstitucion.present
          ? data.idInstitucion.value
          : this.idInstitucion,
      numeroCuenta: data.numeroCuenta.present
          ? data.numeroCuenta.value
          : this.numeroCuenta,
      cci: data.cci.present ? data.cci.value : this.cci,
      saldoActual: data.saldoActual.present
          ? data.saldoActual.value
          : this.saldoActual,
      saldoDisponible: data.saldoDisponible.present
          ? data.saldoDisponible.value
          : this.saldoDisponible,
      lineaCredito: data.lineaCredito.present
          ? data.lineaCredito.value
          : this.lineaCredito,
      deudaTotal: data.deudaTotal.present
          ? data.deudaTotal.value
          : this.deudaTotal,
      deudaPEN: data.deudaPEN.present ? data.deudaPEN.value : this.deudaPEN,
      deudaUSD: data.deudaUSD.present ? data.deudaUSD.value : this.deudaUSD,
      tasaRendimientoAnual: data.tasaRendimientoAnual.present
          ? data.tasaRendimientoAnual.value
          : this.tasaRendimientoAnual,
      limiteRetiroDiario: data.limiteRetiroDiario.present
          ? data.limiteRetiroDiario.value
          : this.limiteRetiroDiario,
      diaCorte: data.diaCorte.present ? data.diaCorte.value : this.diaCorte,
      diaPago: data.diaPago.present ? data.diaPago.value : this.diaPago,
      tea: data.tea.present ? data.tea.value : this.tea,
      tcea: data.tcea.present ? data.tcea.value : this.tcea,
      tipoSeguroDesgravamen: data.tipoSeguroDesgravamen.present
          ? data.tipoSeguroDesgravamen.value
          : this.tipoSeguroDesgravamen,
      seguroDesgravamen: data.seguroDesgravamen.present
          ? data.seguroDesgravamen.value
          : this.seguroDesgravamen,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
      eliminadoEn: data.eliminadoEn.present
          ? data.eliminadoEn.value
          : this.eliminadoEn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Cuenta(')
          ..write('id: $id, ')
          ..write('idUsuario: $idUsuario, ')
          ..write('pendienteSincronizar: $pendienteSincronizar, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('nombre: $nombre, ')
          ..write('icono: $icono, ')
          ..write('moneda: $moneda, ')
          ..write('tipo: $tipo, ')
          ..write('archivada: $archivada, ')
          ..write('idInstitucion: $idInstitucion, ')
          ..write('numeroCuenta: $numeroCuenta, ')
          ..write('cci: $cci, ')
          ..write('saldoActual: $saldoActual, ')
          ..write('saldoDisponible: $saldoDisponible, ')
          ..write('lineaCredito: $lineaCredito, ')
          ..write('deudaTotal: $deudaTotal, ')
          ..write('deudaPEN: $deudaPEN, ')
          ..write('deudaUSD: $deudaUSD, ')
          ..write('tasaRendimientoAnual: $tasaRendimientoAnual, ')
          ..write('limiteRetiroDiario: $limiteRetiroDiario, ')
          ..write('diaCorte: $diaCorte, ')
          ..write('diaPago: $diaPago, ')
          ..write('tea: $tea, ')
          ..write('tcea: $tcea, ')
          ..write('tipoSeguroDesgravamen: $tipoSeguroDesgravamen, ')
          ..write('seguroDesgravamen: $seguroDesgravamen, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('eliminadoEn: $eliminadoEn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    idUsuario,
    pendienteSincronizar,
    actualizadoEn,
    nombre,
    icono,
    moneda,
    tipo,
    archivada,
    idInstitucion,
    numeroCuenta,
    cci,
    saldoActual,
    saldoDisponible,
    lineaCredito,
    deudaTotal,
    deudaPEN,
    deudaUSD,
    tasaRendimientoAnual,
    limiteRetiroDiario,
    diaCorte,
    diaPago,
    tea,
    tcea,
    tipoSeguroDesgravamen,
    seguroDesgravamen,
    creadoEn,
    eliminadoEn,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Cuenta &&
          other.id == this.id &&
          other.idUsuario == this.idUsuario &&
          other.pendienteSincronizar == this.pendienteSincronizar &&
          other.actualizadoEn == this.actualizadoEn &&
          other.nombre == this.nombre &&
          other.icono == this.icono &&
          other.moneda == this.moneda &&
          other.tipo == this.tipo &&
          other.archivada == this.archivada &&
          other.idInstitucion == this.idInstitucion &&
          other.numeroCuenta == this.numeroCuenta &&
          other.cci == this.cci &&
          other.saldoActual == this.saldoActual &&
          other.saldoDisponible == this.saldoDisponible &&
          other.lineaCredito == this.lineaCredito &&
          other.deudaTotal == this.deudaTotal &&
          other.deudaPEN == this.deudaPEN &&
          other.deudaUSD == this.deudaUSD &&
          other.tasaRendimientoAnual == this.tasaRendimientoAnual &&
          other.limiteRetiroDiario == this.limiteRetiroDiario &&
          other.diaCorte == this.diaCorte &&
          other.diaPago == this.diaPago &&
          other.tea == this.tea &&
          other.tcea == this.tcea &&
          other.tipoSeguroDesgravamen == this.tipoSeguroDesgravamen &&
          other.seguroDesgravamen == this.seguroDesgravamen &&
          other.creadoEn == this.creadoEn &&
          other.eliminadoEn == this.eliminadoEn);
}

class CuentasCompanion extends UpdateCompanion<Cuenta> {
  final Value<String> id;
  final Value<String?> idUsuario;
  final Value<int?> pendienteSincronizar;
  final Value<String?> actualizadoEn;
  final Value<String> nombre;
  final Value<String> icono;
  final Value<String> moneda;
  final Value<int> tipo;
  final Value<bool> archivada;
  final Value<String?> idInstitucion;
  final Value<String?> numeroCuenta;
  final Value<String?> cci;
  final Value<double> saldoActual;
  final Value<double> saldoDisponible;
  final Value<double> lineaCredito;
  final Value<double> deudaTotal;
  final Value<double> deudaPEN;
  final Value<double> deudaUSD;
  final Value<double?> tasaRendimientoAnual;
  final Value<double?> limiteRetiroDiario;
  final Value<int?> diaCorte;
  final Value<int?> diaPago;
  final Value<double?> tea;
  final Value<double?> tcea;
  final Value<String?> tipoSeguroDesgravamen;
  final Value<double?> seguroDesgravamen;
  final Value<String> creadoEn;
  final Value<String?> eliminadoEn;
  final Value<int> rowid;
  const CuentasCompanion({
    this.id = const Value.absent(),
    this.idUsuario = const Value.absent(),
    this.pendienteSincronizar = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.nombre = const Value.absent(),
    this.icono = const Value.absent(),
    this.moneda = const Value.absent(),
    this.tipo = const Value.absent(),
    this.archivada = const Value.absent(),
    this.idInstitucion = const Value.absent(),
    this.numeroCuenta = const Value.absent(),
    this.cci = const Value.absent(),
    this.saldoActual = const Value.absent(),
    this.saldoDisponible = const Value.absent(),
    this.lineaCredito = const Value.absent(),
    this.deudaTotal = const Value.absent(),
    this.deudaPEN = const Value.absent(),
    this.deudaUSD = const Value.absent(),
    this.tasaRendimientoAnual = const Value.absent(),
    this.limiteRetiroDiario = const Value.absent(),
    this.diaCorte = const Value.absent(),
    this.diaPago = const Value.absent(),
    this.tea = const Value.absent(),
    this.tcea = const Value.absent(),
    this.tipoSeguroDesgravamen = const Value.absent(),
    this.seguroDesgravamen = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.eliminadoEn = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CuentasCompanion.insert({
    required String id,
    this.idUsuario = const Value.absent(),
    this.pendienteSincronizar = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    required String nombre,
    required String icono,
    required String moneda,
    required int tipo,
    this.archivada = const Value.absent(),
    this.idInstitucion = const Value.absent(),
    this.numeroCuenta = const Value.absent(),
    this.cci = const Value.absent(),
    required double saldoActual,
    required double saldoDisponible,
    required double lineaCredito,
    required double deudaTotal,
    required double deudaPEN,
    required double deudaUSD,
    this.tasaRendimientoAnual = const Value.absent(),
    this.limiteRetiroDiario = const Value.absent(),
    this.diaCorte = const Value.absent(),
    this.diaPago = const Value.absent(),
    this.tea = const Value.absent(),
    this.tcea = const Value.absent(),
    this.tipoSeguroDesgravamen = const Value.absent(),
    this.seguroDesgravamen = const Value.absent(),
    required String creadoEn,
    this.eliminadoEn = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       nombre = Value(nombre),
       icono = Value(icono),
       moneda = Value(moneda),
       tipo = Value(tipo),
       saldoActual = Value(saldoActual),
       saldoDisponible = Value(saldoDisponible),
       lineaCredito = Value(lineaCredito),
       deudaTotal = Value(deudaTotal),
       deudaPEN = Value(deudaPEN),
       deudaUSD = Value(deudaUSD),
       creadoEn = Value(creadoEn);
  static Insertable<Cuenta> custom({
    Expression<String>? id,
    Expression<String>? idUsuario,
    Expression<int>? pendienteSincronizar,
    Expression<String>? actualizadoEn,
    Expression<String>? nombre,
    Expression<String>? icono,
    Expression<String>? moneda,
    Expression<int>? tipo,
    Expression<bool>? archivada,
    Expression<String>? idInstitucion,
    Expression<String>? numeroCuenta,
    Expression<String>? cci,
    Expression<double>? saldoActual,
    Expression<double>? saldoDisponible,
    Expression<double>? lineaCredito,
    Expression<double>? deudaTotal,
    Expression<double>? deudaPEN,
    Expression<double>? deudaUSD,
    Expression<double>? tasaRendimientoAnual,
    Expression<double>? limiteRetiroDiario,
    Expression<int>? diaCorte,
    Expression<int>? diaPago,
    Expression<double>? tea,
    Expression<double>? tcea,
    Expression<String>? tipoSeguroDesgravamen,
    Expression<double>? seguroDesgravamen,
    Expression<String>? creadoEn,
    Expression<String>? eliminadoEn,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (idUsuario != null) 'id_usuario': idUsuario,
      if (pendienteSincronizar != null)
        'pendiente_sincronizar': pendienteSincronizar,
      if (actualizadoEn != null) 'actualizado_en': actualizadoEn,
      if (nombre != null) 'nombre': nombre,
      if (icono != null) 'icono': icono,
      if (moneda != null) 'moneda': moneda,
      if (tipo != null) 'tipo': tipo,
      if (archivada != null) 'archivada': archivada,
      if (idInstitucion != null) 'id_institucion': idInstitucion,
      if (numeroCuenta != null) 'numero_cuenta': numeroCuenta,
      if (cci != null) 'cci': cci,
      if (saldoActual != null) 'saldo_actual': saldoActual,
      if (saldoDisponible != null) 'saldo_disponible': saldoDisponible,
      if (lineaCredito != null) 'linea_credito': lineaCredito,
      if (deudaTotal != null) 'deuda_total': deudaTotal,
      if (deudaPEN != null) 'deuda_p_e_n': deudaPEN,
      if (deudaUSD != null) 'deuda_u_s_d': deudaUSD,
      if (tasaRendimientoAnual != null)
        'tasa_rendimiento_anual': tasaRendimientoAnual,
      if (limiteRetiroDiario != null)
        'limite_retiro_diario': limiteRetiroDiario,
      if (diaCorte != null) 'dia_corte': diaCorte,
      if (diaPago != null) 'dia_pago': diaPago,
      if (tea != null) 'tea': tea,
      if (tcea != null) 'tcea': tcea,
      if (tipoSeguroDesgravamen != null)
        'tipo_seguro_desgravamen': tipoSeguroDesgravamen,
      if (seguroDesgravamen != null) 'seguro_desgravamen': seguroDesgravamen,
      if (creadoEn != null) 'creado_en': creadoEn,
      if (eliminadoEn != null) 'eliminado_en': eliminadoEn,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CuentasCompanion copyWith({
    Value<String>? id,
    Value<String?>? idUsuario,
    Value<int?>? pendienteSincronizar,
    Value<String?>? actualizadoEn,
    Value<String>? nombre,
    Value<String>? icono,
    Value<String>? moneda,
    Value<int>? tipo,
    Value<bool>? archivada,
    Value<String?>? idInstitucion,
    Value<String?>? numeroCuenta,
    Value<String?>? cci,
    Value<double>? saldoActual,
    Value<double>? saldoDisponible,
    Value<double>? lineaCredito,
    Value<double>? deudaTotal,
    Value<double>? deudaPEN,
    Value<double>? deudaUSD,
    Value<double?>? tasaRendimientoAnual,
    Value<double?>? limiteRetiroDiario,
    Value<int?>? diaCorte,
    Value<int?>? diaPago,
    Value<double?>? tea,
    Value<double?>? tcea,
    Value<String?>? tipoSeguroDesgravamen,
    Value<double?>? seguroDesgravamen,
    Value<String>? creadoEn,
    Value<String?>? eliminadoEn,
    Value<int>? rowid,
  }) {
    return CuentasCompanion(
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
      tipoSeguroDesgravamen:
          tipoSeguroDesgravamen ?? this.tipoSeguroDesgravamen,
      seguroDesgravamen: seguroDesgravamen ?? this.seguroDesgravamen,
      creadoEn: creadoEn ?? this.creadoEn,
      eliminadoEn: eliminadoEn ?? this.eliminadoEn,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (idUsuario.present) {
      map['id_usuario'] = Variable<String>(idUsuario.value);
    }
    if (pendienteSincronizar.present) {
      map['pendiente_sincronizar'] = Variable<int>(pendienteSincronizar.value);
    }
    if (actualizadoEn.present) {
      map['actualizado_en'] = Variable<String>(actualizadoEn.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (icono.present) {
      map['icono'] = Variable<String>(icono.value);
    }
    if (moneda.present) {
      map['moneda'] = Variable<String>(moneda.value);
    }
    if (tipo.present) {
      map['tipo'] = Variable<int>(tipo.value);
    }
    if (archivada.present) {
      map['archivada'] = Variable<bool>(archivada.value);
    }
    if (idInstitucion.present) {
      map['id_institucion'] = Variable<String>(idInstitucion.value);
    }
    if (numeroCuenta.present) {
      map['numero_cuenta'] = Variable<String>(numeroCuenta.value);
    }
    if (cci.present) {
      map['cci'] = Variable<String>(cci.value);
    }
    if (saldoActual.present) {
      map['saldo_actual'] = Variable<double>(saldoActual.value);
    }
    if (saldoDisponible.present) {
      map['saldo_disponible'] = Variable<double>(saldoDisponible.value);
    }
    if (lineaCredito.present) {
      map['linea_credito'] = Variable<double>(lineaCredito.value);
    }
    if (deudaTotal.present) {
      map['deuda_total'] = Variable<double>(deudaTotal.value);
    }
    if (deudaPEN.present) {
      map['deuda_p_e_n'] = Variable<double>(deudaPEN.value);
    }
    if (deudaUSD.present) {
      map['deuda_u_s_d'] = Variable<double>(deudaUSD.value);
    }
    if (tasaRendimientoAnual.present) {
      map['tasa_rendimiento_anual'] = Variable<double>(
        tasaRendimientoAnual.value,
      );
    }
    if (limiteRetiroDiario.present) {
      map['limite_retiro_diario'] = Variable<double>(limiteRetiroDiario.value);
    }
    if (diaCorte.present) {
      map['dia_corte'] = Variable<int>(diaCorte.value);
    }
    if (diaPago.present) {
      map['dia_pago'] = Variable<int>(diaPago.value);
    }
    if (tea.present) {
      map['tea'] = Variable<double>(tea.value);
    }
    if (tcea.present) {
      map['tcea'] = Variable<double>(tcea.value);
    }
    if (tipoSeguroDesgravamen.present) {
      map['tipo_seguro_desgravamen'] = Variable<String>(
        tipoSeguroDesgravamen.value,
      );
    }
    if (seguroDesgravamen.present) {
      map['seguro_desgravamen'] = Variable<double>(seguroDesgravamen.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<String>(creadoEn.value);
    }
    if (eliminadoEn.present) {
      map['eliminado_en'] = Variable<String>(eliminadoEn.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CuentasCompanion(')
          ..write('id: $id, ')
          ..write('idUsuario: $idUsuario, ')
          ..write('pendienteSincronizar: $pendienteSincronizar, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('nombre: $nombre, ')
          ..write('icono: $icono, ')
          ..write('moneda: $moneda, ')
          ..write('tipo: $tipo, ')
          ..write('archivada: $archivada, ')
          ..write('idInstitucion: $idInstitucion, ')
          ..write('numeroCuenta: $numeroCuenta, ')
          ..write('cci: $cci, ')
          ..write('saldoActual: $saldoActual, ')
          ..write('saldoDisponible: $saldoDisponible, ')
          ..write('lineaCredito: $lineaCredito, ')
          ..write('deudaTotal: $deudaTotal, ')
          ..write('deudaPEN: $deudaPEN, ')
          ..write('deudaUSD: $deudaUSD, ')
          ..write('tasaRendimientoAnual: $tasaRendimientoAnual, ')
          ..write('limiteRetiroDiario: $limiteRetiroDiario, ')
          ..write('diaCorte: $diaCorte, ')
          ..write('diaPago: $diaPago, ')
          ..write('tea: $tea, ')
          ..write('tcea: $tcea, ')
          ..write('tipoSeguroDesgravamen: $tipoSeguroDesgravamen, ')
          ..write('seguroDesgravamen: $seguroDesgravamen, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('eliminadoEn: $eliminadoEn, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TarjetasTable extends Tarjetas with TableInfo<$TarjetasTable, Tarjeta> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TarjetasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idUsuarioMeta = const VerificationMeta(
    'idUsuario',
  );
  @override
  late final GeneratedColumn<String> idUsuario = GeneratedColumn<String>(
    'id_usuario',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pendienteSincronizarMeta =
      const VerificationMeta('pendienteSincronizar');
  @override
  late final GeneratedColumn<int> pendienteSincronizar = GeneratedColumn<int>(
    'pendiente_sincronizar',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _actualizadoEnMeta = const VerificationMeta(
    'actualizadoEn',
  );
  @override
  late final GeneratedColumn<String> actualizadoEn = GeneratedColumn<String>(
    'actualizado_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
    'nombre',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tipoMeta = const VerificationMeta('tipo');
  @override
  late final GeneratedColumn<int> tipo = GeneratedColumn<int>(
    'tipo',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ultimosCuatroMeta = const VerificationMeta(
    'ultimosCuatro',
  );
  @override
  late final GeneratedColumn<String> ultimosCuatro = GeneratedColumn<String>(
    'ultimos_cuatro',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fechaVencimientoMeta = const VerificationMeta(
    'fechaVencimiento',
  );
  @override
  late final GeneratedColumn<String> fechaVencimiento = GeneratedColumn<String>(
    'fecha_vencimiento',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _marcaMeta = const VerificationMeta('marca');
  @override
  late final GeneratedColumn<String> marca = GeneratedColumn<String>(
    'marca',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nombreTitularExteriorMeta =
      const VerificationMeta('nombreTitularExterior');
  @override
  late final GeneratedColumn<String> nombreTitularExterior =
      GeneratedColumn<String>(
        'nombre_titular_exterior',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _limiteTransaccionPersonalizadoMeta =
      const VerificationMeta('limiteTransaccionPersonalizado');
  @override
  late final GeneratedColumn<double> limiteTransaccionPersonalizado =
      GeneratedColumn<double>(
        'limite_transaccion_personalizado',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        defaultValue: const Constant(0.0),
      );
  static const VerificationMeta _iconoMeta = const VerificationMeta('icono');
  @override
  late final GeneratedColumn<String> icono = GeneratedColumn<String>(
    'icono',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fondoHexMeta = const VerificationMeta(
    'fondoHex',
  );
  @override
  late final GeneratedColumn<String> fondoHex = GeneratedColumn<String>(
    'fondo_hex',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _creadoEnMeta = const VerificationMeta(
    'creadoEn',
  );
  @override
  late final GeneratedColumn<String> creadoEn = GeneratedColumn<String>(
    'creado_en',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _eliminadoEnMeta = const VerificationMeta(
    'eliminadoEn',
  );
  @override
  late final GeneratedColumn<String> eliminadoEn = GeneratedColumn<String>(
    'eliminado_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    idUsuario,
    pendienteSincronizar,
    actualizadoEn,
    nombre,
    tipo,
    ultimosCuatro,
    fechaVencimiento,
    marca,
    nombreTitularExterior,
    limiteTransaccionPersonalizado,
    icono,
    fondoHex,
    creadoEn,
    eliminadoEn,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tarjetas';
  @override
  VerificationContext validateIntegrity(
    Insertable<Tarjeta> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('id_usuario')) {
      context.handle(
        _idUsuarioMeta,
        idUsuario.isAcceptableOrUnknown(data['id_usuario']!, _idUsuarioMeta),
      );
    }
    if (data.containsKey('pendiente_sincronizar')) {
      context.handle(
        _pendienteSincronizarMeta,
        pendienteSincronizar.isAcceptableOrUnknown(
          data['pendiente_sincronizar']!,
          _pendienteSincronizarMeta,
        ),
      );
    }
    if (data.containsKey('actualizado_en')) {
      context.handle(
        _actualizadoEnMeta,
        actualizadoEn.isAcceptableOrUnknown(
          data['actualizado_en']!,
          _actualizadoEnMeta,
        ),
      );
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('tipo')) {
      context.handle(
        _tipoMeta,
        tipo.isAcceptableOrUnknown(data['tipo']!, _tipoMeta),
      );
    } else if (isInserting) {
      context.missing(_tipoMeta);
    }
    if (data.containsKey('ultimos_cuatro')) {
      context.handle(
        _ultimosCuatroMeta,
        ultimosCuatro.isAcceptableOrUnknown(
          data['ultimos_cuatro']!,
          _ultimosCuatroMeta,
        ),
      );
    }
    if (data.containsKey('fecha_vencimiento')) {
      context.handle(
        _fechaVencimientoMeta,
        fechaVencimiento.isAcceptableOrUnknown(
          data['fecha_vencimiento']!,
          _fechaVencimientoMeta,
        ),
      );
    }
    if (data.containsKey('marca')) {
      context.handle(
        _marcaMeta,
        marca.isAcceptableOrUnknown(data['marca']!, _marcaMeta),
      );
    }
    if (data.containsKey('nombre_titular_exterior')) {
      context.handle(
        _nombreTitularExteriorMeta,
        nombreTitularExterior.isAcceptableOrUnknown(
          data['nombre_titular_exterior']!,
          _nombreTitularExteriorMeta,
        ),
      );
    }
    if (data.containsKey('limite_transaccion_personalizado')) {
      context.handle(
        _limiteTransaccionPersonalizadoMeta,
        limiteTransaccionPersonalizado.isAcceptableOrUnknown(
          data['limite_transaccion_personalizado']!,
          _limiteTransaccionPersonalizadoMeta,
        ),
      );
    }
    if (data.containsKey('icono')) {
      context.handle(
        _iconoMeta,
        icono.isAcceptableOrUnknown(data['icono']!, _iconoMeta),
      );
    }
    if (data.containsKey('fondo_hex')) {
      context.handle(
        _fondoHexMeta,
        fondoHex.isAcceptableOrUnknown(data['fondo_hex']!, _fondoHexMeta),
      );
    }
    if (data.containsKey('creado_en')) {
      context.handle(
        _creadoEnMeta,
        creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta),
      );
    } else if (isInserting) {
      context.missing(_creadoEnMeta);
    }
    if (data.containsKey('eliminado_en')) {
      context.handle(
        _eliminadoEnMeta,
        eliminadoEn.isAcceptableOrUnknown(
          data['eliminado_en']!,
          _eliminadoEnMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Tarjeta map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Tarjeta(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      idUsuario: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_usuario'],
      ),
      pendienteSincronizar: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pendiente_sincronizar'],
      ),
      actualizadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}actualizado_en'],
      ),
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      )!,
      tipo: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tipo'],
      )!,
      ultimosCuatro: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ultimos_cuatro'],
      ),
      fechaVencimiento: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fecha_vencimiento'],
      ),
      marca: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}marca'],
      ),
      nombreTitularExterior: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre_titular_exterior'],
      ),
      limiteTransaccionPersonalizado: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}limite_transaccion_personalizado'],
      ),
      icono: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icono'],
      ),
      fondoHex: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fondo_hex'],
      ),
      creadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}creado_en'],
      )!,
      eliminadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}eliminado_en'],
      ),
    );
  }

  @override
  $TarjetasTable createAlias(String alias) {
    return $TarjetasTable(attachedDatabase, alias);
  }
}

class Tarjeta extends DataClass implements Insertable<Tarjeta> {
  final String id;
  final String? idUsuario;
  final int? pendienteSincronizar;
  final String? actualizadoEn;
  final String nombre;
  final int tipo;
  final String? ultimosCuatro;
  final String? fechaVencimiento;
  final String? marca;
  final String? nombreTitularExterior;
  final double? limiteTransaccionPersonalizado;
  final String? icono;
  final String? fondoHex;
  final String creadoEn;
  final String? eliminadoEn;
  const Tarjeta({
    required this.id,
    this.idUsuario,
    this.pendienteSincronizar,
    this.actualizadoEn,
    required this.nombre,
    required this.tipo,
    this.ultimosCuatro,
    this.fechaVencimiento,
    this.marca,
    this.nombreTitularExterior,
    this.limiteTransaccionPersonalizado,
    this.icono,
    this.fondoHex,
    required this.creadoEn,
    this.eliminadoEn,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || idUsuario != null) {
      map['id_usuario'] = Variable<String>(idUsuario);
    }
    if (!nullToAbsent || pendienteSincronizar != null) {
      map['pendiente_sincronizar'] = Variable<int>(pendienteSincronizar);
    }
    if (!nullToAbsent || actualizadoEn != null) {
      map['actualizado_en'] = Variable<String>(actualizadoEn);
    }
    map['nombre'] = Variable<String>(nombre);
    map['tipo'] = Variable<int>(tipo);
    if (!nullToAbsent || ultimosCuatro != null) {
      map['ultimos_cuatro'] = Variable<String>(ultimosCuatro);
    }
    if (!nullToAbsent || fechaVencimiento != null) {
      map['fecha_vencimiento'] = Variable<String>(fechaVencimiento);
    }
    if (!nullToAbsent || marca != null) {
      map['marca'] = Variable<String>(marca);
    }
    if (!nullToAbsent || nombreTitularExterior != null) {
      map['nombre_titular_exterior'] = Variable<String>(nombreTitularExterior);
    }
    if (!nullToAbsent || limiteTransaccionPersonalizado != null) {
      map['limite_transaccion_personalizado'] = Variable<double>(
        limiteTransaccionPersonalizado,
      );
    }
    if (!nullToAbsent || icono != null) {
      map['icono'] = Variable<String>(icono);
    }
    if (!nullToAbsent || fondoHex != null) {
      map['fondo_hex'] = Variable<String>(fondoHex);
    }
    map['creado_en'] = Variable<String>(creadoEn);
    if (!nullToAbsent || eliminadoEn != null) {
      map['eliminado_en'] = Variable<String>(eliminadoEn);
    }
    return map;
  }

  TarjetasCompanion toCompanion(bool nullToAbsent) {
    return TarjetasCompanion(
      id: Value(id),
      idUsuario: idUsuario == null && nullToAbsent
          ? const Value.absent()
          : Value(idUsuario),
      pendienteSincronizar: pendienteSincronizar == null && nullToAbsent
          ? const Value.absent()
          : Value(pendienteSincronizar),
      actualizadoEn: actualizadoEn == null && nullToAbsent
          ? const Value.absent()
          : Value(actualizadoEn),
      nombre: Value(nombre),
      tipo: Value(tipo),
      ultimosCuatro: ultimosCuatro == null && nullToAbsent
          ? const Value.absent()
          : Value(ultimosCuatro),
      fechaVencimiento: fechaVencimiento == null && nullToAbsent
          ? const Value.absent()
          : Value(fechaVencimiento),
      marca: marca == null && nullToAbsent
          ? const Value.absent()
          : Value(marca),
      nombreTitularExterior: nombreTitularExterior == null && nullToAbsent
          ? const Value.absent()
          : Value(nombreTitularExterior),
      limiteTransaccionPersonalizado:
          limiteTransaccionPersonalizado == null && nullToAbsent
          ? const Value.absent()
          : Value(limiteTransaccionPersonalizado),
      icono: icono == null && nullToAbsent
          ? const Value.absent()
          : Value(icono),
      fondoHex: fondoHex == null && nullToAbsent
          ? const Value.absent()
          : Value(fondoHex),
      creadoEn: Value(creadoEn),
      eliminadoEn: eliminadoEn == null && nullToAbsent
          ? const Value.absent()
          : Value(eliminadoEn),
    );
  }

  factory Tarjeta.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Tarjeta(
      id: serializer.fromJson<String>(json['id']),
      idUsuario: serializer.fromJson<String?>(json['idUsuario']),
      pendienteSincronizar: serializer.fromJson<int?>(
        json['pendienteSincronizar'],
      ),
      actualizadoEn: serializer.fromJson<String?>(json['actualizadoEn']),
      nombre: serializer.fromJson<String>(json['nombre']),
      tipo: serializer.fromJson<int>(json['tipo']),
      ultimosCuatro: serializer.fromJson<String?>(json['ultimosCuatro']),
      fechaVencimiento: serializer.fromJson<String?>(json['fechaVencimiento']),
      marca: serializer.fromJson<String?>(json['marca']),
      nombreTitularExterior: serializer.fromJson<String?>(
        json['nombreTitularExterior'],
      ),
      limiteTransaccionPersonalizado: serializer.fromJson<double?>(
        json['limiteTransaccionPersonalizado'],
      ),
      icono: serializer.fromJson<String?>(json['icono']),
      fondoHex: serializer.fromJson<String?>(json['fondoHex']),
      creadoEn: serializer.fromJson<String>(json['creadoEn']),
      eliminadoEn: serializer.fromJson<String?>(json['eliminadoEn']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'idUsuario': serializer.toJson<String?>(idUsuario),
      'pendienteSincronizar': serializer.toJson<int?>(pendienteSincronizar),
      'actualizadoEn': serializer.toJson<String?>(actualizadoEn),
      'nombre': serializer.toJson<String>(nombre),
      'tipo': serializer.toJson<int>(tipo),
      'ultimosCuatro': serializer.toJson<String?>(ultimosCuatro),
      'fechaVencimiento': serializer.toJson<String?>(fechaVencimiento),
      'marca': serializer.toJson<String?>(marca),
      'nombreTitularExterior': serializer.toJson<String?>(
        nombreTitularExterior,
      ),
      'limiteTransaccionPersonalizado': serializer.toJson<double?>(
        limiteTransaccionPersonalizado,
      ),
      'icono': serializer.toJson<String?>(icono),
      'fondoHex': serializer.toJson<String?>(fondoHex),
      'creadoEn': serializer.toJson<String>(creadoEn),
      'eliminadoEn': serializer.toJson<String?>(eliminadoEn),
    };
  }

  Tarjeta copyWith({
    String? id,
    Value<String?> idUsuario = const Value.absent(),
    Value<int?> pendienteSincronizar = const Value.absent(),
    Value<String?> actualizadoEn = const Value.absent(),
    String? nombre,
    int? tipo,
    Value<String?> ultimosCuatro = const Value.absent(),
    Value<String?> fechaVencimiento = const Value.absent(),
    Value<String?> marca = const Value.absent(),
    Value<String?> nombreTitularExterior = const Value.absent(),
    Value<double?> limiteTransaccionPersonalizado = const Value.absent(),
    Value<String?> icono = const Value.absent(),
    Value<String?> fondoHex = const Value.absent(),
    String? creadoEn,
    Value<String?> eliminadoEn = const Value.absent(),
  }) => Tarjeta(
    id: id ?? this.id,
    idUsuario: idUsuario.present ? idUsuario.value : this.idUsuario,
    pendienteSincronizar: pendienteSincronizar.present
        ? pendienteSincronizar.value
        : this.pendienteSincronizar,
    actualizadoEn: actualizadoEn.present
        ? actualizadoEn.value
        : this.actualizadoEn,
    nombre: nombre ?? this.nombre,
    tipo: tipo ?? this.tipo,
    ultimosCuatro: ultimosCuatro.present
        ? ultimosCuatro.value
        : this.ultimosCuatro,
    fechaVencimiento: fechaVencimiento.present
        ? fechaVencimiento.value
        : this.fechaVencimiento,
    marca: marca.present ? marca.value : this.marca,
    nombreTitularExterior: nombreTitularExterior.present
        ? nombreTitularExterior.value
        : this.nombreTitularExterior,
    limiteTransaccionPersonalizado: limiteTransaccionPersonalizado.present
        ? limiteTransaccionPersonalizado.value
        : this.limiteTransaccionPersonalizado,
    icono: icono.present ? icono.value : this.icono,
    fondoHex: fondoHex.present ? fondoHex.value : this.fondoHex,
    creadoEn: creadoEn ?? this.creadoEn,
    eliminadoEn: eliminadoEn.present ? eliminadoEn.value : this.eliminadoEn,
  );
  Tarjeta copyWithCompanion(TarjetasCompanion data) {
    return Tarjeta(
      id: data.id.present ? data.id.value : this.id,
      idUsuario: data.idUsuario.present ? data.idUsuario.value : this.idUsuario,
      pendienteSincronizar: data.pendienteSincronizar.present
          ? data.pendienteSincronizar.value
          : this.pendienteSincronizar,
      actualizadoEn: data.actualizadoEn.present
          ? data.actualizadoEn.value
          : this.actualizadoEn,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      tipo: data.tipo.present ? data.tipo.value : this.tipo,
      ultimosCuatro: data.ultimosCuatro.present
          ? data.ultimosCuatro.value
          : this.ultimosCuatro,
      fechaVencimiento: data.fechaVencimiento.present
          ? data.fechaVencimiento.value
          : this.fechaVencimiento,
      marca: data.marca.present ? data.marca.value : this.marca,
      nombreTitularExterior: data.nombreTitularExterior.present
          ? data.nombreTitularExterior.value
          : this.nombreTitularExterior,
      limiteTransaccionPersonalizado:
          data.limiteTransaccionPersonalizado.present
          ? data.limiteTransaccionPersonalizado.value
          : this.limiteTransaccionPersonalizado,
      icono: data.icono.present ? data.icono.value : this.icono,
      fondoHex: data.fondoHex.present ? data.fondoHex.value : this.fondoHex,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
      eliminadoEn: data.eliminadoEn.present
          ? data.eliminadoEn.value
          : this.eliminadoEn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Tarjeta(')
          ..write('id: $id, ')
          ..write('idUsuario: $idUsuario, ')
          ..write('pendienteSincronizar: $pendienteSincronizar, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('nombre: $nombre, ')
          ..write('tipo: $tipo, ')
          ..write('ultimosCuatro: $ultimosCuatro, ')
          ..write('fechaVencimiento: $fechaVencimiento, ')
          ..write('marca: $marca, ')
          ..write('nombreTitularExterior: $nombreTitularExterior, ')
          ..write(
            'limiteTransaccionPersonalizado: $limiteTransaccionPersonalizado, ',
          )
          ..write('icono: $icono, ')
          ..write('fondoHex: $fondoHex, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('eliminadoEn: $eliminadoEn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    idUsuario,
    pendienteSincronizar,
    actualizadoEn,
    nombre,
    tipo,
    ultimosCuatro,
    fechaVencimiento,
    marca,
    nombreTitularExterior,
    limiteTransaccionPersonalizado,
    icono,
    fondoHex,
    creadoEn,
    eliminadoEn,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Tarjeta &&
          other.id == this.id &&
          other.idUsuario == this.idUsuario &&
          other.pendienteSincronizar == this.pendienteSincronizar &&
          other.actualizadoEn == this.actualizadoEn &&
          other.nombre == this.nombre &&
          other.tipo == this.tipo &&
          other.ultimosCuatro == this.ultimosCuatro &&
          other.fechaVencimiento == this.fechaVencimiento &&
          other.marca == this.marca &&
          other.nombreTitularExterior == this.nombreTitularExterior &&
          other.limiteTransaccionPersonalizado ==
              this.limiteTransaccionPersonalizado &&
          other.icono == this.icono &&
          other.fondoHex == this.fondoHex &&
          other.creadoEn == this.creadoEn &&
          other.eliminadoEn == this.eliminadoEn);
}

class TarjetasCompanion extends UpdateCompanion<Tarjeta> {
  final Value<String> id;
  final Value<String?> idUsuario;
  final Value<int?> pendienteSincronizar;
  final Value<String?> actualizadoEn;
  final Value<String> nombre;
  final Value<int> tipo;
  final Value<String?> ultimosCuatro;
  final Value<String?> fechaVencimiento;
  final Value<String?> marca;
  final Value<String?> nombreTitularExterior;
  final Value<double?> limiteTransaccionPersonalizado;
  final Value<String?> icono;
  final Value<String?> fondoHex;
  final Value<String> creadoEn;
  final Value<String?> eliminadoEn;
  final Value<int> rowid;
  const TarjetasCompanion({
    this.id = const Value.absent(),
    this.idUsuario = const Value.absent(),
    this.pendienteSincronizar = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.nombre = const Value.absent(),
    this.tipo = const Value.absent(),
    this.ultimosCuatro = const Value.absent(),
    this.fechaVencimiento = const Value.absent(),
    this.marca = const Value.absent(),
    this.nombreTitularExterior = const Value.absent(),
    this.limiteTransaccionPersonalizado = const Value.absent(),
    this.icono = const Value.absent(),
    this.fondoHex = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.eliminadoEn = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TarjetasCompanion.insert({
    required String id,
    this.idUsuario = const Value.absent(),
    this.pendienteSincronizar = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    required String nombre,
    required int tipo,
    this.ultimosCuatro = const Value.absent(),
    this.fechaVencimiento = const Value.absent(),
    this.marca = const Value.absent(),
    this.nombreTitularExterior = const Value.absent(),
    this.limiteTransaccionPersonalizado = const Value.absent(),
    this.icono = const Value.absent(),
    this.fondoHex = const Value.absent(),
    required String creadoEn,
    this.eliminadoEn = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       nombre = Value(nombre),
       tipo = Value(tipo),
       creadoEn = Value(creadoEn);
  static Insertable<Tarjeta> custom({
    Expression<String>? id,
    Expression<String>? idUsuario,
    Expression<int>? pendienteSincronizar,
    Expression<String>? actualizadoEn,
    Expression<String>? nombre,
    Expression<int>? tipo,
    Expression<String>? ultimosCuatro,
    Expression<String>? fechaVencimiento,
    Expression<String>? marca,
    Expression<String>? nombreTitularExterior,
    Expression<double>? limiteTransaccionPersonalizado,
    Expression<String>? icono,
    Expression<String>? fondoHex,
    Expression<String>? creadoEn,
    Expression<String>? eliminadoEn,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (idUsuario != null) 'id_usuario': idUsuario,
      if (pendienteSincronizar != null)
        'pendiente_sincronizar': pendienteSincronizar,
      if (actualizadoEn != null) 'actualizado_en': actualizadoEn,
      if (nombre != null) 'nombre': nombre,
      if (tipo != null) 'tipo': tipo,
      if (ultimosCuatro != null) 'ultimos_cuatro': ultimosCuatro,
      if (fechaVencimiento != null) 'fecha_vencimiento': fechaVencimiento,
      if (marca != null) 'marca': marca,
      if (nombreTitularExterior != null)
        'nombre_titular_exterior': nombreTitularExterior,
      if (limiteTransaccionPersonalizado != null)
        'limite_transaccion_personalizado': limiteTransaccionPersonalizado,
      if (icono != null) 'icono': icono,
      if (fondoHex != null) 'fondo_hex': fondoHex,
      if (creadoEn != null) 'creado_en': creadoEn,
      if (eliminadoEn != null) 'eliminado_en': eliminadoEn,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TarjetasCompanion copyWith({
    Value<String>? id,
    Value<String?>? idUsuario,
    Value<int?>? pendienteSincronizar,
    Value<String?>? actualizadoEn,
    Value<String>? nombre,
    Value<int>? tipo,
    Value<String?>? ultimosCuatro,
    Value<String?>? fechaVencimiento,
    Value<String?>? marca,
    Value<String?>? nombreTitularExterior,
    Value<double?>? limiteTransaccionPersonalizado,
    Value<String?>? icono,
    Value<String?>? fondoHex,
    Value<String>? creadoEn,
    Value<String?>? eliminadoEn,
    Value<int>? rowid,
  }) {
    return TarjetasCompanion(
      id: id ?? this.id,
      idUsuario: idUsuario ?? this.idUsuario,
      pendienteSincronizar: pendienteSincronizar ?? this.pendienteSincronizar,
      actualizadoEn: actualizadoEn ?? this.actualizadoEn,
      nombre: nombre ?? this.nombre,
      tipo: tipo ?? this.tipo,
      ultimosCuatro: ultimosCuatro ?? this.ultimosCuatro,
      fechaVencimiento: fechaVencimiento ?? this.fechaVencimiento,
      marca: marca ?? this.marca,
      nombreTitularExterior:
          nombreTitularExterior ?? this.nombreTitularExterior,
      limiteTransaccionPersonalizado:
          limiteTransaccionPersonalizado ?? this.limiteTransaccionPersonalizado,
      icono: icono ?? this.icono,
      fondoHex: fondoHex ?? this.fondoHex,
      creadoEn: creadoEn ?? this.creadoEn,
      eliminadoEn: eliminadoEn ?? this.eliminadoEn,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (idUsuario.present) {
      map['id_usuario'] = Variable<String>(idUsuario.value);
    }
    if (pendienteSincronizar.present) {
      map['pendiente_sincronizar'] = Variable<int>(pendienteSincronizar.value);
    }
    if (actualizadoEn.present) {
      map['actualizado_en'] = Variable<String>(actualizadoEn.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (tipo.present) {
      map['tipo'] = Variable<int>(tipo.value);
    }
    if (ultimosCuatro.present) {
      map['ultimos_cuatro'] = Variable<String>(ultimosCuatro.value);
    }
    if (fechaVencimiento.present) {
      map['fecha_vencimiento'] = Variable<String>(fechaVencimiento.value);
    }
    if (marca.present) {
      map['marca'] = Variable<String>(marca.value);
    }
    if (nombreTitularExterior.present) {
      map['nombre_titular_exterior'] = Variable<String>(
        nombreTitularExterior.value,
      );
    }
    if (limiteTransaccionPersonalizado.present) {
      map['limite_transaccion_personalizado'] = Variable<double>(
        limiteTransaccionPersonalizado.value,
      );
    }
    if (icono.present) {
      map['icono'] = Variable<String>(icono.value);
    }
    if (fondoHex.present) {
      map['fondo_hex'] = Variable<String>(fondoHex.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<String>(creadoEn.value);
    }
    if (eliminadoEn.present) {
      map['eliminado_en'] = Variable<String>(eliminadoEn.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TarjetasCompanion(')
          ..write('id: $id, ')
          ..write('idUsuario: $idUsuario, ')
          ..write('pendienteSincronizar: $pendienteSincronizar, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('nombre: $nombre, ')
          ..write('tipo: $tipo, ')
          ..write('ultimosCuatro: $ultimosCuatro, ')
          ..write('fechaVencimiento: $fechaVencimiento, ')
          ..write('marca: $marca, ')
          ..write('nombreTitularExterior: $nombreTitularExterior, ')
          ..write(
            'limiteTransaccionPersonalizado: $limiteTransaccionPersonalizado, ',
          )
          ..write('icono: $icono, ')
          ..write('fondoHex: $fondoHex, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('eliminadoEn: $eliminadoEn, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TarjetaCuentasTable extends TarjetaCuentas
    with TableInfo<$TarjetaCuentasTable, TarjetaCuenta> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TarjetaCuentasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idUsuarioMeta = const VerificationMeta(
    'idUsuario',
  );
  @override
  late final GeneratedColumn<String> idUsuario = GeneratedColumn<String>(
    'id_usuario',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pendienteSincronizarMeta =
      const VerificationMeta('pendienteSincronizar');
  @override
  late final GeneratedColumn<int> pendienteSincronizar = GeneratedColumn<int>(
    'pendiente_sincronizar',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _actualizadoEnMeta = const VerificationMeta(
    'actualizadoEn',
  );
  @override
  late final GeneratedColumn<String> actualizadoEn = GeneratedColumn<String>(
    'actualizado_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _idTarjetaMeta = const VerificationMeta(
    'idTarjeta',
  );
  @override
  late final GeneratedColumn<String> idTarjeta = GeneratedColumn<String>(
    'id_tarjeta',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idCuentaMeta = const VerificationMeta(
    'idCuenta',
  );
  @override
  late final GeneratedColumn<String> idCuenta = GeneratedColumn<String>(
    'id_cuenta',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _esPrincipalMeta = const VerificationMeta(
    'esPrincipal',
  );
  @override
  late final GeneratedColumn<bool> esPrincipal = GeneratedColumn<bool>(
    'es_principal',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("es_principal" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _ordenPrioridadMeta = const VerificationMeta(
    'ordenPrioridad',
  );
  @override
  late final GeneratedColumn<int> ordenPrioridad = GeneratedColumn<int>(
    'orden_prioridad',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _preguntarSiempreMeta = const VerificationMeta(
    'preguntarSiempre',
  );
  @override
  late final GeneratedColumn<bool> preguntarSiempre = GeneratedColumn<bool>(
    'preguntar_siempre',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("preguntar_siempre" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _creadoEnMeta = const VerificationMeta(
    'creadoEn',
  );
  @override
  late final GeneratedColumn<String> creadoEn = GeneratedColumn<String>(
    'creado_en',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _eliminadoEnMeta = const VerificationMeta(
    'eliminadoEn',
  );
  @override
  late final GeneratedColumn<String> eliminadoEn = GeneratedColumn<String>(
    'eliminado_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    idUsuario,
    pendienteSincronizar,
    actualizadoEn,
    idTarjeta,
    idCuenta,
    esPrincipal,
    ordenPrioridad,
    preguntarSiempre,
    creadoEn,
    eliminadoEn,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tarjeta_cuentas';
  @override
  VerificationContext validateIntegrity(
    Insertable<TarjetaCuenta> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('id_usuario')) {
      context.handle(
        _idUsuarioMeta,
        idUsuario.isAcceptableOrUnknown(data['id_usuario']!, _idUsuarioMeta),
      );
    }
    if (data.containsKey('pendiente_sincronizar')) {
      context.handle(
        _pendienteSincronizarMeta,
        pendienteSincronizar.isAcceptableOrUnknown(
          data['pendiente_sincronizar']!,
          _pendienteSincronizarMeta,
        ),
      );
    }
    if (data.containsKey('actualizado_en')) {
      context.handle(
        _actualizadoEnMeta,
        actualizadoEn.isAcceptableOrUnknown(
          data['actualizado_en']!,
          _actualizadoEnMeta,
        ),
      );
    }
    if (data.containsKey('id_tarjeta')) {
      context.handle(
        _idTarjetaMeta,
        idTarjeta.isAcceptableOrUnknown(data['id_tarjeta']!, _idTarjetaMeta),
      );
    } else if (isInserting) {
      context.missing(_idTarjetaMeta);
    }
    if (data.containsKey('id_cuenta')) {
      context.handle(
        _idCuentaMeta,
        idCuenta.isAcceptableOrUnknown(data['id_cuenta']!, _idCuentaMeta),
      );
    } else if (isInserting) {
      context.missing(_idCuentaMeta);
    }
    if (data.containsKey('es_principal')) {
      context.handle(
        _esPrincipalMeta,
        esPrincipal.isAcceptableOrUnknown(
          data['es_principal']!,
          _esPrincipalMeta,
        ),
      );
    }
    if (data.containsKey('orden_prioridad')) {
      context.handle(
        _ordenPrioridadMeta,
        ordenPrioridad.isAcceptableOrUnknown(
          data['orden_prioridad']!,
          _ordenPrioridadMeta,
        ),
      );
    }
    if (data.containsKey('preguntar_siempre')) {
      context.handle(
        _preguntarSiempreMeta,
        preguntarSiempre.isAcceptableOrUnknown(
          data['preguntar_siempre']!,
          _preguntarSiempreMeta,
        ),
      );
    }
    if (data.containsKey('creado_en')) {
      context.handle(
        _creadoEnMeta,
        creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta),
      );
    } else if (isInserting) {
      context.missing(_creadoEnMeta);
    }
    if (data.containsKey('eliminado_en')) {
      context.handle(
        _eliminadoEnMeta,
        eliminadoEn.isAcceptableOrUnknown(
          data['eliminado_en']!,
          _eliminadoEnMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TarjetaCuenta map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TarjetaCuenta(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      idUsuario: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_usuario'],
      ),
      pendienteSincronizar: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pendiente_sincronizar'],
      ),
      actualizadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}actualizado_en'],
      ),
      idTarjeta: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_tarjeta'],
      )!,
      idCuenta: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_cuenta'],
      )!,
      esPrincipal: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}es_principal'],
      )!,
      ordenPrioridad: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}orden_prioridad'],
      )!,
      preguntarSiempre: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}preguntar_siempre'],
      )!,
      creadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}creado_en'],
      )!,
      eliminadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}eliminado_en'],
      ),
    );
  }

  @override
  $TarjetaCuentasTable createAlias(String alias) {
    return $TarjetaCuentasTable(attachedDatabase, alias);
  }
}

class TarjetaCuenta extends DataClass implements Insertable<TarjetaCuenta> {
  final String id;
  final String? idUsuario;
  final int? pendienteSincronizar;
  final String? actualizadoEn;
  final String idTarjeta;
  final String idCuenta;
  final bool esPrincipal;
  final int ordenPrioridad;
  final bool preguntarSiempre;
  final String creadoEn;
  final String? eliminadoEn;
  const TarjetaCuenta({
    required this.id,
    this.idUsuario,
    this.pendienteSincronizar,
    this.actualizadoEn,
    required this.idTarjeta,
    required this.idCuenta,
    required this.esPrincipal,
    required this.ordenPrioridad,
    required this.preguntarSiempre,
    required this.creadoEn,
    this.eliminadoEn,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || idUsuario != null) {
      map['id_usuario'] = Variable<String>(idUsuario);
    }
    if (!nullToAbsent || pendienteSincronizar != null) {
      map['pendiente_sincronizar'] = Variable<int>(pendienteSincronizar);
    }
    if (!nullToAbsent || actualizadoEn != null) {
      map['actualizado_en'] = Variable<String>(actualizadoEn);
    }
    map['id_tarjeta'] = Variable<String>(idTarjeta);
    map['id_cuenta'] = Variable<String>(idCuenta);
    map['es_principal'] = Variable<bool>(esPrincipal);
    map['orden_prioridad'] = Variable<int>(ordenPrioridad);
    map['preguntar_siempre'] = Variable<bool>(preguntarSiempre);
    map['creado_en'] = Variable<String>(creadoEn);
    if (!nullToAbsent || eliminadoEn != null) {
      map['eliminado_en'] = Variable<String>(eliminadoEn);
    }
    return map;
  }

  TarjetaCuentasCompanion toCompanion(bool nullToAbsent) {
    return TarjetaCuentasCompanion(
      id: Value(id),
      idUsuario: idUsuario == null && nullToAbsent
          ? const Value.absent()
          : Value(idUsuario),
      pendienteSincronizar: pendienteSincronizar == null && nullToAbsent
          ? const Value.absent()
          : Value(pendienteSincronizar),
      actualizadoEn: actualizadoEn == null && nullToAbsent
          ? const Value.absent()
          : Value(actualizadoEn),
      idTarjeta: Value(idTarjeta),
      idCuenta: Value(idCuenta),
      esPrincipal: Value(esPrincipal),
      ordenPrioridad: Value(ordenPrioridad),
      preguntarSiempre: Value(preguntarSiempre),
      creadoEn: Value(creadoEn),
      eliminadoEn: eliminadoEn == null && nullToAbsent
          ? const Value.absent()
          : Value(eliminadoEn),
    );
  }

  factory TarjetaCuenta.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TarjetaCuenta(
      id: serializer.fromJson<String>(json['id']),
      idUsuario: serializer.fromJson<String?>(json['idUsuario']),
      pendienteSincronizar: serializer.fromJson<int?>(
        json['pendienteSincronizar'],
      ),
      actualizadoEn: serializer.fromJson<String?>(json['actualizadoEn']),
      idTarjeta: serializer.fromJson<String>(json['idTarjeta']),
      idCuenta: serializer.fromJson<String>(json['idCuenta']),
      esPrincipal: serializer.fromJson<bool>(json['esPrincipal']),
      ordenPrioridad: serializer.fromJson<int>(json['ordenPrioridad']),
      preguntarSiempre: serializer.fromJson<bool>(json['preguntarSiempre']),
      creadoEn: serializer.fromJson<String>(json['creadoEn']),
      eliminadoEn: serializer.fromJson<String?>(json['eliminadoEn']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'idUsuario': serializer.toJson<String?>(idUsuario),
      'pendienteSincronizar': serializer.toJson<int?>(pendienteSincronizar),
      'actualizadoEn': serializer.toJson<String?>(actualizadoEn),
      'idTarjeta': serializer.toJson<String>(idTarjeta),
      'idCuenta': serializer.toJson<String>(idCuenta),
      'esPrincipal': serializer.toJson<bool>(esPrincipal),
      'ordenPrioridad': serializer.toJson<int>(ordenPrioridad),
      'preguntarSiempre': serializer.toJson<bool>(preguntarSiempre),
      'creadoEn': serializer.toJson<String>(creadoEn),
      'eliminadoEn': serializer.toJson<String?>(eliminadoEn),
    };
  }

  TarjetaCuenta copyWith({
    String? id,
    Value<String?> idUsuario = const Value.absent(),
    Value<int?> pendienteSincronizar = const Value.absent(),
    Value<String?> actualizadoEn = const Value.absent(),
    String? idTarjeta,
    String? idCuenta,
    bool? esPrincipal,
    int? ordenPrioridad,
    bool? preguntarSiempre,
    String? creadoEn,
    Value<String?> eliminadoEn = const Value.absent(),
  }) => TarjetaCuenta(
    id: id ?? this.id,
    idUsuario: idUsuario.present ? idUsuario.value : this.idUsuario,
    pendienteSincronizar: pendienteSincronizar.present
        ? pendienteSincronizar.value
        : this.pendienteSincronizar,
    actualizadoEn: actualizadoEn.present
        ? actualizadoEn.value
        : this.actualizadoEn,
    idTarjeta: idTarjeta ?? this.idTarjeta,
    idCuenta: idCuenta ?? this.idCuenta,
    esPrincipal: esPrincipal ?? this.esPrincipal,
    ordenPrioridad: ordenPrioridad ?? this.ordenPrioridad,
    preguntarSiempre: preguntarSiempre ?? this.preguntarSiempre,
    creadoEn: creadoEn ?? this.creadoEn,
    eliminadoEn: eliminadoEn.present ? eliminadoEn.value : this.eliminadoEn,
  );
  TarjetaCuenta copyWithCompanion(TarjetaCuentasCompanion data) {
    return TarjetaCuenta(
      id: data.id.present ? data.id.value : this.id,
      idUsuario: data.idUsuario.present ? data.idUsuario.value : this.idUsuario,
      pendienteSincronizar: data.pendienteSincronizar.present
          ? data.pendienteSincronizar.value
          : this.pendienteSincronizar,
      actualizadoEn: data.actualizadoEn.present
          ? data.actualizadoEn.value
          : this.actualizadoEn,
      idTarjeta: data.idTarjeta.present ? data.idTarjeta.value : this.idTarjeta,
      idCuenta: data.idCuenta.present ? data.idCuenta.value : this.idCuenta,
      esPrincipal: data.esPrincipal.present
          ? data.esPrincipal.value
          : this.esPrincipal,
      ordenPrioridad: data.ordenPrioridad.present
          ? data.ordenPrioridad.value
          : this.ordenPrioridad,
      preguntarSiempre: data.preguntarSiempre.present
          ? data.preguntarSiempre.value
          : this.preguntarSiempre,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
      eliminadoEn: data.eliminadoEn.present
          ? data.eliminadoEn.value
          : this.eliminadoEn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TarjetaCuenta(')
          ..write('id: $id, ')
          ..write('idUsuario: $idUsuario, ')
          ..write('pendienteSincronizar: $pendienteSincronizar, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('idTarjeta: $idTarjeta, ')
          ..write('idCuenta: $idCuenta, ')
          ..write('esPrincipal: $esPrincipal, ')
          ..write('ordenPrioridad: $ordenPrioridad, ')
          ..write('preguntarSiempre: $preguntarSiempre, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('eliminadoEn: $eliminadoEn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    idUsuario,
    pendienteSincronizar,
    actualizadoEn,
    idTarjeta,
    idCuenta,
    esPrincipal,
    ordenPrioridad,
    preguntarSiempre,
    creadoEn,
    eliminadoEn,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TarjetaCuenta &&
          other.id == this.id &&
          other.idUsuario == this.idUsuario &&
          other.pendienteSincronizar == this.pendienteSincronizar &&
          other.actualizadoEn == this.actualizadoEn &&
          other.idTarjeta == this.idTarjeta &&
          other.idCuenta == this.idCuenta &&
          other.esPrincipal == this.esPrincipal &&
          other.ordenPrioridad == this.ordenPrioridad &&
          other.preguntarSiempre == this.preguntarSiempre &&
          other.creadoEn == this.creadoEn &&
          other.eliminadoEn == this.eliminadoEn);
}

class TarjetaCuentasCompanion extends UpdateCompanion<TarjetaCuenta> {
  final Value<String> id;
  final Value<String?> idUsuario;
  final Value<int?> pendienteSincronizar;
  final Value<String?> actualizadoEn;
  final Value<String> idTarjeta;
  final Value<String> idCuenta;
  final Value<bool> esPrincipal;
  final Value<int> ordenPrioridad;
  final Value<bool> preguntarSiempre;
  final Value<String> creadoEn;
  final Value<String?> eliminadoEn;
  final Value<int> rowid;
  const TarjetaCuentasCompanion({
    this.id = const Value.absent(),
    this.idUsuario = const Value.absent(),
    this.pendienteSincronizar = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.idTarjeta = const Value.absent(),
    this.idCuenta = const Value.absent(),
    this.esPrincipal = const Value.absent(),
    this.ordenPrioridad = const Value.absent(),
    this.preguntarSiempre = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.eliminadoEn = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TarjetaCuentasCompanion.insert({
    required String id,
    this.idUsuario = const Value.absent(),
    this.pendienteSincronizar = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    required String idTarjeta,
    required String idCuenta,
    this.esPrincipal = const Value.absent(),
    this.ordenPrioridad = const Value.absent(),
    this.preguntarSiempre = const Value.absent(),
    required String creadoEn,
    this.eliminadoEn = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       idTarjeta = Value(idTarjeta),
       idCuenta = Value(idCuenta),
       creadoEn = Value(creadoEn);
  static Insertable<TarjetaCuenta> custom({
    Expression<String>? id,
    Expression<String>? idUsuario,
    Expression<int>? pendienteSincronizar,
    Expression<String>? actualizadoEn,
    Expression<String>? idTarjeta,
    Expression<String>? idCuenta,
    Expression<bool>? esPrincipal,
    Expression<int>? ordenPrioridad,
    Expression<bool>? preguntarSiempre,
    Expression<String>? creadoEn,
    Expression<String>? eliminadoEn,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (idUsuario != null) 'id_usuario': idUsuario,
      if (pendienteSincronizar != null)
        'pendiente_sincronizar': pendienteSincronizar,
      if (actualizadoEn != null) 'actualizado_en': actualizadoEn,
      if (idTarjeta != null) 'id_tarjeta': idTarjeta,
      if (idCuenta != null) 'id_cuenta': idCuenta,
      if (esPrincipal != null) 'es_principal': esPrincipal,
      if (ordenPrioridad != null) 'orden_prioridad': ordenPrioridad,
      if (preguntarSiempre != null) 'preguntar_siempre': preguntarSiempre,
      if (creadoEn != null) 'creado_en': creadoEn,
      if (eliminadoEn != null) 'eliminado_en': eliminadoEn,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TarjetaCuentasCompanion copyWith({
    Value<String>? id,
    Value<String?>? idUsuario,
    Value<int?>? pendienteSincronizar,
    Value<String?>? actualizadoEn,
    Value<String>? idTarjeta,
    Value<String>? idCuenta,
    Value<bool>? esPrincipal,
    Value<int>? ordenPrioridad,
    Value<bool>? preguntarSiempre,
    Value<String>? creadoEn,
    Value<String?>? eliminadoEn,
    Value<int>? rowid,
  }) {
    return TarjetaCuentasCompanion(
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
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (idUsuario.present) {
      map['id_usuario'] = Variable<String>(idUsuario.value);
    }
    if (pendienteSincronizar.present) {
      map['pendiente_sincronizar'] = Variable<int>(pendienteSincronizar.value);
    }
    if (actualizadoEn.present) {
      map['actualizado_en'] = Variable<String>(actualizadoEn.value);
    }
    if (idTarjeta.present) {
      map['id_tarjeta'] = Variable<String>(idTarjeta.value);
    }
    if (idCuenta.present) {
      map['id_cuenta'] = Variable<String>(idCuenta.value);
    }
    if (esPrincipal.present) {
      map['es_principal'] = Variable<bool>(esPrincipal.value);
    }
    if (ordenPrioridad.present) {
      map['orden_prioridad'] = Variable<int>(ordenPrioridad.value);
    }
    if (preguntarSiempre.present) {
      map['preguntar_siempre'] = Variable<bool>(preguntarSiempre.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<String>(creadoEn.value);
    }
    if (eliminadoEn.present) {
      map['eliminado_en'] = Variable<String>(eliminadoEn.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TarjetaCuentasCompanion(')
          ..write('id: $id, ')
          ..write('idUsuario: $idUsuario, ')
          ..write('pendienteSincronizar: $pendienteSincronizar, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('idTarjeta: $idTarjeta, ')
          ..write('idCuenta: $idCuenta, ')
          ..write('esPrincipal: $esPrincipal, ')
          ..write('ordenPrioridad: $ordenPrioridad, ')
          ..write('preguntarSiempre: $preguntarSiempre, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('eliminadoEn: $eliminadoEn, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CategoriasTable extends Categorias
    with TableInfo<$CategoriasTable, Categoria> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CategoriasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idUsuarioMeta = const VerificationMeta(
    'idUsuario',
  );
  @override
  late final GeneratedColumn<String> idUsuario = GeneratedColumn<String>(
    'id_usuario',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pendienteSincronizarMeta =
      const VerificationMeta('pendienteSincronizar');
  @override
  late final GeneratedColumn<int> pendienteSincronizar = GeneratedColumn<int>(
    'pendiente_sincronizar',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _actualizadoEnMeta = const VerificationMeta(
    'actualizadoEn',
  );
  @override
  late final GeneratedColumn<String> actualizadoEn = GeneratedColumn<String>(
    'actualizado_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
    'nombre',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tipoMeta = const VerificationMeta('tipo');
  @override
  late final GeneratedColumn<int> tipo = GeneratedColumn<int>(
    'tipo',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _iconoMeta = const VerificationMeta('icono');
  @override
  late final GeneratedColumn<String> icono = GeneratedColumn<String>(
    'icono',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _monedaMeta = const VerificationMeta('moneda');
  @override
  late final GeneratedColumn<String> moneda = GeneratedColumn<String>(
    'moneda',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _montoPresupuestoMeta = const VerificationMeta(
    'montoPresupuesto',
  );
  @override
  late final GeneratedColumn<double> montoPresupuesto = GeneratedColumn<double>(
    'monto_presupuesto',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idPadreMeta = const VerificationMeta(
    'idPadre',
  );
  @override
  late final GeneratedColumn<String> idPadre = GeneratedColumn<String>(
    'id_padre',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _creadoEnMeta = const VerificationMeta(
    'creadoEn',
  );
  @override
  late final GeneratedColumn<String> creadoEn = GeneratedColumn<String>(
    'creado_en',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _eliminadoEnMeta = const VerificationMeta(
    'eliminadoEn',
  );
  @override
  late final GeneratedColumn<String> eliminadoEn = GeneratedColumn<String>(
    'eliminado_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    idUsuario,
    pendienteSincronizar,
    actualizadoEn,
    nombre,
    tipo,
    icono,
    moneda,
    montoPresupuesto,
    idPadre,
    creadoEn,
    eliminadoEn,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'categorias';
  @override
  VerificationContext validateIntegrity(
    Insertable<Categoria> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('id_usuario')) {
      context.handle(
        _idUsuarioMeta,
        idUsuario.isAcceptableOrUnknown(data['id_usuario']!, _idUsuarioMeta),
      );
    }
    if (data.containsKey('pendiente_sincronizar')) {
      context.handle(
        _pendienteSincronizarMeta,
        pendienteSincronizar.isAcceptableOrUnknown(
          data['pendiente_sincronizar']!,
          _pendienteSincronizarMeta,
        ),
      );
    }
    if (data.containsKey('actualizado_en')) {
      context.handle(
        _actualizadoEnMeta,
        actualizadoEn.isAcceptableOrUnknown(
          data['actualizado_en']!,
          _actualizadoEnMeta,
        ),
      );
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('tipo')) {
      context.handle(
        _tipoMeta,
        tipo.isAcceptableOrUnknown(data['tipo']!, _tipoMeta),
      );
    } else if (isInserting) {
      context.missing(_tipoMeta);
    }
    if (data.containsKey('icono')) {
      context.handle(
        _iconoMeta,
        icono.isAcceptableOrUnknown(data['icono']!, _iconoMeta),
      );
    } else if (isInserting) {
      context.missing(_iconoMeta);
    }
    if (data.containsKey('moneda')) {
      context.handle(
        _monedaMeta,
        moneda.isAcceptableOrUnknown(data['moneda']!, _monedaMeta),
      );
    } else if (isInserting) {
      context.missing(_monedaMeta);
    }
    if (data.containsKey('monto_presupuesto')) {
      context.handle(
        _montoPresupuestoMeta,
        montoPresupuesto.isAcceptableOrUnknown(
          data['monto_presupuesto']!,
          _montoPresupuestoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_montoPresupuestoMeta);
    }
    if (data.containsKey('id_padre')) {
      context.handle(
        _idPadreMeta,
        idPadre.isAcceptableOrUnknown(data['id_padre']!, _idPadreMeta),
      );
    }
    if (data.containsKey('creado_en')) {
      context.handle(
        _creadoEnMeta,
        creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta),
      );
    } else if (isInserting) {
      context.missing(_creadoEnMeta);
    }
    if (data.containsKey('eliminado_en')) {
      context.handle(
        _eliminadoEnMeta,
        eliminadoEn.isAcceptableOrUnknown(
          data['eliminado_en']!,
          _eliminadoEnMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Categoria map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Categoria(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      idUsuario: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_usuario'],
      ),
      pendienteSincronizar: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pendiente_sincronizar'],
      ),
      actualizadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}actualizado_en'],
      ),
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      )!,
      tipo: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tipo'],
      )!,
      icono: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icono'],
      )!,
      moneda: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}moneda'],
      )!,
      montoPresupuesto: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}monto_presupuesto'],
      )!,
      idPadre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_padre'],
      ),
      creadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}creado_en'],
      )!,
      eliminadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}eliminado_en'],
      ),
    );
  }

  @override
  $CategoriasTable createAlias(String alias) {
    return $CategoriasTable(attachedDatabase, alias);
  }
}

class Categoria extends DataClass implements Insertable<Categoria> {
  final String id;
  final String? idUsuario;
  final int? pendienteSincronizar;
  final String? actualizadoEn;
  final String nombre;
  final int tipo;
  final String icono;
  final String moneda;
  final double montoPresupuesto;
  final String? idPadre;
  final String creadoEn;
  final String? eliminadoEn;
  const Categoria({
    required this.id,
    this.idUsuario,
    this.pendienteSincronizar,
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
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || idUsuario != null) {
      map['id_usuario'] = Variable<String>(idUsuario);
    }
    if (!nullToAbsent || pendienteSincronizar != null) {
      map['pendiente_sincronizar'] = Variable<int>(pendienteSincronizar);
    }
    if (!nullToAbsent || actualizadoEn != null) {
      map['actualizado_en'] = Variable<String>(actualizadoEn);
    }
    map['nombre'] = Variable<String>(nombre);
    map['tipo'] = Variable<int>(tipo);
    map['icono'] = Variable<String>(icono);
    map['moneda'] = Variable<String>(moneda);
    map['monto_presupuesto'] = Variable<double>(montoPresupuesto);
    if (!nullToAbsent || idPadre != null) {
      map['id_padre'] = Variable<String>(idPadre);
    }
    map['creado_en'] = Variable<String>(creadoEn);
    if (!nullToAbsent || eliminadoEn != null) {
      map['eliminado_en'] = Variable<String>(eliminadoEn);
    }
    return map;
  }

  CategoriasCompanion toCompanion(bool nullToAbsent) {
    return CategoriasCompanion(
      id: Value(id),
      idUsuario: idUsuario == null && nullToAbsent
          ? const Value.absent()
          : Value(idUsuario),
      pendienteSincronizar: pendienteSincronizar == null && nullToAbsent
          ? const Value.absent()
          : Value(pendienteSincronizar),
      actualizadoEn: actualizadoEn == null && nullToAbsent
          ? const Value.absent()
          : Value(actualizadoEn),
      nombre: Value(nombre),
      tipo: Value(tipo),
      icono: Value(icono),
      moneda: Value(moneda),
      montoPresupuesto: Value(montoPresupuesto),
      idPadre: idPadre == null && nullToAbsent
          ? const Value.absent()
          : Value(idPadre),
      creadoEn: Value(creadoEn),
      eliminadoEn: eliminadoEn == null && nullToAbsent
          ? const Value.absent()
          : Value(eliminadoEn),
    );
  }

  factory Categoria.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Categoria(
      id: serializer.fromJson<String>(json['id']),
      idUsuario: serializer.fromJson<String?>(json['idUsuario']),
      pendienteSincronizar: serializer.fromJson<int?>(
        json['pendienteSincronizar'],
      ),
      actualizadoEn: serializer.fromJson<String?>(json['actualizadoEn']),
      nombre: serializer.fromJson<String>(json['nombre']),
      tipo: serializer.fromJson<int>(json['tipo']),
      icono: serializer.fromJson<String>(json['icono']),
      moneda: serializer.fromJson<String>(json['moneda']),
      montoPresupuesto: serializer.fromJson<double>(json['montoPresupuesto']),
      idPadre: serializer.fromJson<String?>(json['idPadre']),
      creadoEn: serializer.fromJson<String>(json['creadoEn']),
      eliminadoEn: serializer.fromJson<String?>(json['eliminadoEn']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'idUsuario': serializer.toJson<String?>(idUsuario),
      'pendienteSincronizar': serializer.toJson<int?>(pendienteSincronizar),
      'actualizadoEn': serializer.toJson<String?>(actualizadoEn),
      'nombre': serializer.toJson<String>(nombre),
      'tipo': serializer.toJson<int>(tipo),
      'icono': serializer.toJson<String>(icono),
      'moneda': serializer.toJson<String>(moneda),
      'montoPresupuesto': serializer.toJson<double>(montoPresupuesto),
      'idPadre': serializer.toJson<String?>(idPadre),
      'creadoEn': serializer.toJson<String>(creadoEn),
      'eliminadoEn': serializer.toJson<String?>(eliminadoEn),
    };
  }

  Categoria copyWith({
    String? id,
    Value<String?> idUsuario = const Value.absent(),
    Value<int?> pendienteSincronizar = const Value.absent(),
    Value<String?> actualizadoEn = const Value.absent(),
    String? nombre,
    int? tipo,
    String? icono,
    String? moneda,
    double? montoPresupuesto,
    Value<String?> idPadre = const Value.absent(),
    String? creadoEn,
    Value<String?> eliminadoEn = const Value.absent(),
  }) => Categoria(
    id: id ?? this.id,
    idUsuario: idUsuario.present ? idUsuario.value : this.idUsuario,
    pendienteSincronizar: pendienteSincronizar.present
        ? pendienteSincronizar.value
        : this.pendienteSincronizar,
    actualizadoEn: actualizadoEn.present
        ? actualizadoEn.value
        : this.actualizadoEn,
    nombre: nombre ?? this.nombre,
    tipo: tipo ?? this.tipo,
    icono: icono ?? this.icono,
    moneda: moneda ?? this.moneda,
    montoPresupuesto: montoPresupuesto ?? this.montoPresupuesto,
    idPadre: idPadre.present ? idPadre.value : this.idPadre,
    creadoEn: creadoEn ?? this.creadoEn,
    eliminadoEn: eliminadoEn.present ? eliminadoEn.value : this.eliminadoEn,
  );
  Categoria copyWithCompanion(CategoriasCompanion data) {
    return Categoria(
      id: data.id.present ? data.id.value : this.id,
      idUsuario: data.idUsuario.present ? data.idUsuario.value : this.idUsuario,
      pendienteSincronizar: data.pendienteSincronizar.present
          ? data.pendienteSincronizar.value
          : this.pendienteSincronizar,
      actualizadoEn: data.actualizadoEn.present
          ? data.actualizadoEn.value
          : this.actualizadoEn,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      tipo: data.tipo.present ? data.tipo.value : this.tipo,
      icono: data.icono.present ? data.icono.value : this.icono,
      moneda: data.moneda.present ? data.moneda.value : this.moneda,
      montoPresupuesto: data.montoPresupuesto.present
          ? data.montoPresupuesto.value
          : this.montoPresupuesto,
      idPadre: data.idPadre.present ? data.idPadre.value : this.idPadre,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
      eliminadoEn: data.eliminadoEn.present
          ? data.eliminadoEn.value
          : this.eliminadoEn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Categoria(')
          ..write('id: $id, ')
          ..write('idUsuario: $idUsuario, ')
          ..write('pendienteSincronizar: $pendienteSincronizar, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('nombre: $nombre, ')
          ..write('tipo: $tipo, ')
          ..write('icono: $icono, ')
          ..write('moneda: $moneda, ')
          ..write('montoPresupuesto: $montoPresupuesto, ')
          ..write('idPadre: $idPadre, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('eliminadoEn: $eliminadoEn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    idUsuario,
    pendienteSincronizar,
    actualizadoEn,
    nombre,
    tipo,
    icono,
    moneda,
    montoPresupuesto,
    idPadre,
    creadoEn,
    eliminadoEn,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Categoria &&
          other.id == this.id &&
          other.idUsuario == this.idUsuario &&
          other.pendienteSincronizar == this.pendienteSincronizar &&
          other.actualizadoEn == this.actualizadoEn &&
          other.nombre == this.nombre &&
          other.tipo == this.tipo &&
          other.icono == this.icono &&
          other.moneda == this.moneda &&
          other.montoPresupuesto == this.montoPresupuesto &&
          other.idPadre == this.idPadre &&
          other.creadoEn == this.creadoEn &&
          other.eliminadoEn == this.eliminadoEn);
}

class CategoriasCompanion extends UpdateCompanion<Categoria> {
  final Value<String> id;
  final Value<String?> idUsuario;
  final Value<int?> pendienteSincronizar;
  final Value<String?> actualizadoEn;
  final Value<String> nombre;
  final Value<int> tipo;
  final Value<String> icono;
  final Value<String> moneda;
  final Value<double> montoPresupuesto;
  final Value<String?> idPadre;
  final Value<String> creadoEn;
  final Value<String?> eliminadoEn;
  final Value<int> rowid;
  const CategoriasCompanion({
    this.id = const Value.absent(),
    this.idUsuario = const Value.absent(),
    this.pendienteSincronizar = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.nombre = const Value.absent(),
    this.tipo = const Value.absent(),
    this.icono = const Value.absent(),
    this.moneda = const Value.absent(),
    this.montoPresupuesto = const Value.absent(),
    this.idPadre = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.eliminadoEn = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CategoriasCompanion.insert({
    required String id,
    this.idUsuario = const Value.absent(),
    this.pendienteSincronizar = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    required String nombre,
    required int tipo,
    required String icono,
    required String moneda,
    required double montoPresupuesto,
    this.idPadre = const Value.absent(),
    required String creadoEn,
    this.eliminadoEn = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       nombre = Value(nombre),
       tipo = Value(tipo),
       icono = Value(icono),
       moneda = Value(moneda),
       montoPresupuesto = Value(montoPresupuesto),
       creadoEn = Value(creadoEn);
  static Insertable<Categoria> custom({
    Expression<String>? id,
    Expression<String>? idUsuario,
    Expression<int>? pendienteSincronizar,
    Expression<String>? actualizadoEn,
    Expression<String>? nombre,
    Expression<int>? tipo,
    Expression<String>? icono,
    Expression<String>? moneda,
    Expression<double>? montoPresupuesto,
    Expression<String>? idPadre,
    Expression<String>? creadoEn,
    Expression<String>? eliminadoEn,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (idUsuario != null) 'id_usuario': idUsuario,
      if (pendienteSincronizar != null)
        'pendiente_sincronizar': pendienteSincronizar,
      if (actualizadoEn != null) 'actualizado_en': actualizadoEn,
      if (nombre != null) 'nombre': nombre,
      if (tipo != null) 'tipo': tipo,
      if (icono != null) 'icono': icono,
      if (moneda != null) 'moneda': moneda,
      if (montoPresupuesto != null) 'monto_presupuesto': montoPresupuesto,
      if (idPadre != null) 'id_padre': idPadre,
      if (creadoEn != null) 'creado_en': creadoEn,
      if (eliminadoEn != null) 'eliminado_en': eliminadoEn,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CategoriasCompanion copyWith({
    Value<String>? id,
    Value<String?>? idUsuario,
    Value<int?>? pendienteSincronizar,
    Value<String?>? actualizadoEn,
    Value<String>? nombre,
    Value<int>? tipo,
    Value<String>? icono,
    Value<String>? moneda,
    Value<double>? montoPresupuesto,
    Value<String?>? idPadre,
    Value<String>? creadoEn,
    Value<String?>? eliminadoEn,
    Value<int>? rowid,
  }) {
    return CategoriasCompanion(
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
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (idUsuario.present) {
      map['id_usuario'] = Variable<String>(idUsuario.value);
    }
    if (pendienteSincronizar.present) {
      map['pendiente_sincronizar'] = Variable<int>(pendienteSincronizar.value);
    }
    if (actualizadoEn.present) {
      map['actualizado_en'] = Variable<String>(actualizadoEn.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (tipo.present) {
      map['tipo'] = Variable<int>(tipo.value);
    }
    if (icono.present) {
      map['icono'] = Variable<String>(icono.value);
    }
    if (moneda.present) {
      map['moneda'] = Variable<String>(moneda.value);
    }
    if (montoPresupuesto.present) {
      map['monto_presupuesto'] = Variable<double>(montoPresupuesto.value);
    }
    if (idPadre.present) {
      map['id_padre'] = Variable<String>(idPadre.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<String>(creadoEn.value);
    }
    if (eliminadoEn.present) {
      map['eliminado_en'] = Variable<String>(eliminadoEn.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CategoriasCompanion(')
          ..write('id: $id, ')
          ..write('idUsuario: $idUsuario, ')
          ..write('pendienteSincronizar: $pendienteSincronizar, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('nombre: $nombre, ')
          ..write('tipo: $tipo, ')
          ..write('icono: $icono, ')
          ..write('moneda: $moneda, ')
          ..write('montoPresupuesto: $montoPresupuesto, ')
          ..write('idPadre: $idPadre, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('eliminadoEn: $eliminadoEn, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TransaccionesTable extends Transacciones
    with TableInfo<$TransaccionesTable, Transaccione> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TransaccionesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idUsuarioMeta = const VerificationMeta(
    'idUsuario',
  );
  @override
  late final GeneratedColumn<String> idUsuario = GeneratedColumn<String>(
    'id_usuario',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pendienteSincronizarMeta =
      const VerificationMeta('pendienteSincronizar');
  @override
  late final GeneratedColumn<int> pendienteSincronizar = GeneratedColumn<int>(
    'pendiente_sincronizar',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _actualizadoEnMeta = const VerificationMeta(
    'actualizadoEn',
  );
  @override
  late final GeneratedColumn<String> actualizadoEn = GeneratedColumn<String>(
    'actualizado_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tipoMeta = const VerificationMeta('tipo');
  @override
  late final GeneratedColumn<int> tipo = GeneratedColumn<int>(
    'tipo',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _montoMeta = const VerificationMeta('monto');
  @override
  late final GeneratedColumn<double> monto = GeneratedColumn<double>(
    'monto',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _monedaMeta = const VerificationMeta('moneda');
  @override
  late final GeneratedColumn<String> moneda = GeneratedColumn<String>(
    'moneda',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descripcionMeta = const VerificationMeta(
    'descripcion',
  );
  @override
  late final GeneratedColumn<String> descripcion = GeneratedColumn<String>(
    'descripcion',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fechaMeta = const VerificationMeta('fecha');
  @override
  late final GeneratedColumn<String> fecha = GeneratedColumn<String>(
    'fecha',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _estadoMeta = const VerificationMeta('estado');
  @override
  late final GeneratedColumn<int> estado = GeneratedColumn<int>(
    'estado',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idCuentaOrigenMeta = const VerificationMeta(
    'idCuentaOrigen',
  );
  @override
  late final GeneratedColumn<String> idCuentaOrigen = GeneratedColumn<String>(
    'id_cuenta_origen',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _idCuentaDestinoMeta = const VerificationMeta(
    'idCuentaDestino',
  );
  @override
  late final GeneratedColumn<String> idCuentaDestino = GeneratedColumn<String>(
    'id_cuenta_destino',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _idTarjetaMeta = const VerificationMeta(
    'idTarjeta',
  );
  @override
  late final GeneratedColumn<String> idTarjeta = GeneratedColumn<String>(
    'id_tarjeta',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _idCategoriaMeta = const VerificationMeta(
    'idCategoria',
  );
  @override
  late final GeneratedColumn<String> idCategoria = GeneratedColumn<String>(
    'id_categoria',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _creadoEnMeta = const VerificationMeta(
    'creadoEn',
  );
  @override
  late final GeneratedColumn<String> creadoEn = GeneratedColumn<String>(
    'creado_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _detallesJsonMeta = const VerificationMeta(
    'detallesJson',
  );
  @override
  late final GeneratedColumn<String> detallesJson = GeneratedColumn<String>(
    'detalles_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _colaboradoresJsonMeta = const VerificationMeta(
    'colaboradoresJson',
  );
  @override
  late final GeneratedColumn<String> colaboradoresJson =
      GeneratedColumn<String>(
        'colaboradores_json',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _esCompraCuotasMeta = const VerificationMeta(
    'esCompraCuotas',
  );
  @override
  late final GeneratedColumn<bool> esCompraCuotas = GeneratedColumn<bool>(
    'es_compra_cuotas',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("es_compra_cuotas" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _configCuotasJsonMeta = const VerificationMeta(
    'configCuotasJson',
  );
  @override
  late final GeneratedColumn<String> configCuotasJson = GeneratedColumn<String>(
    'config_cuotas_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _idDeudaAsociadaMeta = const VerificationMeta(
    'idDeudaAsociada',
  );
  @override
  late final GeneratedColumn<String> idDeudaAsociada = GeneratedColumn<String>(
    'id_deuda_asociada',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _comprobanteUrlMeta = const VerificationMeta(
    'comprobanteUrl',
  );
  @override
  late final GeneratedColumn<String> comprobanteUrl = GeneratedColumn<String>(
    'comprobante_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pendienteSubidaImagenMeta =
      const VerificationMeta('pendienteSubidaImagen');
  @override
  late final GeneratedColumn<bool> pendienteSubidaImagen =
      GeneratedColumn<bool>(
        'pendiente_subida_imagen',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("pendiente_subida_imagen" IN (0, 1))',
        ),
        defaultValue: const Constant(false),
      );
  static const VerificationMeta _ubicacionMeta = const VerificationMeta(
    'ubicacion',
  );
  @override
  late final GeneratedColumn<String> ubicacion = GeneratedColumn<String>(
    'ubicacion',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _etiquetasMeta = const VerificationMeta(
    'etiquetas',
  );
  @override
  late final GeneratedColumn<String> etiquetas = GeneratedColumn<String>(
    'etiquetas',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tipoCambioAplicadoMeta =
      const VerificationMeta('tipoCambioAplicado');
  @override
  late final GeneratedColumn<double> tipoCambioAplicado =
      GeneratedColumn<double>(
        'tipo_cambio_aplicado',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _feeTransferenciaMeta = const VerificationMeta(
    'feeTransferencia',
  );
  @override
  late final GeneratedColumn<double> feeTransferencia = GeneratedColumn<double>(
    'fee_transferencia',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _conciliadaMeta = const VerificationMeta(
    'conciliada',
  );
  @override
  late final GeneratedColumn<bool> conciliada = GeneratedColumn<bool>(
    'conciliada',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("conciliada" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _idTransaccionRedMeta = const VerificationMeta(
    'idTransaccionRed',
  );
  @override
  late final GeneratedColumn<String> idTransaccionRed = GeneratedColumn<String>(
    'id_transaccion_red',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _eliminadoEnMeta = const VerificationMeta(
    'eliminadoEn',
  );
  @override
  late final GeneratedColumn<String> eliminadoEn = GeneratedColumn<String>(
    'eliminado_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    idUsuario,
    pendienteSincronizar,
    actualizadoEn,
    tipo,
    monto,
    moneda,
    descripcion,
    fecha,
    estado,
    idCuentaOrigen,
    idCuentaDestino,
    idTarjeta,
    idCategoria,
    creadoEn,
    detallesJson,
    colaboradoresJson,
    esCompraCuotas,
    configCuotasJson,
    idDeudaAsociada,
    comprobanteUrl,
    pendienteSubidaImagen,
    ubicacion,
    etiquetas,
    tipoCambioAplicado,
    feeTransferencia,
    conciliada,
    idTransaccionRed,
    eliminadoEn,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'transacciones';
  @override
  VerificationContext validateIntegrity(
    Insertable<Transaccione> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('id_usuario')) {
      context.handle(
        _idUsuarioMeta,
        idUsuario.isAcceptableOrUnknown(data['id_usuario']!, _idUsuarioMeta),
      );
    }
    if (data.containsKey('pendiente_sincronizar')) {
      context.handle(
        _pendienteSincronizarMeta,
        pendienteSincronizar.isAcceptableOrUnknown(
          data['pendiente_sincronizar']!,
          _pendienteSincronizarMeta,
        ),
      );
    }
    if (data.containsKey('actualizado_en')) {
      context.handle(
        _actualizadoEnMeta,
        actualizadoEn.isAcceptableOrUnknown(
          data['actualizado_en']!,
          _actualizadoEnMeta,
        ),
      );
    }
    if (data.containsKey('tipo')) {
      context.handle(
        _tipoMeta,
        tipo.isAcceptableOrUnknown(data['tipo']!, _tipoMeta),
      );
    } else if (isInserting) {
      context.missing(_tipoMeta);
    }
    if (data.containsKey('monto')) {
      context.handle(
        _montoMeta,
        monto.isAcceptableOrUnknown(data['monto']!, _montoMeta),
      );
    } else if (isInserting) {
      context.missing(_montoMeta);
    }
    if (data.containsKey('moneda')) {
      context.handle(
        _monedaMeta,
        moneda.isAcceptableOrUnknown(data['moneda']!, _monedaMeta),
      );
    } else if (isInserting) {
      context.missing(_monedaMeta);
    }
    if (data.containsKey('descripcion')) {
      context.handle(
        _descripcionMeta,
        descripcion.isAcceptableOrUnknown(
          data['descripcion']!,
          _descripcionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descripcionMeta);
    }
    if (data.containsKey('fecha')) {
      context.handle(
        _fechaMeta,
        fecha.isAcceptableOrUnknown(data['fecha']!, _fechaMeta),
      );
    } else if (isInserting) {
      context.missing(_fechaMeta);
    }
    if (data.containsKey('estado')) {
      context.handle(
        _estadoMeta,
        estado.isAcceptableOrUnknown(data['estado']!, _estadoMeta),
      );
    } else if (isInserting) {
      context.missing(_estadoMeta);
    }
    if (data.containsKey('id_cuenta_origen')) {
      context.handle(
        _idCuentaOrigenMeta,
        idCuentaOrigen.isAcceptableOrUnknown(
          data['id_cuenta_origen']!,
          _idCuentaOrigenMeta,
        ),
      );
    }
    if (data.containsKey('id_cuenta_destino')) {
      context.handle(
        _idCuentaDestinoMeta,
        idCuentaDestino.isAcceptableOrUnknown(
          data['id_cuenta_destino']!,
          _idCuentaDestinoMeta,
        ),
      );
    }
    if (data.containsKey('id_tarjeta')) {
      context.handle(
        _idTarjetaMeta,
        idTarjeta.isAcceptableOrUnknown(data['id_tarjeta']!, _idTarjetaMeta),
      );
    }
    if (data.containsKey('id_categoria')) {
      context.handle(
        _idCategoriaMeta,
        idCategoria.isAcceptableOrUnknown(
          data['id_categoria']!,
          _idCategoriaMeta,
        ),
      );
    }
    if (data.containsKey('creado_en')) {
      context.handle(
        _creadoEnMeta,
        creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta),
      );
    }
    if (data.containsKey('detalles_json')) {
      context.handle(
        _detallesJsonMeta,
        detallesJson.isAcceptableOrUnknown(
          data['detalles_json']!,
          _detallesJsonMeta,
        ),
      );
    }
    if (data.containsKey('colaboradores_json')) {
      context.handle(
        _colaboradoresJsonMeta,
        colaboradoresJson.isAcceptableOrUnknown(
          data['colaboradores_json']!,
          _colaboradoresJsonMeta,
        ),
      );
    }
    if (data.containsKey('es_compra_cuotas')) {
      context.handle(
        _esCompraCuotasMeta,
        esCompraCuotas.isAcceptableOrUnknown(
          data['es_compra_cuotas']!,
          _esCompraCuotasMeta,
        ),
      );
    }
    if (data.containsKey('config_cuotas_json')) {
      context.handle(
        _configCuotasJsonMeta,
        configCuotasJson.isAcceptableOrUnknown(
          data['config_cuotas_json']!,
          _configCuotasJsonMeta,
        ),
      );
    }
    if (data.containsKey('id_deuda_asociada')) {
      context.handle(
        _idDeudaAsociadaMeta,
        idDeudaAsociada.isAcceptableOrUnknown(
          data['id_deuda_asociada']!,
          _idDeudaAsociadaMeta,
        ),
      );
    }
    if (data.containsKey('comprobante_url')) {
      context.handle(
        _comprobanteUrlMeta,
        comprobanteUrl.isAcceptableOrUnknown(
          data['comprobante_url']!,
          _comprobanteUrlMeta,
        ),
      );
    }
    if (data.containsKey('pendiente_subida_imagen')) {
      context.handle(
        _pendienteSubidaImagenMeta,
        pendienteSubidaImagen.isAcceptableOrUnknown(
          data['pendiente_subida_imagen']!,
          _pendienteSubidaImagenMeta,
        ),
      );
    }
    if (data.containsKey('ubicacion')) {
      context.handle(
        _ubicacionMeta,
        ubicacion.isAcceptableOrUnknown(data['ubicacion']!, _ubicacionMeta),
      );
    }
    if (data.containsKey('etiquetas')) {
      context.handle(
        _etiquetasMeta,
        etiquetas.isAcceptableOrUnknown(data['etiquetas']!, _etiquetasMeta),
      );
    }
    if (data.containsKey('tipo_cambio_aplicado')) {
      context.handle(
        _tipoCambioAplicadoMeta,
        tipoCambioAplicado.isAcceptableOrUnknown(
          data['tipo_cambio_aplicado']!,
          _tipoCambioAplicadoMeta,
        ),
      );
    }
    if (data.containsKey('fee_transferencia')) {
      context.handle(
        _feeTransferenciaMeta,
        feeTransferencia.isAcceptableOrUnknown(
          data['fee_transferencia']!,
          _feeTransferenciaMeta,
        ),
      );
    }
    if (data.containsKey('conciliada')) {
      context.handle(
        _conciliadaMeta,
        conciliada.isAcceptableOrUnknown(data['conciliada']!, _conciliadaMeta),
      );
    }
    if (data.containsKey('id_transaccion_red')) {
      context.handle(
        _idTransaccionRedMeta,
        idTransaccionRed.isAcceptableOrUnknown(
          data['id_transaccion_red']!,
          _idTransaccionRedMeta,
        ),
      );
    }
    if (data.containsKey('eliminado_en')) {
      context.handle(
        _eliminadoEnMeta,
        eliminadoEn.isAcceptableOrUnknown(
          data['eliminado_en']!,
          _eliminadoEnMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Transaccione map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Transaccione(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      idUsuario: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_usuario'],
      ),
      pendienteSincronizar: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pendiente_sincronizar'],
      ),
      actualizadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}actualizado_en'],
      ),
      tipo: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tipo'],
      )!,
      monto: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}monto'],
      )!,
      moneda: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}moneda'],
      )!,
      descripcion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}descripcion'],
      )!,
      fecha: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fecha'],
      )!,
      estado: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}estado'],
      )!,
      idCuentaOrigen: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_cuenta_origen'],
      ),
      idCuentaDestino: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_cuenta_destino'],
      ),
      idTarjeta: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_tarjeta'],
      ),
      idCategoria: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_categoria'],
      ),
      creadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}creado_en'],
      ),
      detallesJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}detalles_json'],
      ),
      colaboradoresJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}colaboradores_json'],
      ),
      esCompraCuotas: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}es_compra_cuotas'],
      )!,
      configCuotasJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}config_cuotas_json'],
      ),
      idDeudaAsociada: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_deuda_asociada'],
      ),
      comprobanteUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}comprobante_url'],
      ),
      pendienteSubidaImagen: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}pendiente_subida_imagen'],
      )!,
      ubicacion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ubicacion'],
      ),
      etiquetas: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}etiquetas'],
      ),
      tipoCambioAplicado: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}tipo_cambio_aplicado'],
      ),
      feeTransferencia: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}fee_transferencia'],
      ),
      conciliada: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}conciliada'],
      )!,
      idTransaccionRed: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_transaccion_red'],
      ),
      eliminadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}eliminado_en'],
      ),
    );
  }

  @override
  $TransaccionesTable createAlias(String alias) {
    return $TransaccionesTable(attachedDatabase, alias);
  }
}

class Transaccione extends DataClass implements Insertable<Transaccione> {
  final String id;
  final String? idUsuario;
  final int? pendienteSincronizar;
  final String? actualizadoEn;
  final int tipo;
  final double monto;
  final String moneda;
  final String descripcion;
  final String fecha;
  final int estado;
  final String? idCuentaOrigen;
  final String? idCuentaDestino;
  final String? idTarjeta;
  final String? idCategoria;
  final String? creadoEn;
  final String? detallesJson;
  final String? colaboradoresJson;
  final bool esCompraCuotas;
  final String? configCuotasJson;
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
  const Transaccione({
    required this.id,
    this.idUsuario,
    this.pendienteSincronizar,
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
    this.detallesJson,
    this.colaboradoresJson,
    required this.esCompraCuotas,
    this.configCuotasJson,
    this.idDeudaAsociada,
    this.comprobanteUrl,
    required this.pendienteSubidaImagen,
    this.ubicacion,
    this.etiquetas,
    this.tipoCambioAplicado,
    this.feeTransferencia,
    required this.conciliada,
    this.idTransaccionRed,
    this.eliminadoEn,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || idUsuario != null) {
      map['id_usuario'] = Variable<String>(idUsuario);
    }
    if (!nullToAbsent || pendienteSincronizar != null) {
      map['pendiente_sincronizar'] = Variable<int>(pendienteSincronizar);
    }
    if (!nullToAbsent || actualizadoEn != null) {
      map['actualizado_en'] = Variable<String>(actualizadoEn);
    }
    map['tipo'] = Variable<int>(tipo);
    map['monto'] = Variable<double>(monto);
    map['moneda'] = Variable<String>(moneda);
    map['descripcion'] = Variable<String>(descripcion);
    map['fecha'] = Variable<String>(fecha);
    map['estado'] = Variable<int>(estado);
    if (!nullToAbsent || idCuentaOrigen != null) {
      map['id_cuenta_origen'] = Variable<String>(idCuentaOrigen);
    }
    if (!nullToAbsent || idCuentaDestino != null) {
      map['id_cuenta_destino'] = Variable<String>(idCuentaDestino);
    }
    if (!nullToAbsent || idTarjeta != null) {
      map['id_tarjeta'] = Variable<String>(idTarjeta);
    }
    if (!nullToAbsent || idCategoria != null) {
      map['id_categoria'] = Variable<String>(idCategoria);
    }
    if (!nullToAbsent || creadoEn != null) {
      map['creado_en'] = Variable<String>(creadoEn);
    }
    if (!nullToAbsent || detallesJson != null) {
      map['detalles_json'] = Variable<String>(detallesJson);
    }
    if (!nullToAbsent || colaboradoresJson != null) {
      map['colaboradores_json'] = Variable<String>(colaboradoresJson);
    }
    map['es_compra_cuotas'] = Variable<bool>(esCompraCuotas);
    if (!nullToAbsent || configCuotasJson != null) {
      map['config_cuotas_json'] = Variable<String>(configCuotasJson);
    }
    if (!nullToAbsent || idDeudaAsociada != null) {
      map['id_deuda_asociada'] = Variable<String>(idDeudaAsociada);
    }
    if (!nullToAbsent || comprobanteUrl != null) {
      map['comprobante_url'] = Variable<String>(comprobanteUrl);
    }
    map['pendiente_subida_imagen'] = Variable<bool>(pendienteSubidaImagen);
    if (!nullToAbsent || ubicacion != null) {
      map['ubicacion'] = Variable<String>(ubicacion);
    }
    if (!nullToAbsent || etiquetas != null) {
      map['etiquetas'] = Variable<String>(etiquetas);
    }
    if (!nullToAbsent || tipoCambioAplicado != null) {
      map['tipo_cambio_aplicado'] = Variable<double>(tipoCambioAplicado);
    }
    if (!nullToAbsent || feeTransferencia != null) {
      map['fee_transferencia'] = Variable<double>(feeTransferencia);
    }
    map['conciliada'] = Variable<bool>(conciliada);
    if (!nullToAbsent || idTransaccionRed != null) {
      map['id_transaccion_red'] = Variable<String>(idTransaccionRed);
    }
    if (!nullToAbsent || eliminadoEn != null) {
      map['eliminado_en'] = Variable<String>(eliminadoEn);
    }
    return map;
  }

  TransaccionesCompanion toCompanion(bool nullToAbsent) {
    return TransaccionesCompanion(
      id: Value(id),
      idUsuario: idUsuario == null && nullToAbsent
          ? const Value.absent()
          : Value(idUsuario),
      pendienteSincronizar: pendienteSincronizar == null && nullToAbsent
          ? const Value.absent()
          : Value(pendienteSincronizar),
      actualizadoEn: actualizadoEn == null && nullToAbsent
          ? const Value.absent()
          : Value(actualizadoEn),
      tipo: Value(tipo),
      monto: Value(monto),
      moneda: Value(moneda),
      descripcion: Value(descripcion),
      fecha: Value(fecha),
      estado: Value(estado),
      idCuentaOrigen: idCuentaOrigen == null && nullToAbsent
          ? const Value.absent()
          : Value(idCuentaOrigen),
      idCuentaDestino: idCuentaDestino == null && nullToAbsent
          ? const Value.absent()
          : Value(idCuentaDestino),
      idTarjeta: idTarjeta == null && nullToAbsent
          ? const Value.absent()
          : Value(idTarjeta),
      idCategoria: idCategoria == null && nullToAbsent
          ? const Value.absent()
          : Value(idCategoria),
      creadoEn: creadoEn == null && nullToAbsent
          ? const Value.absent()
          : Value(creadoEn),
      detallesJson: detallesJson == null && nullToAbsent
          ? const Value.absent()
          : Value(detallesJson),
      colaboradoresJson: colaboradoresJson == null && nullToAbsent
          ? const Value.absent()
          : Value(colaboradoresJson),
      esCompraCuotas: Value(esCompraCuotas),
      configCuotasJson: configCuotasJson == null && nullToAbsent
          ? const Value.absent()
          : Value(configCuotasJson),
      idDeudaAsociada: idDeudaAsociada == null && nullToAbsent
          ? const Value.absent()
          : Value(idDeudaAsociada),
      comprobanteUrl: comprobanteUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(comprobanteUrl),
      pendienteSubidaImagen: Value(pendienteSubidaImagen),
      ubicacion: ubicacion == null && nullToAbsent
          ? const Value.absent()
          : Value(ubicacion),
      etiquetas: etiquetas == null && nullToAbsent
          ? const Value.absent()
          : Value(etiquetas),
      tipoCambioAplicado: tipoCambioAplicado == null && nullToAbsent
          ? const Value.absent()
          : Value(tipoCambioAplicado),
      feeTransferencia: feeTransferencia == null && nullToAbsent
          ? const Value.absent()
          : Value(feeTransferencia),
      conciliada: Value(conciliada),
      idTransaccionRed: idTransaccionRed == null && nullToAbsent
          ? const Value.absent()
          : Value(idTransaccionRed),
      eliminadoEn: eliminadoEn == null && nullToAbsent
          ? const Value.absent()
          : Value(eliminadoEn),
    );
  }

  factory Transaccione.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Transaccione(
      id: serializer.fromJson<String>(json['id']),
      idUsuario: serializer.fromJson<String?>(json['idUsuario']),
      pendienteSincronizar: serializer.fromJson<int?>(
        json['pendienteSincronizar'],
      ),
      actualizadoEn: serializer.fromJson<String?>(json['actualizadoEn']),
      tipo: serializer.fromJson<int>(json['tipo']),
      monto: serializer.fromJson<double>(json['monto']),
      moneda: serializer.fromJson<String>(json['moneda']),
      descripcion: serializer.fromJson<String>(json['descripcion']),
      fecha: serializer.fromJson<String>(json['fecha']),
      estado: serializer.fromJson<int>(json['estado']),
      idCuentaOrigen: serializer.fromJson<String?>(json['idCuentaOrigen']),
      idCuentaDestino: serializer.fromJson<String?>(json['idCuentaDestino']),
      idTarjeta: serializer.fromJson<String?>(json['idTarjeta']),
      idCategoria: serializer.fromJson<String?>(json['idCategoria']),
      creadoEn: serializer.fromJson<String?>(json['creadoEn']),
      detallesJson: serializer.fromJson<String?>(json['detallesJson']),
      colaboradoresJson: serializer.fromJson<String?>(
        json['colaboradoresJson'],
      ),
      esCompraCuotas: serializer.fromJson<bool>(json['esCompraCuotas']),
      configCuotasJson: serializer.fromJson<String?>(json['configCuotasJson']),
      idDeudaAsociada: serializer.fromJson<String?>(json['idDeudaAsociada']),
      comprobanteUrl: serializer.fromJson<String?>(json['comprobanteUrl']),
      pendienteSubidaImagen: serializer.fromJson<bool>(
        json['pendienteSubidaImagen'],
      ),
      ubicacion: serializer.fromJson<String?>(json['ubicacion']),
      etiquetas: serializer.fromJson<String?>(json['etiquetas']),
      tipoCambioAplicado: serializer.fromJson<double?>(
        json['tipoCambioAplicado'],
      ),
      feeTransferencia: serializer.fromJson<double?>(json['feeTransferencia']),
      conciliada: serializer.fromJson<bool>(json['conciliada']),
      idTransaccionRed: serializer.fromJson<String?>(json['idTransaccionRed']),
      eliminadoEn: serializer.fromJson<String?>(json['eliminadoEn']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'idUsuario': serializer.toJson<String?>(idUsuario),
      'pendienteSincronizar': serializer.toJson<int?>(pendienteSincronizar),
      'actualizadoEn': serializer.toJson<String?>(actualizadoEn),
      'tipo': serializer.toJson<int>(tipo),
      'monto': serializer.toJson<double>(monto),
      'moneda': serializer.toJson<String>(moneda),
      'descripcion': serializer.toJson<String>(descripcion),
      'fecha': serializer.toJson<String>(fecha),
      'estado': serializer.toJson<int>(estado),
      'idCuentaOrigen': serializer.toJson<String?>(idCuentaOrigen),
      'idCuentaDestino': serializer.toJson<String?>(idCuentaDestino),
      'idTarjeta': serializer.toJson<String?>(idTarjeta),
      'idCategoria': serializer.toJson<String?>(idCategoria),
      'creadoEn': serializer.toJson<String?>(creadoEn),
      'detallesJson': serializer.toJson<String?>(detallesJson),
      'colaboradoresJson': serializer.toJson<String?>(colaboradoresJson),
      'esCompraCuotas': serializer.toJson<bool>(esCompraCuotas),
      'configCuotasJson': serializer.toJson<String?>(configCuotasJson),
      'idDeudaAsociada': serializer.toJson<String?>(idDeudaAsociada),
      'comprobanteUrl': serializer.toJson<String?>(comprobanteUrl),
      'pendienteSubidaImagen': serializer.toJson<bool>(pendienteSubidaImagen),
      'ubicacion': serializer.toJson<String?>(ubicacion),
      'etiquetas': serializer.toJson<String?>(etiquetas),
      'tipoCambioAplicado': serializer.toJson<double?>(tipoCambioAplicado),
      'feeTransferencia': serializer.toJson<double?>(feeTransferencia),
      'conciliada': serializer.toJson<bool>(conciliada),
      'idTransaccionRed': serializer.toJson<String?>(idTransaccionRed),
      'eliminadoEn': serializer.toJson<String?>(eliminadoEn),
    };
  }

  Transaccione copyWith({
    String? id,
    Value<String?> idUsuario = const Value.absent(),
    Value<int?> pendienteSincronizar = const Value.absent(),
    Value<String?> actualizadoEn = const Value.absent(),
    int? tipo,
    double? monto,
    String? moneda,
    String? descripcion,
    String? fecha,
    int? estado,
    Value<String?> idCuentaOrigen = const Value.absent(),
    Value<String?> idCuentaDestino = const Value.absent(),
    Value<String?> idTarjeta = const Value.absent(),
    Value<String?> idCategoria = const Value.absent(),
    Value<String?> creadoEn = const Value.absent(),
    Value<String?> detallesJson = const Value.absent(),
    Value<String?> colaboradoresJson = const Value.absent(),
    bool? esCompraCuotas,
    Value<String?> configCuotasJson = const Value.absent(),
    Value<String?> idDeudaAsociada = const Value.absent(),
    Value<String?> comprobanteUrl = const Value.absent(),
    bool? pendienteSubidaImagen,
    Value<String?> ubicacion = const Value.absent(),
    Value<String?> etiquetas = const Value.absent(),
    Value<double?> tipoCambioAplicado = const Value.absent(),
    Value<double?> feeTransferencia = const Value.absent(),
    bool? conciliada,
    Value<String?> idTransaccionRed = const Value.absent(),
    Value<String?> eliminadoEn = const Value.absent(),
  }) => Transaccione(
    id: id ?? this.id,
    idUsuario: idUsuario.present ? idUsuario.value : this.idUsuario,
    pendienteSincronizar: pendienteSincronizar.present
        ? pendienteSincronizar.value
        : this.pendienteSincronizar,
    actualizadoEn: actualizadoEn.present
        ? actualizadoEn.value
        : this.actualizadoEn,
    tipo: tipo ?? this.tipo,
    monto: monto ?? this.monto,
    moneda: moneda ?? this.moneda,
    descripcion: descripcion ?? this.descripcion,
    fecha: fecha ?? this.fecha,
    estado: estado ?? this.estado,
    idCuentaOrigen: idCuentaOrigen.present
        ? idCuentaOrigen.value
        : this.idCuentaOrigen,
    idCuentaDestino: idCuentaDestino.present
        ? idCuentaDestino.value
        : this.idCuentaDestino,
    idTarjeta: idTarjeta.present ? idTarjeta.value : this.idTarjeta,
    idCategoria: idCategoria.present ? idCategoria.value : this.idCategoria,
    creadoEn: creadoEn.present ? creadoEn.value : this.creadoEn,
    detallesJson: detallesJson.present ? detallesJson.value : this.detallesJson,
    colaboradoresJson: colaboradoresJson.present
        ? colaboradoresJson.value
        : this.colaboradoresJson,
    esCompraCuotas: esCompraCuotas ?? this.esCompraCuotas,
    configCuotasJson: configCuotasJson.present
        ? configCuotasJson.value
        : this.configCuotasJson,
    idDeudaAsociada: idDeudaAsociada.present
        ? idDeudaAsociada.value
        : this.idDeudaAsociada,
    comprobanteUrl: comprobanteUrl.present
        ? comprobanteUrl.value
        : this.comprobanteUrl,
    pendienteSubidaImagen: pendienteSubidaImagen ?? this.pendienteSubidaImagen,
    ubicacion: ubicacion.present ? ubicacion.value : this.ubicacion,
    etiquetas: etiquetas.present ? etiquetas.value : this.etiquetas,
    tipoCambioAplicado: tipoCambioAplicado.present
        ? tipoCambioAplicado.value
        : this.tipoCambioAplicado,
    feeTransferencia: feeTransferencia.present
        ? feeTransferencia.value
        : this.feeTransferencia,
    conciliada: conciliada ?? this.conciliada,
    idTransaccionRed: idTransaccionRed.present
        ? idTransaccionRed.value
        : this.idTransaccionRed,
    eliminadoEn: eliminadoEn.present ? eliminadoEn.value : this.eliminadoEn,
  );
  Transaccione copyWithCompanion(TransaccionesCompanion data) {
    return Transaccione(
      id: data.id.present ? data.id.value : this.id,
      idUsuario: data.idUsuario.present ? data.idUsuario.value : this.idUsuario,
      pendienteSincronizar: data.pendienteSincronizar.present
          ? data.pendienteSincronizar.value
          : this.pendienteSincronizar,
      actualizadoEn: data.actualizadoEn.present
          ? data.actualizadoEn.value
          : this.actualizadoEn,
      tipo: data.tipo.present ? data.tipo.value : this.tipo,
      monto: data.monto.present ? data.monto.value : this.monto,
      moneda: data.moneda.present ? data.moneda.value : this.moneda,
      descripcion: data.descripcion.present
          ? data.descripcion.value
          : this.descripcion,
      fecha: data.fecha.present ? data.fecha.value : this.fecha,
      estado: data.estado.present ? data.estado.value : this.estado,
      idCuentaOrigen: data.idCuentaOrigen.present
          ? data.idCuentaOrigen.value
          : this.idCuentaOrigen,
      idCuentaDestino: data.idCuentaDestino.present
          ? data.idCuentaDestino.value
          : this.idCuentaDestino,
      idTarjeta: data.idTarjeta.present ? data.idTarjeta.value : this.idTarjeta,
      idCategoria: data.idCategoria.present
          ? data.idCategoria.value
          : this.idCategoria,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
      detallesJson: data.detallesJson.present
          ? data.detallesJson.value
          : this.detallesJson,
      colaboradoresJson: data.colaboradoresJson.present
          ? data.colaboradoresJson.value
          : this.colaboradoresJson,
      esCompraCuotas: data.esCompraCuotas.present
          ? data.esCompraCuotas.value
          : this.esCompraCuotas,
      configCuotasJson: data.configCuotasJson.present
          ? data.configCuotasJson.value
          : this.configCuotasJson,
      idDeudaAsociada: data.idDeudaAsociada.present
          ? data.idDeudaAsociada.value
          : this.idDeudaAsociada,
      comprobanteUrl: data.comprobanteUrl.present
          ? data.comprobanteUrl.value
          : this.comprobanteUrl,
      pendienteSubidaImagen: data.pendienteSubidaImagen.present
          ? data.pendienteSubidaImagen.value
          : this.pendienteSubidaImagen,
      ubicacion: data.ubicacion.present ? data.ubicacion.value : this.ubicacion,
      etiquetas: data.etiquetas.present ? data.etiquetas.value : this.etiquetas,
      tipoCambioAplicado: data.tipoCambioAplicado.present
          ? data.tipoCambioAplicado.value
          : this.tipoCambioAplicado,
      feeTransferencia: data.feeTransferencia.present
          ? data.feeTransferencia.value
          : this.feeTransferencia,
      conciliada: data.conciliada.present
          ? data.conciliada.value
          : this.conciliada,
      idTransaccionRed: data.idTransaccionRed.present
          ? data.idTransaccionRed.value
          : this.idTransaccionRed,
      eliminadoEn: data.eliminadoEn.present
          ? data.eliminadoEn.value
          : this.eliminadoEn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Transaccione(')
          ..write('id: $id, ')
          ..write('idUsuario: $idUsuario, ')
          ..write('pendienteSincronizar: $pendienteSincronizar, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('tipo: $tipo, ')
          ..write('monto: $monto, ')
          ..write('moneda: $moneda, ')
          ..write('descripcion: $descripcion, ')
          ..write('fecha: $fecha, ')
          ..write('estado: $estado, ')
          ..write('idCuentaOrigen: $idCuentaOrigen, ')
          ..write('idCuentaDestino: $idCuentaDestino, ')
          ..write('idTarjeta: $idTarjeta, ')
          ..write('idCategoria: $idCategoria, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('detallesJson: $detallesJson, ')
          ..write('colaboradoresJson: $colaboradoresJson, ')
          ..write('esCompraCuotas: $esCompraCuotas, ')
          ..write('configCuotasJson: $configCuotasJson, ')
          ..write('idDeudaAsociada: $idDeudaAsociada, ')
          ..write('comprobanteUrl: $comprobanteUrl, ')
          ..write('pendienteSubidaImagen: $pendienteSubidaImagen, ')
          ..write('ubicacion: $ubicacion, ')
          ..write('etiquetas: $etiquetas, ')
          ..write('tipoCambioAplicado: $tipoCambioAplicado, ')
          ..write('feeTransferencia: $feeTransferencia, ')
          ..write('conciliada: $conciliada, ')
          ..write('idTransaccionRed: $idTransaccionRed, ')
          ..write('eliminadoEn: $eliminadoEn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    idUsuario,
    pendienteSincronizar,
    actualizadoEn,
    tipo,
    monto,
    moneda,
    descripcion,
    fecha,
    estado,
    idCuentaOrigen,
    idCuentaDestino,
    idTarjeta,
    idCategoria,
    creadoEn,
    detallesJson,
    colaboradoresJson,
    esCompraCuotas,
    configCuotasJson,
    idDeudaAsociada,
    comprobanteUrl,
    pendienteSubidaImagen,
    ubicacion,
    etiquetas,
    tipoCambioAplicado,
    feeTransferencia,
    conciliada,
    idTransaccionRed,
    eliminadoEn,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Transaccione &&
          other.id == this.id &&
          other.idUsuario == this.idUsuario &&
          other.pendienteSincronizar == this.pendienteSincronizar &&
          other.actualizadoEn == this.actualizadoEn &&
          other.tipo == this.tipo &&
          other.monto == this.monto &&
          other.moneda == this.moneda &&
          other.descripcion == this.descripcion &&
          other.fecha == this.fecha &&
          other.estado == this.estado &&
          other.idCuentaOrigen == this.idCuentaOrigen &&
          other.idCuentaDestino == this.idCuentaDestino &&
          other.idTarjeta == this.idTarjeta &&
          other.idCategoria == this.idCategoria &&
          other.creadoEn == this.creadoEn &&
          other.detallesJson == this.detallesJson &&
          other.colaboradoresJson == this.colaboradoresJson &&
          other.esCompraCuotas == this.esCompraCuotas &&
          other.configCuotasJson == this.configCuotasJson &&
          other.idDeudaAsociada == this.idDeudaAsociada &&
          other.comprobanteUrl == this.comprobanteUrl &&
          other.pendienteSubidaImagen == this.pendienteSubidaImagen &&
          other.ubicacion == this.ubicacion &&
          other.etiquetas == this.etiquetas &&
          other.tipoCambioAplicado == this.tipoCambioAplicado &&
          other.feeTransferencia == this.feeTransferencia &&
          other.conciliada == this.conciliada &&
          other.idTransaccionRed == this.idTransaccionRed &&
          other.eliminadoEn == this.eliminadoEn);
}

class TransaccionesCompanion extends UpdateCompanion<Transaccione> {
  final Value<String> id;
  final Value<String?> idUsuario;
  final Value<int?> pendienteSincronizar;
  final Value<String?> actualizadoEn;
  final Value<int> tipo;
  final Value<double> monto;
  final Value<String> moneda;
  final Value<String> descripcion;
  final Value<String> fecha;
  final Value<int> estado;
  final Value<String?> idCuentaOrigen;
  final Value<String?> idCuentaDestino;
  final Value<String?> idTarjeta;
  final Value<String?> idCategoria;
  final Value<String?> creadoEn;
  final Value<String?> detallesJson;
  final Value<String?> colaboradoresJson;
  final Value<bool> esCompraCuotas;
  final Value<String?> configCuotasJson;
  final Value<String?> idDeudaAsociada;
  final Value<String?> comprobanteUrl;
  final Value<bool> pendienteSubidaImagen;
  final Value<String?> ubicacion;
  final Value<String?> etiquetas;
  final Value<double?> tipoCambioAplicado;
  final Value<double?> feeTransferencia;
  final Value<bool> conciliada;
  final Value<String?> idTransaccionRed;
  final Value<String?> eliminadoEn;
  final Value<int> rowid;
  const TransaccionesCompanion({
    this.id = const Value.absent(),
    this.idUsuario = const Value.absent(),
    this.pendienteSincronizar = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.tipo = const Value.absent(),
    this.monto = const Value.absent(),
    this.moneda = const Value.absent(),
    this.descripcion = const Value.absent(),
    this.fecha = const Value.absent(),
    this.estado = const Value.absent(),
    this.idCuentaOrigen = const Value.absent(),
    this.idCuentaDestino = const Value.absent(),
    this.idTarjeta = const Value.absent(),
    this.idCategoria = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.detallesJson = const Value.absent(),
    this.colaboradoresJson = const Value.absent(),
    this.esCompraCuotas = const Value.absent(),
    this.configCuotasJson = const Value.absent(),
    this.idDeudaAsociada = const Value.absent(),
    this.comprobanteUrl = const Value.absent(),
    this.pendienteSubidaImagen = const Value.absent(),
    this.ubicacion = const Value.absent(),
    this.etiquetas = const Value.absent(),
    this.tipoCambioAplicado = const Value.absent(),
    this.feeTransferencia = const Value.absent(),
    this.conciliada = const Value.absent(),
    this.idTransaccionRed = const Value.absent(),
    this.eliminadoEn = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TransaccionesCompanion.insert({
    required String id,
    this.idUsuario = const Value.absent(),
    this.pendienteSincronizar = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    required int tipo,
    required double monto,
    required String moneda,
    required String descripcion,
    required String fecha,
    required int estado,
    this.idCuentaOrigen = const Value.absent(),
    this.idCuentaDestino = const Value.absent(),
    this.idTarjeta = const Value.absent(),
    this.idCategoria = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.detallesJson = const Value.absent(),
    this.colaboradoresJson = const Value.absent(),
    this.esCompraCuotas = const Value.absent(),
    this.configCuotasJson = const Value.absent(),
    this.idDeudaAsociada = const Value.absent(),
    this.comprobanteUrl = const Value.absent(),
    this.pendienteSubidaImagen = const Value.absent(),
    this.ubicacion = const Value.absent(),
    this.etiquetas = const Value.absent(),
    this.tipoCambioAplicado = const Value.absent(),
    this.feeTransferencia = const Value.absent(),
    this.conciliada = const Value.absent(),
    this.idTransaccionRed = const Value.absent(),
    this.eliminadoEn = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       tipo = Value(tipo),
       monto = Value(monto),
       moneda = Value(moneda),
       descripcion = Value(descripcion),
       fecha = Value(fecha),
       estado = Value(estado);
  static Insertable<Transaccione> custom({
    Expression<String>? id,
    Expression<String>? idUsuario,
    Expression<int>? pendienteSincronizar,
    Expression<String>? actualizadoEn,
    Expression<int>? tipo,
    Expression<double>? monto,
    Expression<String>? moneda,
    Expression<String>? descripcion,
    Expression<String>? fecha,
    Expression<int>? estado,
    Expression<String>? idCuentaOrigen,
    Expression<String>? idCuentaDestino,
    Expression<String>? idTarjeta,
    Expression<String>? idCategoria,
    Expression<String>? creadoEn,
    Expression<String>? detallesJson,
    Expression<String>? colaboradoresJson,
    Expression<bool>? esCompraCuotas,
    Expression<String>? configCuotasJson,
    Expression<String>? idDeudaAsociada,
    Expression<String>? comprobanteUrl,
    Expression<bool>? pendienteSubidaImagen,
    Expression<String>? ubicacion,
    Expression<String>? etiquetas,
    Expression<double>? tipoCambioAplicado,
    Expression<double>? feeTransferencia,
    Expression<bool>? conciliada,
    Expression<String>? idTransaccionRed,
    Expression<String>? eliminadoEn,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (idUsuario != null) 'id_usuario': idUsuario,
      if (pendienteSincronizar != null)
        'pendiente_sincronizar': pendienteSincronizar,
      if (actualizadoEn != null) 'actualizado_en': actualizadoEn,
      if (tipo != null) 'tipo': tipo,
      if (monto != null) 'monto': monto,
      if (moneda != null) 'moneda': moneda,
      if (descripcion != null) 'descripcion': descripcion,
      if (fecha != null) 'fecha': fecha,
      if (estado != null) 'estado': estado,
      if (idCuentaOrigen != null) 'id_cuenta_origen': idCuentaOrigen,
      if (idCuentaDestino != null) 'id_cuenta_destino': idCuentaDestino,
      if (idTarjeta != null) 'id_tarjeta': idTarjeta,
      if (idCategoria != null) 'id_categoria': idCategoria,
      if (creadoEn != null) 'creado_en': creadoEn,
      if (detallesJson != null) 'detalles_json': detallesJson,
      if (colaboradoresJson != null) 'colaboradores_json': colaboradoresJson,
      if (esCompraCuotas != null) 'es_compra_cuotas': esCompraCuotas,
      if (configCuotasJson != null) 'config_cuotas_json': configCuotasJson,
      if (idDeudaAsociada != null) 'id_deuda_asociada': idDeudaAsociada,
      if (comprobanteUrl != null) 'comprobante_url': comprobanteUrl,
      if (pendienteSubidaImagen != null)
        'pendiente_subida_imagen': pendienteSubidaImagen,
      if (ubicacion != null) 'ubicacion': ubicacion,
      if (etiquetas != null) 'etiquetas': etiquetas,
      if (tipoCambioAplicado != null)
        'tipo_cambio_aplicado': tipoCambioAplicado,
      if (feeTransferencia != null) 'fee_transferencia': feeTransferencia,
      if (conciliada != null) 'conciliada': conciliada,
      if (idTransaccionRed != null) 'id_transaccion_red': idTransaccionRed,
      if (eliminadoEn != null) 'eliminado_en': eliminadoEn,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TransaccionesCompanion copyWith({
    Value<String>? id,
    Value<String?>? idUsuario,
    Value<int?>? pendienteSincronizar,
    Value<String?>? actualizadoEn,
    Value<int>? tipo,
    Value<double>? monto,
    Value<String>? moneda,
    Value<String>? descripcion,
    Value<String>? fecha,
    Value<int>? estado,
    Value<String?>? idCuentaOrigen,
    Value<String?>? idCuentaDestino,
    Value<String?>? idTarjeta,
    Value<String?>? idCategoria,
    Value<String?>? creadoEn,
    Value<String?>? detallesJson,
    Value<String?>? colaboradoresJson,
    Value<bool>? esCompraCuotas,
    Value<String?>? configCuotasJson,
    Value<String?>? idDeudaAsociada,
    Value<String?>? comprobanteUrl,
    Value<bool>? pendienteSubidaImagen,
    Value<String?>? ubicacion,
    Value<String?>? etiquetas,
    Value<double?>? tipoCambioAplicado,
    Value<double?>? feeTransferencia,
    Value<bool>? conciliada,
    Value<String?>? idTransaccionRed,
    Value<String?>? eliminadoEn,
    Value<int>? rowid,
  }) {
    return TransaccionesCompanion(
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
      detallesJson: detallesJson ?? this.detallesJson,
      colaboradoresJson: colaboradoresJson ?? this.colaboradoresJson,
      esCompraCuotas: esCompraCuotas ?? this.esCompraCuotas,
      configCuotasJson: configCuotasJson ?? this.configCuotasJson,
      idDeudaAsociada: idDeudaAsociada ?? this.idDeudaAsociada,
      comprobanteUrl: comprobanteUrl ?? this.comprobanteUrl,
      pendienteSubidaImagen:
          pendienteSubidaImagen ?? this.pendienteSubidaImagen,
      ubicacion: ubicacion ?? this.ubicacion,
      etiquetas: etiquetas ?? this.etiquetas,
      tipoCambioAplicado: tipoCambioAplicado ?? this.tipoCambioAplicado,
      feeTransferencia: feeTransferencia ?? this.feeTransferencia,
      conciliada: conciliada ?? this.conciliada,
      idTransaccionRed: idTransaccionRed ?? this.idTransaccionRed,
      eliminadoEn: eliminadoEn ?? this.eliminadoEn,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (idUsuario.present) {
      map['id_usuario'] = Variable<String>(idUsuario.value);
    }
    if (pendienteSincronizar.present) {
      map['pendiente_sincronizar'] = Variable<int>(pendienteSincronizar.value);
    }
    if (actualizadoEn.present) {
      map['actualizado_en'] = Variable<String>(actualizadoEn.value);
    }
    if (tipo.present) {
      map['tipo'] = Variable<int>(tipo.value);
    }
    if (monto.present) {
      map['monto'] = Variable<double>(monto.value);
    }
    if (moneda.present) {
      map['moneda'] = Variable<String>(moneda.value);
    }
    if (descripcion.present) {
      map['descripcion'] = Variable<String>(descripcion.value);
    }
    if (fecha.present) {
      map['fecha'] = Variable<String>(fecha.value);
    }
    if (estado.present) {
      map['estado'] = Variable<int>(estado.value);
    }
    if (idCuentaOrigen.present) {
      map['id_cuenta_origen'] = Variable<String>(idCuentaOrigen.value);
    }
    if (idCuentaDestino.present) {
      map['id_cuenta_destino'] = Variable<String>(idCuentaDestino.value);
    }
    if (idTarjeta.present) {
      map['id_tarjeta'] = Variable<String>(idTarjeta.value);
    }
    if (idCategoria.present) {
      map['id_categoria'] = Variable<String>(idCategoria.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<String>(creadoEn.value);
    }
    if (detallesJson.present) {
      map['detalles_json'] = Variable<String>(detallesJson.value);
    }
    if (colaboradoresJson.present) {
      map['colaboradores_json'] = Variable<String>(colaboradoresJson.value);
    }
    if (esCompraCuotas.present) {
      map['es_compra_cuotas'] = Variable<bool>(esCompraCuotas.value);
    }
    if (configCuotasJson.present) {
      map['config_cuotas_json'] = Variable<String>(configCuotasJson.value);
    }
    if (idDeudaAsociada.present) {
      map['id_deuda_asociada'] = Variable<String>(idDeudaAsociada.value);
    }
    if (comprobanteUrl.present) {
      map['comprobante_url'] = Variable<String>(comprobanteUrl.value);
    }
    if (pendienteSubidaImagen.present) {
      map['pendiente_subida_imagen'] = Variable<bool>(
        pendienteSubidaImagen.value,
      );
    }
    if (ubicacion.present) {
      map['ubicacion'] = Variable<String>(ubicacion.value);
    }
    if (etiquetas.present) {
      map['etiquetas'] = Variable<String>(etiquetas.value);
    }
    if (tipoCambioAplicado.present) {
      map['tipo_cambio_aplicado'] = Variable<double>(tipoCambioAplicado.value);
    }
    if (feeTransferencia.present) {
      map['fee_transferencia'] = Variable<double>(feeTransferencia.value);
    }
    if (conciliada.present) {
      map['conciliada'] = Variable<bool>(conciliada.value);
    }
    if (idTransaccionRed.present) {
      map['id_transaccion_red'] = Variable<String>(idTransaccionRed.value);
    }
    if (eliminadoEn.present) {
      map['eliminado_en'] = Variable<String>(eliminadoEn.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TransaccionesCompanion(')
          ..write('id: $id, ')
          ..write('idUsuario: $idUsuario, ')
          ..write('pendienteSincronizar: $pendienteSincronizar, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('tipo: $tipo, ')
          ..write('monto: $monto, ')
          ..write('moneda: $moneda, ')
          ..write('descripcion: $descripcion, ')
          ..write('fecha: $fecha, ')
          ..write('estado: $estado, ')
          ..write('idCuentaOrigen: $idCuentaOrigen, ')
          ..write('idCuentaDestino: $idCuentaDestino, ')
          ..write('idTarjeta: $idTarjeta, ')
          ..write('idCategoria: $idCategoria, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('detallesJson: $detallesJson, ')
          ..write('colaboradoresJson: $colaboradoresJson, ')
          ..write('esCompraCuotas: $esCompraCuotas, ')
          ..write('configCuotasJson: $configCuotasJson, ')
          ..write('idDeudaAsociada: $idDeudaAsociada, ')
          ..write('comprobanteUrl: $comprobanteUrl, ')
          ..write('pendienteSubidaImagen: $pendienteSubidaImagen, ')
          ..write('ubicacion: $ubicacion, ')
          ..write('etiquetas: $etiquetas, ')
          ..write('tipoCambioAplicado: $tipoCambioAplicado, ')
          ..write('feeTransferencia: $feeTransferencia, ')
          ..write('conciliada: $conciliada, ')
          ..write('idTransaccionRed: $idTransaccionRed, ')
          ..write('eliminadoEn: $eliminadoEn, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PrestamosTable extends Prestamos
    with TableInfo<$PrestamosTable, Prestamo> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PrestamosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idUsuarioMeta = const VerificationMeta(
    'idUsuario',
  );
  @override
  late final GeneratedColumn<String> idUsuario = GeneratedColumn<String>(
    'id_usuario',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pendienteSincronizarMeta =
      const VerificationMeta('pendienteSincronizar');
  @override
  late final GeneratedColumn<int> pendienteSincronizar = GeneratedColumn<int>(
    'pendiente_sincronizar',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _actualizadoEnMeta = const VerificationMeta(
    'actualizadoEn',
  );
  @override
  late final GeneratedColumn<String> actualizadoEn = GeneratedColumn<String>(
    'actualizado_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dadoMeta = const VerificationMeta('dado');
  @override
  late final GeneratedColumn<bool> dado = GeneratedColumn<bool>(
    'dado',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("dado" IN (0, 1))',
    ),
  );
  static const VerificationMeta _idUsuarioContraparteMeta =
      const VerificationMeta('idUsuarioContraparte');
  @override
  late final GeneratedColumn<String> idUsuarioContraparte =
      GeneratedColumn<String>(
        'id_usuario_contraparte',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _nombrePersonaMeta = const VerificationMeta(
    'nombrePersona',
  );
  @override
  late final GeneratedColumn<String> nombrePersona = GeneratedColumn<String>(
    'nombre_persona',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descripcionMeta = const VerificationMeta(
    'descripcion',
  );
  @override
  late final GeneratedColumn<String> descripcion = GeneratedColumn<String>(
    'descripcion',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _montoOriginalMeta = const VerificationMeta(
    'montoOriginal',
  );
  @override
  late final GeneratedColumn<double> montoOriginal = GeneratedColumn<double>(
    'monto_original',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _saldoPendienteMeta = const VerificationMeta(
    'saldoPendiente',
  );
  @override
  late final GeneratedColumn<double> saldoPendiente = GeneratedColumn<double>(
    'saldo_pendiente',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _interesesAcumuladosMeta =
      const VerificationMeta('interesesAcumulados');
  @override
  late final GeneratedColumn<double> interesesAcumulados =
      GeneratedColumn<double>(
        'intereses_acumulados',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        defaultValue: const Constant(0.0),
      );
  static const VerificationMeta _monedaMeta = const VerificationMeta('moneda');
  @override
  late final GeneratedColumn<String> moneda = GeneratedColumn<String>(
    'moneda',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fechaPrestamoMeta = const VerificationMeta(
    'fechaPrestamo',
  );
  @override
  late final GeneratedColumn<String> fechaPrestamo = GeneratedColumn<String>(
    'fecha_prestamo',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fechaVencimientoEsperadaMeta =
      const VerificationMeta('fechaVencimientoEsperada');
  @override
  late final GeneratedColumn<String> fechaVencimientoEsperada =
      GeneratedColumn<String>(
        'fecha_vencimiento_esperada',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _tasaInteresMeta = const VerificationMeta(
    'tasaInteres',
  );
  @override
  late final GeneratedColumn<double> tasaInteres = GeneratedColumn<double>(
    'tasa_interes',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _tipoTasaMeta = const VerificationMeta(
    'tipoTasa',
  );
  @override
  late final GeneratedColumn<int> tipoTasa = GeneratedColumn<int>(
    'tipo_tasa',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _creadoEnMeta = const VerificationMeta(
    'creadoEn',
  );
  @override
  late final GeneratedColumn<String> creadoEn = GeneratedColumn<String>(
    'creado_en',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idTransaccionOrigenMeta =
      const VerificationMeta('idTransaccionOrigen');
  @override
  late final GeneratedColumn<String> idTransaccionOrigen =
      GeneratedColumn<String>(
        'id_transaccion_origen',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _estadoMeta = const VerificationMeta('estado');
  @override
  late final GeneratedColumn<int> estado = GeneratedColumn<int>(
    'estado',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _eliminadoEnMeta = const VerificationMeta(
    'eliminadoEn',
  );
  @override
  late final GeneratedColumn<String> eliminadoEn = GeneratedColumn<String>(
    'eliminado_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    idUsuario,
    pendienteSincronizar,
    actualizadoEn,
    dado,
    idUsuarioContraparte,
    nombrePersona,
    descripcion,
    montoOriginal,
    saldoPendiente,
    interesesAcumulados,
    moneda,
    fechaPrestamo,
    fechaVencimientoEsperada,
    tasaInteres,
    tipoTasa,
    creadoEn,
    idTransaccionOrigen,
    estado,
    eliminadoEn,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'prestamos';
  @override
  VerificationContext validateIntegrity(
    Insertable<Prestamo> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('id_usuario')) {
      context.handle(
        _idUsuarioMeta,
        idUsuario.isAcceptableOrUnknown(data['id_usuario']!, _idUsuarioMeta),
      );
    }
    if (data.containsKey('pendiente_sincronizar')) {
      context.handle(
        _pendienteSincronizarMeta,
        pendienteSincronizar.isAcceptableOrUnknown(
          data['pendiente_sincronizar']!,
          _pendienteSincronizarMeta,
        ),
      );
    }
    if (data.containsKey('actualizado_en')) {
      context.handle(
        _actualizadoEnMeta,
        actualizadoEn.isAcceptableOrUnknown(
          data['actualizado_en']!,
          _actualizadoEnMeta,
        ),
      );
    }
    if (data.containsKey('dado')) {
      context.handle(
        _dadoMeta,
        dado.isAcceptableOrUnknown(data['dado']!, _dadoMeta),
      );
    } else if (isInserting) {
      context.missing(_dadoMeta);
    }
    if (data.containsKey('id_usuario_contraparte')) {
      context.handle(
        _idUsuarioContraparteMeta,
        idUsuarioContraparte.isAcceptableOrUnknown(
          data['id_usuario_contraparte']!,
          _idUsuarioContraparteMeta,
        ),
      );
    }
    if (data.containsKey('nombre_persona')) {
      context.handle(
        _nombrePersonaMeta,
        nombrePersona.isAcceptableOrUnknown(
          data['nombre_persona']!,
          _nombrePersonaMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_nombrePersonaMeta);
    }
    if (data.containsKey('descripcion')) {
      context.handle(
        _descripcionMeta,
        descripcion.isAcceptableOrUnknown(
          data['descripcion']!,
          _descripcionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descripcionMeta);
    }
    if (data.containsKey('monto_original')) {
      context.handle(
        _montoOriginalMeta,
        montoOriginal.isAcceptableOrUnknown(
          data['monto_original']!,
          _montoOriginalMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_montoOriginalMeta);
    }
    if (data.containsKey('saldo_pendiente')) {
      context.handle(
        _saldoPendienteMeta,
        saldoPendiente.isAcceptableOrUnknown(
          data['saldo_pendiente']!,
          _saldoPendienteMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_saldoPendienteMeta);
    }
    if (data.containsKey('intereses_acumulados')) {
      context.handle(
        _interesesAcumuladosMeta,
        interesesAcumulados.isAcceptableOrUnknown(
          data['intereses_acumulados']!,
          _interesesAcumuladosMeta,
        ),
      );
    }
    if (data.containsKey('moneda')) {
      context.handle(
        _monedaMeta,
        moneda.isAcceptableOrUnknown(data['moneda']!, _monedaMeta),
      );
    } else if (isInserting) {
      context.missing(_monedaMeta);
    }
    if (data.containsKey('fecha_prestamo')) {
      context.handle(
        _fechaPrestamoMeta,
        fechaPrestamo.isAcceptableOrUnknown(
          data['fecha_prestamo']!,
          _fechaPrestamoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_fechaPrestamoMeta);
    }
    if (data.containsKey('fecha_vencimiento_esperada')) {
      context.handle(
        _fechaVencimientoEsperadaMeta,
        fechaVencimientoEsperada.isAcceptableOrUnknown(
          data['fecha_vencimiento_esperada']!,
          _fechaVencimientoEsperadaMeta,
        ),
      );
    }
    if (data.containsKey('tasa_interes')) {
      context.handle(
        _tasaInteresMeta,
        tasaInteres.isAcceptableOrUnknown(
          data['tasa_interes']!,
          _tasaInteresMeta,
        ),
      );
    }
    if (data.containsKey('tipo_tasa')) {
      context.handle(
        _tipoTasaMeta,
        tipoTasa.isAcceptableOrUnknown(data['tipo_tasa']!, _tipoTasaMeta),
      );
    }
    if (data.containsKey('creado_en')) {
      context.handle(
        _creadoEnMeta,
        creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta),
      );
    } else if (isInserting) {
      context.missing(_creadoEnMeta);
    }
    if (data.containsKey('id_transaccion_origen')) {
      context.handle(
        _idTransaccionOrigenMeta,
        idTransaccionOrigen.isAcceptableOrUnknown(
          data['id_transaccion_origen']!,
          _idTransaccionOrigenMeta,
        ),
      );
    }
    if (data.containsKey('estado')) {
      context.handle(
        _estadoMeta,
        estado.isAcceptableOrUnknown(data['estado']!, _estadoMeta),
      );
    } else if (isInserting) {
      context.missing(_estadoMeta);
    }
    if (data.containsKey('eliminado_en')) {
      context.handle(
        _eliminadoEnMeta,
        eliminadoEn.isAcceptableOrUnknown(
          data['eliminado_en']!,
          _eliminadoEnMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Prestamo map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Prestamo(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      idUsuario: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_usuario'],
      ),
      pendienteSincronizar: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pendiente_sincronizar'],
      ),
      actualizadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}actualizado_en'],
      ),
      dado: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}dado'],
      )!,
      idUsuarioContraparte: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_usuario_contraparte'],
      ),
      nombrePersona: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre_persona'],
      )!,
      descripcion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}descripcion'],
      )!,
      montoOriginal: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}monto_original'],
      )!,
      saldoPendiente: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}saldo_pendiente'],
      )!,
      interesesAcumulados: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}intereses_acumulados'],
      ),
      moneda: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}moneda'],
      )!,
      fechaPrestamo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fecha_prestamo'],
      )!,
      fechaVencimientoEsperada: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fecha_vencimiento_esperada'],
      ),
      tasaInteres: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}tasa_interes'],
      ),
      tipoTasa: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tipo_tasa'],
      ),
      creadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}creado_en'],
      )!,
      idTransaccionOrigen: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_transaccion_origen'],
      ),
      estado: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}estado'],
      )!,
      eliminadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}eliminado_en'],
      ),
    );
  }

  @override
  $PrestamosTable createAlias(String alias) {
    return $PrestamosTable(attachedDatabase, alias);
  }
}

class Prestamo extends DataClass implements Insertable<Prestamo> {
  final String id;
  final String? idUsuario;
  final int? pendienteSincronizar;
  final String? actualizadoEn;
  final bool dado;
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
  final int estado;
  final String? eliminadoEn;
  const Prestamo({
    required this.id,
    this.idUsuario,
    this.pendienteSincronizar,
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
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || idUsuario != null) {
      map['id_usuario'] = Variable<String>(idUsuario);
    }
    if (!nullToAbsent || pendienteSincronizar != null) {
      map['pendiente_sincronizar'] = Variable<int>(pendienteSincronizar);
    }
    if (!nullToAbsent || actualizadoEn != null) {
      map['actualizado_en'] = Variable<String>(actualizadoEn);
    }
    map['dado'] = Variable<bool>(dado);
    if (!nullToAbsent || idUsuarioContraparte != null) {
      map['id_usuario_contraparte'] = Variable<String>(idUsuarioContraparte);
    }
    map['nombre_persona'] = Variable<String>(nombrePersona);
    map['descripcion'] = Variable<String>(descripcion);
    map['monto_original'] = Variable<double>(montoOriginal);
    map['saldo_pendiente'] = Variable<double>(saldoPendiente);
    if (!nullToAbsent || interesesAcumulados != null) {
      map['intereses_acumulados'] = Variable<double>(interesesAcumulados);
    }
    map['moneda'] = Variable<String>(moneda);
    map['fecha_prestamo'] = Variable<String>(fechaPrestamo);
    if (!nullToAbsent || fechaVencimientoEsperada != null) {
      map['fecha_vencimiento_esperada'] = Variable<String>(
        fechaVencimientoEsperada,
      );
    }
    if (!nullToAbsent || tasaInteres != null) {
      map['tasa_interes'] = Variable<double>(tasaInteres);
    }
    if (!nullToAbsent || tipoTasa != null) {
      map['tipo_tasa'] = Variable<int>(tipoTasa);
    }
    map['creado_en'] = Variable<String>(creadoEn);
    if (!nullToAbsent || idTransaccionOrigen != null) {
      map['id_transaccion_origen'] = Variable<String>(idTransaccionOrigen);
    }
    map['estado'] = Variable<int>(estado);
    if (!nullToAbsent || eliminadoEn != null) {
      map['eliminado_en'] = Variable<String>(eliminadoEn);
    }
    return map;
  }

  PrestamosCompanion toCompanion(bool nullToAbsent) {
    return PrestamosCompanion(
      id: Value(id),
      idUsuario: idUsuario == null && nullToAbsent
          ? const Value.absent()
          : Value(idUsuario),
      pendienteSincronizar: pendienteSincronizar == null && nullToAbsent
          ? const Value.absent()
          : Value(pendienteSincronizar),
      actualizadoEn: actualizadoEn == null && nullToAbsent
          ? const Value.absent()
          : Value(actualizadoEn),
      dado: Value(dado),
      idUsuarioContraparte: idUsuarioContraparte == null && nullToAbsent
          ? const Value.absent()
          : Value(idUsuarioContraparte),
      nombrePersona: Value(nombrePersona),
      descripcion: Value(descripcion),
      montoOriginal: Value(montoOriginal),
      saldoPendiente: Value(saldoPendiente),
      interesesAcumulados: interesesAcumulados == null && nullToAbsent
          ? const Value.absent()
          : Value(interesesAcumulados),
      moneda: Value(moneda),
      fechaPrestamo: Value(fechaPrestamo),
      fechaVencimientoEsperada: fechaVencimientoEsperada == null && nullToAbsent
          ? const Value.absent()
          : Value(fechaVencimientoEsperada),
      tasaInteres: tasaInteres == null && nullToAbsent
          ? const Value.absent()
          : Value(tasaInteres),
      tipoTasa: tipoTasa == null && nullToAbsent
          ? const Value.absent()
          : Value(tipoTasa),
      creadoEn: Value(creadoEn),
      idTransaccionOrigen: idTransaccionOrigen == null && nullToAbsent
          ? const Value.absent()
          : Value(idTransaccionOrigen),
      estado: Value(estado),
      eliminadoEn: eliminadoEn == null && nullToAbsent
          ? const Value.absent()
          : Value(eliminadoEn),
    );
  }

  factory Prestamo.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Prestamo(
      id: serializer.fromJson<String>(json['id']),
      idUsuario: serializer.fromJson<String?>(json['idUsuario']),
      pendienteSincronizar: serializer.fromJson<int?>(
        json['pendienteSincronizar'],
      ),
      actualizadoEn: serializer.fromJson<String?>(json['actualizadoEn']),
      dado: serializer.fromJson<bool>(json['dado']),
      idUsuarioContraparte: serializer.fromJson<String?>(
        json['idUsuarioContraparte'],
      ),
      nombrePersona: serializer.fromJson<String>(json['nombrePersona']),
      descripcion: serializer.fromJson<String>(json['descripcion']),
      montoOriginal: serializer.fromJson<double>(json['montoOriginal']),
      saldoPendiente: serializer.fromJson<double>(json['saldoPendiente']),
      interesesAcumulados: serializer.fromJson<double?>(
        json['interesesAcumulados'],
      ),
      moneda: serializer.fromJson<String>(json['moneda']),
      fechaPrestamo: serializer.fromJson<String>(json['fechaPrestamo']),
      fechaVencimientoEsperada: serializer.fromJson<String?>(
        json['fechaVencimientoEsperada'],
      ),
      tasaInteres: serializer.fromJson<double?>(json['tasaInteres']),
      tipoTasa: serializer.fromJson<int?>(json['tipoTasa']),
      creadoEn: serializer.fromJson<String>(json['creadoEn']),
      idTransaccionOrigen: serializer.fromJson<String?>(
        json['idTransaccionOrigen'],
      ),
      estado: serializer.fromJson<int>(json['estado']),
      eliminadoEn: serializer.fromJson<String?>(json['eliminadoEn']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'idUsuario': serializer.toJson<String?>(idUsuario),
      'pendienteSincronizar': serializer.toJson<int?>(pendienteSincronizar),
      'actualizadoEn': serializer.toJson<String?>(actualizadoEn),
      'dado': serializer.toJson<bool>(dado),
      'idUsuarioContraparte': serializer.toJson<String?>(idUsuarioContraparte),
      'nombrePersona': serializer.toJson<String>(nombrePersona),
      'descripcion': serializer.toJson<String>(descripcion),
      'montoOriginal': serializer.toJson<double>(montoOriginal),
      'saldoPendiente': serializer.toJson<double>(saldoPendiente),
      'interesesAcumulados': serializer.toJson<double?>(interesesAcumulados),
      'moneda': serializer.toJson<String>(moneda),
      'fechaPrestamo': serializer.toJson<String>(fechaPrestamo),
      'fechaVencimientoEsperada': serializer.toJson<String?>(
        fechaVencimientoEsperada,
      ),
      'tasaInteres': serializer.toJson<double?>(tasaInteres),
      'tipoTasa': serializer.toJson<int?>(tipoTasa),
      'creadoEn': serializer.toJson<String>(creadoEn),
      'idTransaccionOrigen': serializer.toJson<String?>(idTransaccionOrigen),
      'estado': serializer.toJson<int>(estado),
      'eliminadoEn': serializer.toJson<String?>(eliminadoEn),
    };
  }

  Prestamo copyWith({
    String? id,
    Value<String?> idUsuario = const Value.absent(),
    Value<int?> pendienteSincronizar = const Value.absent(),
    Value<String?> actualizadoEn = const Value.absent(),
    bool? dado,
    Value<String?> idUsuarioContraparte = const Value.absent(),
    String? nombrePersona,
    String? descripcion,
    double? montoOriginal,
    double? saldoPendiente,
    Value<double?> interesesAcumulados = const Value.absent(),
    String? moneda,
    String? fechaPrestamo,
    Value<String?> fechaVencimientoEsperada = const Value.absent(),
    Value<double?> tasaInteres = const Value.absent(),
    Value<int?> tipoTasa = const Value.absent(),
    String? creadoEn,
    Value<String?> idTransaccionOrigen = const Value.absent(),
    int? estado,
    Value<String?> eliminadoEn = const Value.absent(),
  }) => Prestamo(
    id: id ?? this.id,
    idUsuario: idUsuario.present ? idUsuario.value : this.idUsuario,
    pendienteSincronizar: pendienteSincronizar.present
        ? pendienteSincronizar.value
        : this.pendienteSincronizar,
    actualizadoEn: actualizadoEn.present
        ? actualizadoEn.value
        : this.actualizadoEn,
    dado: dado ?? this.dado,
    idUsuarioContraparte: idUsuarioContraparte.present
        ? idUsuarioContraparte.value
        : this.idUsuarioContraparte,
    nombrePersona: nombrePersona ?? this.nombrePersona,
    descripcion: descripcion ?? this.descripcion,
    montoOriginal: montoOriginal ?? this.montoOriginal,
    saldoPendiente: saldoPendiente ?? this.saldoPendiente,
    interesesAcumulados: interesesAcumulados.present
        ? interesesAcumulados.value
        : this.interesesAcumulados,
    moneda: moneda ?? this.moneda,
    fechaPrestamo: fechaPrestamo ?? this.fechaPrestamo,
    fechaVencimientoEsperada: fechaVencimientoEsperada.present
        ? fechaVencimientoEsperada.value
        : this.fechaVencimientoEsperada,
    tasaInteres: tasaInteres.present ? tasaInteres.value : this.tasaInteres,
    tipoTasa: tipoTasa.present ? tipoTasa.value : this.tipoTasa,
    creadoEn: creadoEn ?? this.creadoEn,
    idTransaccionOrigen: idTransaccionOrigen.present
        ? idTransaccionOrigen.value
        : this.idTransaccionOrigen,
    estado: estado ?? this.estado,
    eliminadoEn: eliminadoEn.present ? eliminadoEn.value : this.eliminadoEn,
  );
  Prestamo copyWithCompanion(PrestamosCompanion data) {
    return Prestamo(
      id: data.id.present ? data.id.value : this.id,
      idUsuario: data.idUsuario.present ? data.idUsuario.value : this.idUsuario,
      pendienteSincronizar: data.pendienteSincronizar.present
          ? data.pendienteSincronizar.value
          : this.pendienteSincronizar,
      actualizadoEn: data.actualizadoEn.present
          ? data.actualizadoEn.value
          : this.actualizadoEn,
      dado: data.dado.present ? data.dado.value : this.dado,
      idUsuarioContraparte: data.idUsuarioContraparte.present
          ? data.idUsuarioContraparte.value
          : this.idUsuarioContraparte,
      nombrePersona: data.nombrePersona.present
          ? data.nombrePersona.value
          : this.nombrePersona,
      descripcion: data.descripcion.present
          ? data.descripcion.value
          : this.descripcion,
      montoOriginal: data.montoOriginal.present
          ? data.montoOriginal.value
          : this.montoOriginal,
      saldoPendiente: data.saldoPendiente.present
          ? data.saldoPendiente.value
          : this.saldoPendiente,
      interesesAcumulados: data.interesesAcumulados.present
          ? data.interesesAcumulados.value
          : this.interesesAcumulados,
      moneda: data.moneda.present ? data.moneda.value : this.moneda,
      fechaPrestamo: data.fechaPrestamo.present
          ? data.fechaPrestamo.value
          : this.fechaPrestamo,
      fechaVencimientoEsperada: data.fechaVencimientoEsperada.present
          ? data.fechaVencimientoEsperada.value
          : this.fechaVencimientoEsperada,
      tasaInteres: data.tasaInteres.present
          ? data.tasaInteres.value
          : this.tasaInteres,
      tipoTasa: data.tipoTasa.present ? data.tipoTasa.value : this.tipoTasa,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
      idTransaccionOrigen: data.idTransaccionOrigen.present
          ? data.idTransaccionOrigen.value
          : this.idTransaccionOrigen,
      estado: data.estado.present ? data.estado.value : this.estado,
      eliminadoEn: data.eliminadoEn.present
          ? data.eliminadoEn.value
          : this.eliminadoEn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Prestamo(')
          ..write('id: $id, ')
          ..write('idUsuario: $idUsuario, ')
          ..write('pendienteSincronizar: $pendienteSincronizar, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('dado: $dado, ')
          ..write('idUsuarioContraparte: $idUsuarioContraparte, ')
          ..write('nombrePersona: $nombrePersona, ')
          ..write('descripcion: $descripcion, ')
          ..write('montoOriginal: $montoOriginal, ')
          ..write('saldoPendiente: $saldoPendiente, ')
          ..write('interesesAcumulados: $interesesAcumulados, ')
          ..write('moneda: $moneda, ')
          ..write('fechaPrestamo: $fechaPrestamo, ')
          ..write('fechaVencimientoEsperada: $fechaVencimientoEsperada, ')
          ..write('tasaInteres: $tasaInteres, ')
          ..write('tipoTasa: $tipoTasa, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('idTransaccionOrigen: $idTransaccionOrigen, ')
          ..write('estado: $estado, ')
          ..write('eliminadoEn: $eliminadoEn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    idUsuario,
    pendienteSincronizar,
    actualizadoEn,
    dado,
    idUsuarioContraparte,
    nombrePersona,
    descripcion,
    montoOriginal,
    saldoPendiente,
    interesesAcumulados,
    moneda,
    fechaPrestamo,
    fechaVencimientoEsperada,
    tasaInteres,
    tipoTasa,
    creadoEn,
    idTransaccionOrigen,
    estado,
    eliminadoEn,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Prestamo &&
          other.id == this.id &&
          other.idUsuario == this.idUsuario &&
          other.pendienteSincronizar == this.pendienteSincronizar &&
          other.actualizadoEn == this.actualizadoEn &&
          other.dado == this.dado &&
          other.idUsuarioContraparte == this.idUsuarioContraparte &&
          other.nombrePersona == this.nombrePersona &&
          other.descripcion == this.descripcion &&
          other.montoOriginal == this.montoOriginal &&
          other.saldoPendiente == this.saldoPendiente &&
          other.interesesAcumulados == this.interesesAcumulados &&
          other.moneda == this.moneda &&
          other.fechaPrestamo == this.fechaPrestamo &&
          other.fechaVencimientoEsperada == this.fechaVencimientoEsperada &&
          other.tasaInteres == this.tasaInteres &&
          other.tipoTasa == this.tipoTasa &&
          other.creadoEn == this.creadoEn &&
          other.idTransaccionOrigen == this.idTransaccionOrigen &&
          other.estado == this.estado &&
          other.eliminadoEn == this.eliminadoEn);
}

class PrestamosCompanion extends UpdateCompanion<Prestamo> {
  final Value<String> id;
  final Value<String?> idUsuario;
  final Value<int?> pendienteSincronizar;
  final Value<String?> actualizadoEn;
  final Value<bool> dado;
  final Value<String?> idUsuarioContraparte;
  final Value<String> nombrePersona;
  final Value<String> descripcion;
  final Value<double> montoOriginal;
  final Value<double> saldoPendiente;
  final Value<double?> interesesAcumulados;
  final Value<String> moneda;
  final Value<String> fechaPrestamo;
  final Value<String?> fechaVencimientoEsperada;
  final Value<double?> tasaInteres;
  final Value<int?> tipoTasa;
  final Value<String> creadoEn;
  final Value<String?> idTransaccionOrigen;
  final Value<int> estado;
  final Value<String?> eliminadoEn;
  final Value<int> rowid;
  const PrestamosCompanion({
    this.id = const Value.absent(),
    this.idUsuario = const Value.absent(),
    this.pendienteSincronizar = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.dado = const Value.absent(),
    this.idUsuarioContraparte = const Value.absent(),
    this.nombrePersona = const Value.absent(),
    this.descripcion = const Value.absent(),
    this.montoOriginal = const Value.absent(),
    this.saldoPendiente = const Value.absent(),
    this.interesesAcumulados = const Value.absent(),
    this.moneda = const Value.absent(),
    this.fechaPrestamo = const Value.absent(),
    this.fechaVencimientoEsperada = const Value.absent(),
    this.tasaInteres = const Value.absent(),
    this.tipoTasa = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.idTransaccionOrigen = const Value.absent(),
    this.estado = const Value.absent(),
    this.eliminadoEn = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PrestamosCompanion.insert({
    required String id,
    this.idUsuario = const Value.absent(),
    this.pendienteSincronizar = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    required bool dado,
    this.idUsuarioContraparte = const Value.absent(),
    required String nombrePersona,
    required String descripcion,
    required double montoOriginal,
    required double saldoPendiente,
    this.interesesAcumulados = const Value.absent(),
    required String moneda,
    required String fechaPrestamo,
    this.fechaVencimientoEsperada = const Value.absent(),
    this.tasaInteres = const Value.absent(),
    this.tipoTasa = const Value.absent(),
    required String creadoEn,
    this.idTransaccionOrigen = const Value.absent(),
    required int estado,
    this.eliminadoEn = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       dado = Value(dado),
       nombrePersona = Value(nombrePersona),
       descripcion = Value(descripcion),
       montoOriginal = Value(montoOriginal),
       saldoPendiente = Value(saldoPendiente),
       moneda = Value(moneda),
       fechaPrestamo = Value(fechaPrestamo),
       creadoEn = Value(creadoEn),
       estado = Value(estado);
  static Insertable<Prestamo> custom({
    Expression<String>? id,
    Expression<String>? idUsuario,
    Expression<int>? pendienteSincronizar,
    Expression<String>? actualizadoEn,
    Expression<bool>? dado,
    Expression<String>? idUsuarioContraparte,
    Expression<String>? nombrePersona,
    Expression<String>? descripcion,
    Expression<double>? montoOriginal,
    Expression<double>? saldoPendiente,
    Expression<double>? interesesAcumulados,
    Expression<String>? moneda,
    Expression<String>? fechaPrestamo,
    Expression<String>? fechaVencimientoEsperada,
    Expression<double>? tasaInteres,
    Expression<int>? tipoTasa,
    Expression<String>? creadoEn,
    Expression<String>? idTransaccionOrigen,
    Expression<int>? estado,
    Expression<String>? eliminadoEn,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (idUsuario != null) 'id_usuario': idUsuario,
      if (pendienteSincronizar != null)
        'pendiente_sincronizar': pendienteSincronizar,
      if (actualizadoEn != null) 'actualizado_en': actualizadoEn,
      if (dado != null) 'dado': dado,
      if (idUsuarioContraparte != null)
        'id_usuario_contraparte': idUsuarioContraparte,
      if (nombrePersona != null) 'nombre_persona': nombrePersona,
      if (descripcion != null) 'descripcion': descripcion,
      if (montoOriginal != null) 'monto_original': montoOriginal,
      if (saldoPendiente != null) 'saldo_pendiente': saldoPendiente,
      if (interesesAcumulados != null)
        'intereses_acumulados': interesesAcumulados,
      if (moneda != null) 'moneda': moneda,
      if (fechaPrestamo != null) 'fecha_prestamo': fechaPrestamo,
      if (fechaVencimientoEsperada != null)
        'fecha_vencimiento_esperada': fechaVencimientoEsperada,
      if (tasaInteres != null) 'tasa_interes': tasaInteres,
      if (tipoTasa != null) 'tipo_tasa': tipoTasa,
      if (creadoEn != null) 'creado_en': creadoEn,
      if (idTransaccionOrigen != null)
        'id_transaccion_origen': idTransaccionOrigen,
      if (estado != null) 'estado': estado,
      if (eliminadoEn != null) 'eliminado_en': eliminadoEn,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PrestamosCompanion copyWith({
    Value<String>? id,
    Value<String?>? idUsuario,
    Value<int?>? pendienteSincronizar,
    Value<String?>? actualizadoEn,
    Value<bool>? dado,
    Value<String?>? idUsuarioContraparte,
    Value<String>? nombrePersona,
    Value<String>? descripcion,
    Value<double>? montoOriginal,
    Value<double>? saldoPendiente,
    Value<double?>? interesesAcumulados,
    Value<String>? moneda,
    Value<String>? fechaPrestamo,
    Value<String?>? fechaVencimientoEsperada,
    Value<double?>? tasaInteres,
    Value<int?>? tipoTasa,
    Value<String>? creadoEn,
    Value<String?>? idTransaccionOrigen,
    Value<int>? estado,
    Value<String?>? eliminadoEn,
    Value<int>? rowid,
  }) {
    return PrestamosCompanion(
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
      fechaVencimientoEsperada:
          fechaVencimientoEsperada ?? this.fechaVencimientoEsperada,
      tasaInteres: tasaInteres ?? this.tasaInteres,
      tipoTasa: tipoTasa ?? this.tipoTasa,
      creadoEn: creadoEn ?? this.creadoEn,
      idTransaccionOrigen: idTransaccionOrigen ?? this.idTransaccionOrigen,
      estado: estado ?? this.estado,
      eliminadoEn: eliminadoEn ?? this.eliminadoEn,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (idUsuario.present) {
      map['id_usuario'] = Variable<String>(idUsuario.value);
    }
    if (pendienteSincronizar.present) {
      map['pendiente_sincronizar'] = Variable<int>(pendienteSincronizar.value);
    }
    if (actualizadoEn.present) {
      map['actualizado_en'] = Variable<String>(actualizadoEn.value);
    }
    if (dado.present) {
      map['dado'] = Variable<bool>(dado.value);
    }
    if (idUsuarioContraparte.present) {
      map['id_usuario_contraparte'] = Variable<String>(
        idUsuarioContraparte.value,
      );
    }
    if (nombrePersona.present) {
      map['nombre_persona'] = Variable<String>(nombrePersona.value);
    }
    if (descripcion.present) {
      map['descripcion'] = Variable<String>(descripcion.value);
    }
    if (montoOriginal.present) {
      map['monto_original'] = Variable<double>(montoOriginal.value);
    }
    if (saldoPendiente.present) {
      map['saldo_pendiente'] = Variable<double>(saldoPendiente.value);
    }
    if (interesesAcumulados.present) {
      map['intereses_acumulados'] = Variable<double>(interesesAcumulados.value);
    }
    if (moneda.present) {
      map['moneda'] = Variable<String>(moneda.value);
    }
    if (fechaPrestamo.present) {
      map['fecha_prestamo'] = Variable<String>(fechaPrestamo.value);
    }
    if (fechaVencimientoEsperada.present) {
      map['fecha_vencimiento_esperada'] = Variable<String>(
        fechaVencimientoEsperada.value,
      );
    }
    if (tasaInteres.present) {
      map['tasa_interes'] = Variable<double>(tasaInteres.value);
    }
    if (tipoTasa.present) {
      map['tipo_tasa'] = Variable<int>(tipoTasa.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<String>(creadoEn.value);
    }
    if (idTransaccionOrigen.present) {
      map['id_transaccion_origen'] = Variable<String>(
        idTransaccionOrigen.value,
      );
    }
    if (estado.present) {
      map['estado'] = Variable<int>(estado.value);
    }
    if (eliminadoEn.present) {
      map['eliminado_en'] = Variable<String>(eliminadoEn.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PrestamosCompanion(')
          ..write('id: $id, ')
          ..write('idUsuario: $idUsuario, ')
          ..write('pendienteSincronizar: $pendienteSincronizar, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('dado: $dado, ')
          ..write('idUsuarioContraparte: $idUsuarioContraparte, ')
          ..write('nombrePersona: $nombrePersona, ')
          ..write('descripcion: $descripcion, ')
          ..write('montoOriginal: $montoOriginal, ')
          ..write('saldoPendiente: $saldoPendiente, ')
          ..write('interesesAcumulados: $interesesAcumulados, ')
          ..write('moneda: $moneda, ')
          ..write('fechaPrestamo: $fechaPrestamo, ')
          ..write('fechaVencimientoEsperada: $fechaVencimientoEsperada, ')
          ..write('tasaInteres: $tasaInteres, ')
          ..write('tipoTasa: $tipoTasa, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('idTransaccionOrigen: $idTransaccionOrigen, ')
          ..write('estado: $estado, ')
          ..write('eliminadoEn: $eliminadoEn, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RecurrentesTable extends Recurrentes
    with TableInfo<$RecurrentesTable, Recurrente> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RecurrentesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idUsuarioMeta = const VerificationMeta(
    'idUsuario',
  );
  @override
  late final GeneratedColumn<String> idUsuario = GeneratedColumn<String>(
    'id_usuario',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pendienteSincronizarMeta =
      const VerificationMeta('pendienteSincronizar');
  @override
  late final GeneratedColumn<int> pendienteSincronizar = GeneratedColumn<int>(
    'pendiente_sincronizar',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _actualizadoEnMeta = const VerificationMeta(
    'actualizadoEn',
  );
  @override
  late final GeneratedColumn<String> actualizadoEn = GeneratedColumn<String>(
    'actualizado_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
    'nombre',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tipoMeta = const VerificationMeta('tipo');
  @override
  late final GeneratedColumn<int> tipo = GeneratedColumn<int>(
    'tipo',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _montoEstimadoMeta = const VerificationMeta(
    'montoEstimado',
  );
  @override
  late final GeneratedColumn<double> montoEstimado = GeneratedColumn<double>(
    'monto_estimado',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _montoUltimoReciboMeta = const VerificationMeta(
    'montoUltimoRecibo',
  );
  @override
  late final GeneratedColumn<double> montoUltimoRecibo =
      GeneratedColumn<double>(
        'monto_ultimo_recibo',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _monedaMeta = const VerificationMeta('moneda');
  @override
  late final GeneratedColumn<String> moneda = GeneratedColumn<String>(
    'moneda',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _frecuenciaTipoMeta = const VerificationMeta(
    'frecuenciaTipo',
  );
  @override
  late final GeneratedColumn<int> frecuenciaTipo = GeneratedColumn<int>(
    'frecuencia_tipo',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _frecuenciaIntervaloMeta =
      const VerificationMeta('frecuenciaIntervalo');
  @override
  late final GeneratedColumn<int> frecuenciaIntervalo = GeneratedColumn<int>(
    'frecuencia_intervalo',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _diaCobroEstimadoMeta = const VerificationMeta(
    'diaCobroEstimado',
  );
  @override
  late final GeneratedColumn<int> diaCobroEstimado = GeneratedColumn<int>(
    'dia_cobro_estimado',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fechaInicioMeta = const VerificationMeta(
    'fechaInicio',
  );
  @override
  late final GeneratedColumn<String> fechaInicio = GeneratedColumn<String>(
    'fecha_inicio',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fechaFinMeta = const VerificationMeta(
    'fechaFin',
  );
  @override
  late final GeneratedColumn<String> fechaFin = GeneratedColumn<String>(
    'fecha_fin',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fechaProximoPagoMeta = const VerificationMeta(
    'fechaProximoPago',
  );
  @override
  late final GeneratedColumn<String> fechaProximoPago = GeneratedColumn<String>(
    'fecha_proximo_pago',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _estadoMeta = const VerificationMeta('estado');
  @override
  late final GeneratedColumn<int> estado = GeneratedColumn<int>(
    'estado',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idCategoriaMeta = const VerificationMeta(
    'idCategoria',
  );
  @override
  late final GeneratedColumn<String> idCategoria = GeneratedColumn<String>(
    'id_categoria',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idCuentaCargoAutoMeta = const VerificationMeta(
    'idCuentaCargoAuto',
  );
  @override
  late final GeneratedColumn<String> idCuentaCargoAuto =
      GeneratedColumn<String>(
        'id_cuenta_cargo_auto',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _diasAvisoPrevioMeta = const VerificationMeta(
    'diasAvisoPrevio',
  );
  @override
  late final GeneratedColumn<int> diasAvisoPrevio = GeneratedColumn<int>(
    'dias_aviso_previo',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(3),
  );
  static const VerificationMeta _iconoMeta = const VerificationMeta('icono');
  @override
  late final GeneratedColumn<String> icono = GeneratedColumn<String>(
    'icono',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _esAutomaticoMeta = const VerificationMeta(
    'esAutomatico',
  );
  @override
  late final GeneratedColumn<bool> esAutomatico = GeneratedColumn<bool>(
    'es_automatico',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("es_automatico" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _activoMeta = const VerificationMeta('activo');
  @override
  late final GeneratedColumn<bool> activo = GeneratedColumn<bool>(
    'activo',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("activo" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _creadoEnMeta = const VerificationMeta(
    'creadoEn',
  );
  @override
  late final GeneratedColumn<String> creadoEn = GeneratedColumn<String>(
    'creado_en',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _eliminadoEnMeta = const VerificationMeta(
    'eliminadoEn',
  );
  @override
  late final GeneratedColumn<String> eliminadoEn = GeneratedColumn<String>(
    'eliminado_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    idUsuario,
    pendienteSincronizar,
    actualizadoEn,
    nombre,
    tipo,
    montoEstimado,
    montoUltimoRecibo,
    moneda,
    frecuenciaTipo,
    frecuenciaIntervalo,
    diaCobroEstimado,
    fechaInicio,
    fechaFin,
    fechaProximoPago,
    estado,
    idCategoria,
    idCuentaCargoAuto,
    diasAvisoPrevio,
    icono,
    esAutomatico,
    activo,
    creadoEn,
    eliminadoEn,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'recurrentes';
  @override
  VerificationContext validateIntegrity(
    Insertable<Recurrente> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('id_usuario')) {
      context.handle(
        _idUsuarioMeta,
        idUsuario.isAcceptableOrUnknown(data['id_usuario']!, _idUsuarioMeta),
      );
    }
    if (data.containsKey('pendiente_sincronizar')) {
      context.handle(
        _pendienteSincronizarMeta,
        pendienteSincronizar.isAcceptableOrUnknown(
          data['pendiente_sincronizar']!,
          _pendienteSincronizarMeta,
        ),
      );
    }
    if (data.containsKey('actualizado_en')) {
      context.handle(
        _actualizadoEnMeta,
        actualizadoEn.isAcceptableOrUnknown(
          data['actualizado_en']!,
          _actualizadoEnMeta,
        ),
      );
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('tipo')) {
      context.handle(
        _tipoMeta,
        tipo.isAcceptableOrUnknown(data['tipo']!, _tipoMeta),
      );
    } else if (isInserting) {
      context.missing(_tipoMeta);
    }
    if (data.containsKey('monto_estimado')) {
      context.handle(
        _montoEstimadoMeta,
        montoEstimado.isAcceptableOrUnknown(
          data['monto_estimado']!,
          _montoEstimadoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_montoEstimadoMeta);
    }
    if (data.containsKey('monto_ultimo_recibo')) {
      context.handle(
        _montoUltimoReciboMeta,
        montoUltimoRecibo.isAcceptableOrUnknown(
          data['monto_ultimo_recibo']!,
          _montoUltimoReciboMeta,
        ),
      );
    }
    if (data.containsKey('moneda')) {
      context.handle(
        _monedaMeta,
        moneda.isAcceptableOrUnknown(data['moneda']!, _monedaMeta),
      );
    } else if (isInserting) {
      context.missing(_monedaMeta);
    }
    if (data.containsKey('frecuencia_tipo')) {
      context.handle(
        _frecuenciaTipoMeta,
        frecuenciaTipo.isAcceptableOrUnknown(
          data['frecuencia_tipo']!,
          _frecuenciaTipoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_frecuenciaTipoMeta);
    }
    if (data.containsKey('frecuencia_intervalo')) {
      context.handle(
        _frecuenciaIntervaloMeta,
        frecuenciaIntervalo.isAcceptableOrUnknown(
          data['frecuencia_intervalo']!,
          _frecuenciaIntervaloMeta,
        ),
      );
    }
    if (data.containsKey('dia_cobro_estimado')) {
      context.handle(
        _diaCobroEstimadoMeta,
        diaCobroEstimado.isAcceptableOrUnknown(
          data['dia_cobro_estimado']!,
          _diaCobroEstimadoMeta,
        ),
      );
    }
    if (data.containsKey('fecha_inicio')) {
      context.handle(
        _fechaInicioMeta,
        fechaInicio.isAcceptableOrUnknown(
          data['fecha_inicio']!,
          _fechaInicioMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_fechaInicioMeta);
    }
    if (data.containsKey('fecha_fin')) {
      context.handle(
        _fechaFinMeta,
        fechaFin.isAcceptableOrUnknown(data['fecha_fin']!, _fechaFinMeta),
      );
    }
    if (data.containsKey('fecha_proximo_pago')) {
      context.handle(
        _fechaProximoPagoMeta,
        fechaProximoPago.isAcceptableOrUnknown(
          data['fecha_proximo_pago']!,
          _fechaProximoPagoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_fechaProximoPagoMeta);
    }
    if (data.containsKey('estado')) {
      context.handle(
        _estadoMeta,
        estado.isAcceptableOrUnknown(data['estado']!, _estadoMeta),
      );
    } else if (isInserting) {
      context.missing(_estadoMeta);
    }
    if (data.containsKey('id_categoria')) {
      context.handle(
        _idCategoriaMeta,
        idCategoria.isAcceptableOrUnknown(
          data['id_categoria']!,
          _idCategoriaMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_idCategoriaMeta);
    }
    if (data.containsKey('id_cuenta_cargo_auto')) {
      context.handle(
        _idCuentaCargoAutoMeta,
        idCuentaCargoAuto.isAcceptableOrUnknown(
          data['id_cuenta_cargo_auto']!,
          _idCuentaCargoAutoMeta,
        ),
      );
    }
    if (data.containsKey('dias_aviso_previo')) {
      context.handle(
        _diasAvisoPrevioMeta,
        diasAvisoPrevio.isAcceptableOrUnknown(
          data['dias_aviso_previo']!,
          _diasAvisoPrevioMeta,
        ),
      );
    }
    if (data.containsKey('icono')) {
      context.handle(
        _iconoMeta,
        icono.isAcceptableOrUnknown(data['icono']!, _iconoMeta),
      );
    } else if (isInserting) {
      context.missing(_iconoMeta);
    }
    if (data.containsKey('es_automatico')) {
      context.handle(
        _esAutomaticoMeta,
        esAutomatico.isAcceptableOrUnknown(
          data['es_automatico']!,
          _esAutomaticoMeta,
        ),
      );
    }
    if (data.containsKey('activo')) {
      context.handle(
        _activoMeta,
        activo.isAcceptableOrUnknown(data['activo']!, _activoMeta),
      );
    }
    if (data.containsKey('creado_en')) {
      context.handle(
        _creadoEnMeta,
        creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta),
      );
    } else if (isInserting) {
      context.missing(_creadoEnMeta);
    }
    if (data.containsKey('eliminado_en')) {
      context.handle(
        _eliminadoEnMeta,
        eliminadoEn.isAcceptableOrUnknown(
          data['eliminado_en']!,
          _eliminadoEnMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Recurrente map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Recurrente(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      idUsuario: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_usuario'],
      ),
      pendienteSincronizar: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pendiente_sincronizar'],
      ),
      actualizadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}actualizado_en'],
      ),
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      )!,
      tipo: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tipo'],
      )!,
      montoEstimado: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}monto_estimado'],
      )!,
      montoUltimoRecibo: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}monto_ultimo_recibo'],
      ),
      moneda: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}moneda'],
      )!,
      frecuenciaTipo: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}frecuencia_tipo'],
      )!,
      frecuenciaIntervalo: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}frecuencia_intervalo'],
      ),
      diaCobroEstimado: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dia_cobro_estimado'],
      ),
      fechaInicio: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fecha_inicio'],
      )!,
      fechaFin: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fecha_fin'],
      ),
      fechaProximoPago: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fecha_proximo_pago'],
      )!,
      estado: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}estado'],
      )!,
      idCategoria: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_categoria'],
      )!,
      idCuentaCargoAuto: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_cuenta_cargo_auto'],
      ),
      diasAvisoPrevio: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dias_aviso_previo'],
      ),
      icono: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icono'],
      )!,
      esAutomatico: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}es_automatico'],
      )!,
      activo: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}activo'],
      )!,
      creadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}creado_en'],
      )!,
      eliminadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}eliminado_en'],
      ),
    );
  }

  @override
  $RecurrentesTable createAlias(String alias) {
    return $RecurrentesTable(attachedDatabase, alias);
  }
}

class Recurrente extends DataClass implements Insertable<Recurrente> {
  final String id;
  final String? idUsuario;
  final int? pendienteSincronizar;
  final String? actualizadoEn;
  final String nombre;
  final int tipo;
  final double montoEstimado;
  final double? montoUltimoRecibo;
  final String moneda;
  final int frecuenciaTipo;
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
  const Recurrente({
    required this.id,
    this.idUsuario,
    this.pendienteSincronizar,
    this.actualizadoEn,
    required this.nombre,
    required this.tipo,
    required this.montoEstimado,
    this.montoUltimoRecibo,
    required this.moneda,
    required this.frecuenciaTipo,
    this.frecuenciaIntervalo,
    this.diaCobroEstimado,
    required this.fechaInicio,
    this.fechaFin,
    required this.fechaProximoPago,
    required this.estado,
    required this.idCategoria,
    this.idCuentaCargoAuto,
    this.diasAvisoPrevio,
    required this.icono,
    required this.esAutomatico,
    required this.activo,
    required this.creadoEn,
    this.eliminadoEn,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || idUsuario != null) {
      map['id_usuario'] = Variable<String>(idUsuario);
    }
    if (!nullToAbsent || pendienteSincronizar != null) {
      map['pendiente_sincronizar'] = Variable<int>(pendienteSincronizar);
    }
    if (!nullToAbsent || actualizadoEn != null) {
      map['actualizado_en'] = Variable<String>(actualizadoEn);
    }
    map['nombre'] = Variable<String>(nombre);
    map['tipo'] = Variable<int>(tipo);
    map['monto_estimado'] = Variable<double>(montoEstimado);
    if (!nullToAbsent || montoUltimoRecibo != null) {
      map['monto_ultimo_recibo'] = Variable<double>(montoUltimoRecibo);
    }
    map['moneda'] = Variable<String>(moneda);
    map['frecuencia_tipo'] = Variable<int>(frecuenciaTipo);
    if (!nullToAbsent || frecuenciaIntervalo != null) {
      map['frecuencia_intervalo'] = Variable<int>(frecuenciaIntervalo);
    }
    if (!nullToAbsent || diaCobroEstimado != null) {
      map['dia_cobro_estimado'] = Variable<int>(diaCobroEstimado);
    }
    map['fecha_inicio'] = Variable<String>(fechaInicio);
    if (!nullToAbsent || fechaFin != null) {
      map['fecha_fin'] = Variable<String>(fechaFin);
    }
    map['fecha_proximo_pago'] = Variable<String>(fechaProximoPago);
    map['estado'] = Variable<int>(estado);
    map['id_categoria'] = Variable<String>(idCategoria);
    if (!nullToAbsent || idCuentaCargoAuto != null) {
      map['id_cuenta_cargo_auto'] = Variable<String>(idCuentaCargoAuto);
    }
    if (!nullToAbsent || diasAvisoPrevio != null) {
      map['dias_aviso_previo'] = Variable<int>(diasAvisoPrevio);
    }
    map['icono'] = Variable<String>(icono);
    map['es_automatico'] = Variable<bool>(esAutomatico);
    map['activo'] = Variable<bool>(activo);
    map['creado_en'] = Variable<String>(creadoEn);
    if (!nullToAbsent || eliminadoEn != null) {
      map['eliminado_en'] = Variable<String>(eliminadoEn);
    }
    return map;
  }

  RecurrentesCompanion toCompanion(bool nullToAbsent) {
    return RecurrentesCompanion(
      id: Value(id),
      idUsuario: idUsuario == null && nullToAbsent
          ? const Value.absent()
          : Value(idUsuario),
      pendienteSincronizar: pendienteSincronizar == null && nullToAbsent
          ? const Value.absent()
          : Value(pendienteSincronizar),
      actualizadoEn: actualizadoEn == null && nullToAbsent
          ? const Value.absent()
          : Value(actualizadoEn),
      nombre: Value(nombre),
      tipo: Value(tipo),
      montoEstimado: Value(montoEstimado),
      montoUltimoRecibo: montoUltimoRecibo == null && nullToAbsent
          ? const Value.absent()
          : Value(montoUltimoRecibo),
      moneda: Value(moneda),
      frecuenciaTipo: Value(frecuenciaTipo),
      frecuenciaIntervalo: frecuenciaIntervalo == null && nullToAbsent
          ? const Value.absent()
          : Value(frecuenciaIntervalo),
      diaCobroEstimado: diaCobroEstimado == null && nullToAbsent
          ? const Value.absent()
          : Value(diaCobroEstimado),
      fechaInicio: Value(fechaInicio),
      fechaFin: fechaFin == null && nullToAbsent
          ? const Value.absent()
          : Value(fechaFin),
      fechaProximoPago: Value(fechaProximoPago),
      estado: Value(estado),
      idCategoria: Value(idCategoria),
      idCuentaCargoAuto: idCuentaCargoAuto == null && nullToAbsent
          ? const Value.absent()
          : Value(idCuentaCargoAuto),
      diasAvisoPrevio: diasAvisoPrevio == null && nullToAbsent
          ? const Value.absent()
          : Value(diasAvisoPrevio),
      icono: Value(icono),
      esAutomatico: Value(esAutomatico),
      activo: Value(activo),
      creadoEn: Value(creadoEn),
      eliminadoEn: eliminadoEn == null && nullToAbsent
          ? const Value.absent()
          : Value(eliminadoEn),
    );
  }

  factory Recurrente.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Recurrente(
      id: serializer.fromJson<String>(json['id']),
      idUsuario: serializer.fromJson<String?>(json['idUsuario']),
      pendienteSincronizar: serializer.fromJson<int?>(
        json['pendienteSincronizar'],
      ),
      actualizadoEn: serializer.fromJson<String?>(json['actualizadoEn']),
      nombre: serializer.fromJson<String>(json['nombre']),
      tipo: serializer.fromJson<int>(json['tipo']),
      montoEstimado: serializer.fromJson<double>(json['montoEstimado']),
      montoUltimoRecibo: serializer.fromJson<double?>(
        json['montoUltimoRecibo'],
      ),
      moneda: serializer.fromJson<String>(json['moneda']),
      frecuenciaTipo: serializer.fromJson<int>(json['frecuenciaTipo']),
      frecuenciaIntervalo: serializer.fromJson<int?>(
        json['frecuenciaIntervalo'],
      ),
      diaCobroEstimado: serializer.fromJson<int?>(json['diaCobroEstimado']),
      fechaInicio: serializer.fromJson<String>(json['fechaInicio']),
      fechaFin: serializer.fromJson<String?>(json['fechaFin']),
      fechaProximoPago: serializer.fromJson<String>(json['fechaProximoPago']),
      estado: serializer.fromJson<int>(json['estado']),
      idCategoria: serializer.fromJson<String>(json['idCategoria']),
      idCuentaCargoAuto: serializer.fromJson<String?>(
        json['idCuentaCargoAuto'],
      ),
      diasAvisoPrevio: serializer.fromJson<int?>(json['diasAvisoPrevio']),
      icono: serializer.fromJson<String>(json['icono']),
      esAutomatico: serializer.fromJson<bool>(json['esAutomatico']),
      activo: serializer.fromJson<bool>(json['activo']),
      creadoEn: serializer.fromJson<String>(json['creadoEn']),
      eliminadoEn: serializer.fromJson<String?>(json['eliminadoEn']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'idUsuario': serializer.toJson<String?>(idUsuario),
      'pendienteSincronizar': serializer.toJson<int?>(pendienteSincronizar),
      'actualizadoEn': serializer.toJson<String?>(actualizadoEn),
      'nombre': serializer.toJson<String>(nombre),
      'tipo': serializer.toJson<int>(tipo),
      'montoEstimado': serializer.toJson<double>(montoEstimado),
      'montoUltimoRecibo': serializer.toJson<double?>(montoUltimoRecibo),
      'moneda': serializer.toJson<String>(moneda),
      'frecuenciaTipo': serializer.toJson<int>(frecuenciaTipo),
      'frecuenciaIntervalo': serializer.toJson<int?>(frecuenciaIntervalo),
      'diaCobroEstimado': serializer.toJson<int?>(diaCobroEstimado),
      'fechaInicio': serializer.toJson<String>(fechaInicio),
      'fechaFin': serializer.toJson<String?>(fechaFin),
      'fechaProximoPago': serializer.toJson<String>(fechaProximoPago),
      'estado': serializer.toJson<int>(estado),
      'idCategoria': serializer.toJson<String>(idCategoria),
      'idCuentaCargoAuto': serializer.toJson<String?>(idCuentaCargoAuto),
      'diasAvisoPrevio': serializer.toJson<int?>(diasAvisoPrevio),
      'icono': serializer.toJson<String>(icono),
      'esAutomatico': serializer.toJson<bool>(esAutomatico),
      'activo': serializer.toJson<bool>(activo),
      'creadoEn': serializer.toJson<String>(creadoEn),
      'eliminadoEn': serializer.toJson<String?>(eliminadoEn),
    };
  }

  Recurrente copyWith({
    String? id,
    Value<String?> idUsuario = const Value.absent(),
    Value<int?> pendienteSincronizar = const Value.absent(),
    Value<String?> actualizadoEn = const Value.absent(),
    String? nombre,
    int? tipo,
    double? montoEstimado,
    Value<double?> montoUltimoRecibo = const Value.absent(),
    String? moneda,
    int? frecuenciaTipo,
    Value<int?> frecuenciaIntervalo = const Value.absent(),
    Value<int?> diaCobroEstimado = const Value.absent(),
    String? fechaInicio,
    Value<String?> fechaFin = const Value.absent(),
    String? fechaProximoPago,
    int? estado,
    String? idCategoria,
    Value<String?> idCuentaCargoAuto = const Value.absent(),
    Value<int?> diasAvisoPrevio = const Value.absent(),
    String? icono,
    bool? esAutomatico,
    bool? activo,
    String? creadoEn,
    Value<String?> eliminadoEn = const Value.absent(),
  }) => Recurrente(
    id: id ?? this.id,
    idUsuario: idUsuario.present ? idUsuario.value : this.idUsuario,
    pendienteSincronizar: pendienteSincronizar.present
        ? pendienteSincronizar.value
        : this.pendienteSincronizar,
    actualizadoEn: actualizadoEn.present
        ? actualizadoEn.value
        : this.actualizadoEn,
    nombre: nombre ?? this.nombre,
    tipo: tipo ?? this.tipo,
    montoEstimado: montoEstimado ?? this.montoEstimado,
    montoUltimoRecibo: montoUltimoRecibo.present
        ? montoUltimoRecibo.value
        : this.montoUltimoRecibo,
    moneda: moneda ?? this.moneda,
    frecuenciaTipo: frecuenciaTipo ?? this.frecuenciaTipo,
    frecuenciaIntervalo: frecuenciaIntervalo.present
        ? frecuenciaIntervalo.value
        : this.frecuenciaIntervalo,
    diaCobroEstimado: diaCobroEstimado.present
        ? diaCobroEstimado.value
        : this.diaCobroEstimado,
    fechaInicio: fechaInicio ?? this.fechaInicio,
    fechaFin: fechaFin.present ? fechaFin.value : this.fechaFin,
    fechaProximoPago: fechaProximoPago ?? this.fechaProximoPago,
    estado: estado ?? this.estado,
    idCategoria: idCategoria ?? this.idCategoria,
    idCuentaCargoAuto: idCuentaCargoAuto.present
        ? idCuentaCargoAuto.value
        : this.idCuentaCargoAuto,
    diasAvisoPrevio: diasAvisoPrevio.present
        ? diasAvisoPrevio.value
        : this.diasAvisoPrevio,
    icono: icono ?? this.icono,
    esAutomatico: esAutomatico ?? this.esAutomatico,
    activo: activo ?? this.activo,
    creadoEn: creadoEn ?? this.creadoEn,
    eliminadoEn: eliminadoEn.present ? eliminadoEn.value : this.eliminadoEn,
  );
  Recurrente copyWithCompanion(RecurrentesCompanion data) {
    return Recurrente(
      id: data.id.present ? data.id.value : this.id,
      idUsuario: data.idUsuario.present ? data.idUsuario.value : this.idUsuario,
      pendienteSincronizar: data.pendienteSincronizar.present
          ? data.pendienteSincronizar.value
          : this.pendienteSincronizar,
      actualizadoEn: data.actualizadoEn.present
          ? data.actualizadoEn.value
          : this.actualizadoEn,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      tipo: data.tipo.present ? data.tipo.value : this.tipo,
      montoEstimado: data.montoEstimado.present
          ? data.montoEstimado.value
          : this.montoEstimado,
      montoUltimoRecibo: data.montoUltimoRecibo.present
          ? data.montoUltimoRecibo.value
          : this.montoUltimoRecibo,
      moneda: data.moneda.present ? data.moneda.value : this.moneda,
      frecuenciaTipo: data.frecuenciaTipo.present
          ? data.frecuenciaTipo.value
          : this.frecuenciaTipo,
      frecuenciaIntervalo: data.frecuenciaIntervalo.present
          ? data.frecuenciaIntervalo.value
          : this.frecuenciaIntervalo,
      diaCobroEstimado: data.diaCobroEstimado.present
          ? data.diaCobroEstimado.value
          : this.diaCobroEstimado,
      fechaInicio: data.fechaInicio.present
          ? data.fechaInicio.value
          : this.fechaInicio,
      fechaFin: data.fechaFin.present ? data.fechaFin.value : this.fechaFin,
      fechaProximoPago: data.fechaProximoPago.present
          ? data.fechaProximoPago.value
          : this.fechaProximoPago,
      estado: data.estado.present ? data.estado.value : this.estado,
      idCategoria: data.idCategoria.present
          ? data.idCategoria.value
          : this.idCategoria,
      idCuentaCargoAuto: data.idCuentaCargoAuto.present
          ? data.idCuentaCargoAuto.value
          : this.idCuentaCargoAuto,
      diasAvisoPrevio: data.diasAvisoPrevio.present
          ? data.diasAvisoPrevio.value
          : this.diasAvisoPrevio,
      icono: data.icono.present ? data.icono.value : this.icono,
      esAutomatico: data.esAutomatico.present
          ? data.esAutomatico.value
          : this.esAutomatico,
      activo: data.activo.present ? data.activo.value : this.activo,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
      eliminadoEn: data.eliminadoEn.present
          ? data.eliminadoEn.value
          : this.eliminadoEn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Recurrente(')
          ..write('id: $id, ')
          ..write('idUsuario: $idUsuario, ')
          ..write('pendienteSincronizar: $pendienteSincronizar, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('nombre: $nombre, ')
          ..write('tipo: $tipo, ')
          ..write('montoEstimado: $montoEstimado, ')
          ..write('montoUltimoRecibo: $montoUltimoRecibo, ')
          ..write('moneda: $moneda, ')
          ..write('frecuenciaTipo: $frecuenciaTipo, ')
          ..write('frecuenciaIntervalo: $frecuenciaIntervalo, ')
          ..write('diaCobroEstimado: $diaCobroEstimado, ')
          ..write('fechaInicio: $fechaInicio, ')
          ..write('fechaFin: $fechaFin, ')
          ..write('fechaProximoPago: $fechaProximoPago, ')
          ..write('estado: $estado, ')
          ..write('idCategoria: $idCategoria, ')
          ..write('idCuentaCargoAuto: $idCuentaCargoAuto, ')
          ..write('diasAvisoPrevio: $diasAvisoPrevio, ')
          ..write('icono: $icono, ')
          ..write('esAutomatico: $esAutomatico, ')
          ..write('activo: $activo, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('eliminadoEn: $eliminadoEn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    idUsuario,
    pendienteSincronizar,
    actualizadoEn,
    nombre,
    tipo,
    montoEstimado,
    montoUltimoRecibo,
    moneda,
    frecuenciaTipo,
    frecuenciaIntervalo,
    diaCobroEstimado,
    fechaInicio,
    fechaFin,
    fechaProximoPago,
    estado,
    idCategoria,
    idCuentaCargoAuto,
    diasAvisoPrevio,
    icono,
    esAutomatico,
    activo,
    creadoEn,
    eliminadoEn,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Recurrente &&
          other.id == this.id &&
          other.idUsuario == this.idUsuario &&
          other.pendienteSincronizar == this.pendienteSincronizar &&
          other.actualizadoEn == this.actualizadoEn &&
          other.nombre == this.nombre &&
          other.tipo == this.tipo &&
          other.montoEstimado == this.montoEstimado &&
          other.montoUltimoRecibo == this.montoUltimoRecibo &&
          other.moneda == this.moneda &&
          other.frecuenciaTipo == this.frecuenciaTipo &&
          other.frecuenciaIntervalo == this.frecuenciaIntervalo &&
          other.diaCobroEstimado == this.diaCobroEstimado &&
          other.fechaInicio == this.fechaInicio &&
          other.fechaFin == this.fechaFin &&
          other.fechaProximoPago == this.fechaProximoPago &&
          other.estado == this.estado &&
          other.idCategoria == this.idCategoria &&
          other.idCuentaCargoAuto == this.idCuentaCargoAuto &&
          other.diasAvisoPrevio == this.diasAvisoPrevio &&
          other.icono == this.icono &&
          other.esAutomatico == this.esAutomatico &&
          other.activo == this.activo &&
          other.creadoEn == this.creadoEn &&
          other.eliminadoEn == this.eliminadoEn);
}

class RecurrentesCompanion extends UpdateCompanion<Recurrente> {
  final Value<String> id;
  final Value<String?> idUsuario;
  final Value<int?> pendienteSincronizar;
  final Value<String?> actualizadoEn;
  final Value<String> nombre;
  final Value<int> tipo;
  final Value<double> montoEstimado;
  final Value<double?> montoUltimoRecibo;
  final Value<String> moneda;
  final Value<int> frecuenciaTipo;
  final Value<int?> frecuenciaIntervalo;
  final Value<int?> diaCobroEstimado;
  final Value<String> fechaInicio;
  final Value<String?> fechaFin;
  final Value<String> fechaProximoPago;
  final Value<int> estado;
  final Value<String> idCategoria;
  final Value<String?> idCuentaCargoAuto;
  final Value<int?> diasAvisoPrevio;
  final Value<String> icono;
  final Value<bool> esAutomatico;
  final Value<bool> activo;
  final Value<String> creadoEn;
  final Value<String?> eliminadoEn;
  final Value<int> rowid;
  const RecurrentesCompanion({
    this.id = const Value.absent(),
    this.idUsuario = const Value.absent(),
    this.pendienteSincronizar = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.nombre = const Value.absent(),
    this.tipo = const Value.absent(),
    this.montoEstimado = const Value.absent(),
    this.montoUltimoRecibo = const Value.absent(),
    this.moneda = const Value.absent(),
    this.frecuenciaTipo = const Value.absent(),
    this.frecuenciaIntervalo = const Value.absent(),
    this.diaCobroEstimado = const Value.absent(),
    this.fechaInicio = const Value.absent(),
    this.fechaFin = const Value.absent(),
    this.fechaProximoPago = const Value.absent(),
    this.estado = const Value.absent(),
    this.idCategoria = const Value.absent(),
    this.idCuentaCargoAuto = const Value.absent(),
    this.diasAvisoPrevio = const Value.absent(),
    this.icono = const Value.absent(),
    this.esAutomatico = const Value.absent(),
    this.activo = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.eliminadoEn = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RecurrentesCompanion.insert({
    required String id,
    this.idUsuario = const Value.absent(),
    this.pendienteSincronizar = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    required String nombre,
    required int tipo,
    required double montoEstimado,
    this.montoUltimoRecibo = const Value.absent(),
    required String moneda,
    required int frecuenciaTipo,
    this.frecuenciaIntervalo = const Value.absent(),
    this.diaCobroEstimado = const Value.absent(),
    required String fechaInicio,
    this.fechaFin = const Value.absent(),
    required String fechaProximoPago,
    required int estado,
    required String idCategoria,
    this.idCuentaCargoAuto = const Value.absent(),
    this.diasAvisoPrevio = const Value.absent(),
    required String icono,
    this.esAutomatico = const Value.absent(),
    this.activo = const Value.absent(),
    required String creadoEn,
    this.eliminadoEn = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       nombre = Value(nombre),
       tipo = Value(tipo),
       montoEstimado = Value(montoEstimado),
       moneda = Value(moneda),
       frecuenciaTipo = Value(frecuenciaTipo),
       fechaInicio = Value(fechaInicio),
       fechaProximoPago = Value(fechaProximoPago),
       estado = Value(estado),
       idCategoria = Value(idCategoria),
       icono = Value(icono),
       creadoEn = Value(creadoEn);
  static Insertable<Recurrente> custom({
    Expression<String>? id,
    Expression<String>? idUsuario,
    Expression<int>? pendienteSincronizar,
    Expression<String>? actualizadoEn,
    Expression<String>? nombre,
    Expression<int>? tipo,
    Expression<double>? montoEstimado,
    Expression<double>? montoUltimoRecibo,
    Expression<String>? moneda,
    Expression<int>? frecuenciaTipo,
    Expression<int>? frecuenciaIntervalo,
    Expression<int>? diaCobroEstimado,
    Expression<String>? fechaInicio,
    Expression<String>? fechaFin,
    Expression<String>? fechaProximoPago,
    Expression<int>? estado,
    Expression<String>? idCategoria,
    Expression<String>? idCuentaCargoAuto,
    Expression<int>? diasAvisoPrevio,
    Expression<String>? icono,
    Expression<bool>? esAutomatico,
    Expression<bool>? activo,
    Expression<String>? creadoEn,
    Expression<String>? eliminadoEn,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (idUsuario != null) 'id_usuario': idUsuario,
      if (pendienteSincronizar != null)
        'pendiente_sincronizar': pendienteSincronizar,
      if (actualizadoEn != null) 'actualizado_en': actualizadoEn,
      if (nombre != null) 'nombre': nombre,
      if (tipo != null) 'tipo': tipo,
      if (montoEstimado != null) 'monto_estimado': montoEstimado,
      if (montoUltimoRecibo != null) 'monto_ultimo_recibo': montoUltimoRecibo,
      if (moneda != null) 'moneda': moneda,
      if (frecuenciaTipo != null) 'frecuencia_tipo': frecuenciaTipo,
      if (frecuenciaIntervalo != null)
        'frecuencia_intervalo': frecuenciaIntervalo,
      if (diaCobroEstimado != null) 'dia_cobro_estimado': diaCobroEstimado,
      if (fechaInicio != null) 'fecha_inicio': fechaInicio,
      if (fechaFin != null) 'fecha_fin': fechaFin,
      if (fechaProximoPago != null) 'fecha_proximo_pago': fechaProximoPago,
      if (estado != null) 'estado': estado,
      if (idCategoria != null) 'id_categoria': idCategoria,
      if (idCuentaCargoAuto != null) 'id_cuenta_cargo_auto': idCuentaCargoAuto,
      if (diasAvisoPrevio != null) 'dias_aviso_previo': diasAvisoPrevio,
      if (icono != null) 'icono': icono,
      if (esAutomatico != null) 'es_automatico': esAutomatico,
      if (activo != null) 'activo': activo,
      if (creadoEn != null) 'creado_en': creadoEn,
      if (eliminadoEn != null) 'eliminado_en': eliminadoEn,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RecurrentesCompanion copyWith({
    Value<String>? id,
    Value<String?>? idUsuario,
    Value<int?>? pendienteSincronizar,
    Value<String?>? actualizadoEn,
    Value<String>? nombre,
    Value<int>? tipo,
    Value<double>? montoEstimado,
    Value<double?>? montoUltimoRecibo,
    Value<String>? moneda,
    Value<int>? frecuenciaTipo,
    Value<int?>? frecuenciaIntervalo,
    Value<int?>? diaCobroEstimado,
    Value<String>? fechaInicio,
    Value<String?>? fechaFin,
    Value<String>? fechaProximoPago,
    Value<int>? estado,
    Value<String>? idCategoria,
    Value<String?>? idCuentaCargoAuto,
    Value<int?>? diasAvisoPrevio,
    Value<String>? icono,
    Value<bool>? esAutomatico,
    Value<bool>? activo,
    Value<String>? creadoEn,
    Value<String?>? eliminadoEn,
    Value<int>? rowid,
  }) {
    return RecurrentesCompanion(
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
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (idUsuario.present) {
      map['id_usuario'] = Variable<String>(idUsuario.value);
    }
    if (pendienteSincronizar.present) {
      map['pendiente_sincronizar'] = Variable<int>(pendienteSincronizar.value);
    }
    if (actualizadoEn.present) {
      map['actualizado_en'] = Variable<String>(actualizadoEn.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (tipo.present) {
      map['tipo'] = Variable<int>(tipo.value);
    }
    if (montoEstimado.present) {
      map['monto_estimado'] = Variable<double>(montoEstimado.value);
    }
    if (montoUltimoRecibo.present) {
      map['monto_ultimo_recibo'] = Variable<double>(montoUltimoRecibo.value);
    }
    if (moneda.present) {
      map['moneda'] = Variable<String>(moneda.value);
    }
    if (frecuenciaTipo.present) {
      map['frecuencia_tipo'] = Variable<int>(frecuenciaTipo.value);
    }
    if (frecuenciaIntervalo.present) {
      map['frecuencia_intervalo'] = Variable<int>(frecuenciaIntervalo.value);
    }
    if (diaCobroEstimado.present) {
      map['dia_cobro_estimado'] = Variable<int>(diaCobroEstimado.value);
    }
    if (fechaInicio.present) {
      map['fecha_inicio'] = Variable<String>(fechaInicio.value);
    }
    if (fechaFin.present) {
      map['fecha_fin'] = Variable<String>(fechaFin.value);
    }
    if (fechaProximoPago.present) {
      map['fecha_proximo_pago'] = Variable<String>(fechaProximoPago.value);
    }
    if (estado.present) {
      map['estado'] = Variable<int>(estado.value);
    }
    if (idCategoria.present) {
      map['id_categoria'] = Variable<String>(idCategoria.value);
    }
    if (idCuentaCargoAuto.present) {
      map['id_cuenta_cargo_auto'] = Variable<String>(idCuentaCargoAuto.value);
    }
    if (diasAvisoPrevio.present) {
      map['dias_aviso_previo'] = Variable<int>(diasAvisoPrevio.value);
    }
    if (icono.present) {
      map['icono'] = Variable<String>(icono.value);
    }
    if (esAutomatico.present) {
      map['es_automatico'] = Variable<bool>(esAutomatico.value);
    }
    if (activo.present) {
      map['activo'] = Variable<bool>(activo.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<String>(creadoEn.value);
    }
    if (eliminadoEn.present) {
      map['eliminado_en'] = Variable<String>(eliminadoEn.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RecurrentesCompanion(')
          ..write('id: $id, ')
          ..write('idUsuario: $idUsuario, ')
          ..write('pendienteSincronizar: $pendienteSincronizar, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('nombre: $nombre, ')
          ..write('tipo: $tipo, ')
          ..write('montoEstimado: $montoEstimado, ')
          ..write('montoUltimoRecibo: $montoUltimoRecibo, ')
          ..write('moneda: $moneda, ')
          ..write('frecuenciaTipo: $frecuenciaTipo, ')
          ..write('frecuenciaIntervalo: $frecuenciaIntervalo, ')
          ..write('diaCobroEstimado: $diaCobroEstimado, ')
          ..write('fechaInicio: $fechaInicio, ')
          ..write('fechaFin: $fechaFin, ')
          ..write('fechaProximoPago: $fechaProximoPago, ')
          ..write('estado: $estado, ')
          ..write('idCategoria: $idCategoria, ')
          ..write('idCuentaCargoAuto: $idCuentaCargoAuto, ')
          ..write('diasAvisoPrevio: $diasAvisoPrevio, ')
          ..write('icono: $icono, ')
          ..write('esAutomatico: $esAutomatico, ')
          ..write('activo: $activo, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('eliminadoEn: $eliminadoEn, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MetasTable extends Metas with TableInfo<$MetasTable, Meta> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MetasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idUsuarioMeta = const VerificationMeta(
    'idUsuario',
  );
  @override
  late final GeneratedColumn<String> idUsuario = GeneratedColumn<String>(
    'id_usuario',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pendienteSincronizarMeta =
      const VerificationMeta('pendienteSincronizar');
  @override
  late final GeneratedColumn<int> pendienteSincronizar = GeneratedColumn<int>(
    'pendiente_sincronizar',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _actualizadoEnMeta = const VerificationMeta(
    'actualizadoEn',
  );
  @override
  late final GeneratedColumn<String> actualizadoEn = GeneratedColumn<String>(
    'actualizado_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
    'nombre',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _montoObjetivoMeta = const VerificationMeta(
    'montoObjetivo',
  );
  @override
  late final GeneratedColumn<double> montoObjetivo = GeneratedColumn<double>(
    'monto_objetivo',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _montoActualMeta = const VerificationMeta(
    'montoActual',
  );
  @override
  late final GeneratedColumn<double> montoActual = GeneratedColumn<double>(
    'monto_actual',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _monedaMeta = const VerificationMeta('moneda');
  @override
  late final GeneratedColumn<String> moneda = GeneratedColumn<String>(
    'moneda',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fechaLimiteMeta = const VerificationMeta(
    'fechaLimite',
  );
  @override
  late final GeneratedColumn<String> fechaLimite = GeneratedColumn<String>(
    'fecha_limite',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _iconoMeta = const VerificationMeta('icono');
  @override
  late final GeneratedColumn<String> icono = GeneratedColumn<String>(
    'icono',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _creadoEnMeta = const VerificationMeta(
    'creadoEn',
  );
  @override
  late final GeneratedColumn<String> creadoEn = GeneratedColumn<String>(
    'creado_en',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _eliminadoEnMeta = const VerificationMeta(
    'eliminadoEn',
  );
  @override
  late final GeneratedColumn<String> eliminadoEn = GeneratedColumn<String>(
    'eliminado_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    idUsuario,
    pendienteSincronizar,
    actualizadoEn,
    nombre,
    montoObjetivo,
    montoActual,
    moneda,
    fechaLimite,
    icono,
    creadoEn,
    eliminadoEn,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'metas';
  @override
  VerificationContext validateIntegrity(
    Insertable<Meta> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('id_usuario')) {
      context.handle(
        _idUsuarioMeta,
        idUsuario.isAcceptableOrUnknown(data['id_usuario']!, _idUsuarioMeta),
      );
    }
    if (data.containsKey('pendiente_sincronizar')) {
      context.handle(
        _pendienteSincronizarMeta,
        pendienteSincronizar.isAcceptableOrUnknown(
          data['pendiente_sincronizar']!,
          _pendienteSincronizarMeta,
        ),
      );
    }
    if (data.containsKey('actualizado_en')) {
      context.handle(
        _actualizadoEnMeta,
        actualizadoEn.isAcceptableOrUnknown(
          data['actualizado_en']!,
          _actualizadoEnMeta,
        ),
      );
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('monto_objetivo')) {
      context.handle(
        _montoObjetivoMeta,
        montoObjetivo.isAcceptableOrUnknown(
          data['monto_objetivo']!,
          _montoObjetivoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_montoObjetivoMeta);
    }
    if (data.containsKey('monto_actual')) {
      context.handle(
        _montoActualMeta,
        montoActual.isAcceptableOrUnknown(
          data['monto_actual']!,
          _montoActualMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_montoActualMeta);
    }
    if (data.containsKey('moneda')) {
      context.handle(
        _monedaMeta,
        moneda.isAcceptableOrUnknown(data['moneda']!, _monedaMeta),
      );
    } else if (isInserting) {
      context.missing(_monedaMeta);
    }
    if (data.containsKey('fecha_limite')) {
      context.handle(
        _fechaLimiteMeta,
        fechaLimite.isAcceptableOrUnknown(
          data['fecha_limite']!,
          _fechaLimiteMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_fechaLimiteMeta);
    }
    if (data.containsKey('icono')) {
      context.handle(
        _iconoMeta,
        icono.isAcceptableOrUnknown(data['icono']!, _iconoMeta),
      );
    } else if (isInserting) {
      context.missing(_iconoMeta);
    }
    if (data.containsKey('creado_en')) {
      context.handle(
        _creadoEnMeta,
        creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta),
      );
    } else if (isInserting) {
      context.missing(_creadoEnMeta);
    }
    if (data.containsKey('eliminado_en')) {
      context.handle(
        _eliminadoEnMeta,
        eliminadoEn.isAcceptableOrUnknown(
          data['eliminado_en']!,
          _eliminadoEnMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Meta map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Meta(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      idUsuario: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_usuario'],
      ),
      pendienteSincronizar: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pendiente_sincronizar'],
      ),
      actualizadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}actualizado_en'],
      ),
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      )!,
      montoObjetivo: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}monto_objetivo'],
      )!,
      montoActual: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}monto_actual'],
      )!,
      moneda: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}moneda'],
      )!,
      fechaLimite: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fecha_limite'],
      )!,
      icono: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icono'],
      )!,
      creadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}creado_en'],
      )!,
      eliminadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}eliminado_en'],
      ),
    );
  }

  @override
  $MetasTable createAlias(String alias) {
    return $MetasTable(attachedDatabase, alias);
  }
}

class Meta extends DataClass implements Insertable<Meta> {
  final String id;
  final String? idUsuario;
  final int? pendienteSincronizar;
  final String? actualizadoEn;
  final String nombre;
  final double montoObjetivo;
  final double montoActual;
  final String moneda;
  final String fechaLimite;
  final String icono;
  final String creadoEn;
  final String? eliminadoEn;
  const Meta({
    required this.id,
    this.idUsuario,
    this.pendienteSincronizar,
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
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || idUsuario != null) {
      map['id_usuario'] = Variable<String>(idUsuario);
    }
    if (!nullToAbsent || pendienteSincronizar != null) {
      map['pendiente_sincronizar'] = Variable<int>(pendienteSincronizar);
    }
    if (!nullToAbsent || actualizadoEn != null) {
      map['actualizado_en'] = Variable<String>(actualizadoEn);
    }
    map['nombre'] = Variable<String>(nombre);
    map['monto_objetivo'] = Variable<double>(montoObjetivo);
    map['monto_actual'] = Variable<double>(montoActual);
    map['moneda'] = Variable<String>(moneda);
    map['fecha_limite'] = Variable<String>(fechaLimite);
    map['icono'] = Variable<String>(icono);
    map['creado_en'] = Variable<String>(creadoEn);
    if (!nullToAbsent || eliminadoEn != null) {
      map['eliminado_en'] = Variable<String>(eliminadoEn);
    }
    return map;
  }

  MetasCompanion toCompanion(bool nullToAbsent) {
    return MetasCompanion(
      id: Value(id),
      idUsuario: idUsuario == null && nullToAbsent
          ? const Value.absent()
          : Value(idUsuario),
      pendienteSincronizar: pendienteSincronizar == null && nullToAbsent
          ? const Value.absent()
          : Value(pendienteSincronizar),
      actualizadoEn: actualizadoEn == null && nullToAbsent
          ? const Value.absent()
          : Value(actualizadoEn),
      nombre: Value(nombre),
      montoObjetivo: Value(montoObjetivo),
      montoActual: Value(montoActual),
      moneda: Value(moneda),
      fechaLimite: Value(fechaLimite),
      icono: Value(icono),
      creadoEn: Value(creadoEn),
      eliminadoEn: eliminadoEn == null && nullToAbsent
          ? const Value.absent()
          : Value(eliminadoEn),
    );
  }

  factory Meta.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Meta(
      id: serializer.fromJson<String>(json['id']),
      idUsuario: serializer.fromJson<String?>(json['idUsuario']),
      pendienteSincronizar: serializer.fromJson<int?>(
        json['pendienteSincronizar'],
      ),
      actualizadoEn: serializer.fromJson<String?>(json['actualizadoEn']),
      nombre: serializer.fromJson<String>(json['nombre']),
      montoObjetivo: serializer.fromJson<double>(json['montoObjetivo']),
      montoActual: serializer.fromJson<double>(json['montoActual']),
      moneda: serializer.fromJson<String>(json['moneda']),
      fechaLimite: serializer.fromJson<String>(json['fechaLimite']),
      icono: serializer.fromJson<String>(json['icono']),
      creadoEn: serializer.fromJson<String>(json['creadoEn']),
      eliminadoEn: serializer.fromJson<String?>(json['eliminadoEn']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'idUsuario': serializer.toJson<String?>(idUsuario),
      'pendienteSincronizar': serializer.toJson<int?>(pendienteSincronizar),
      'actualizadoEn': serializer.toJson<String?>(actualizadoEn),
      'nombre': serializer.toJson<String>(nombre),
      'montoObjetivo': serializer.toJson<double>(montoObjetivo),
      'montoActual': serializer.toJson<double>(montoActual),
      'moneda': serializer.toJson<String>(moneda),
      'fechaLimite': serializer.toJson<String>(fechaLimite),
      'icono': serializer.toJson<String>(icono),
      'creadoEn': serializer.toJson<String>(creadoEn),
      'eliminadoEn': serializer.toJson<String?>(eliminadoEn),
    };
  }

  Meta copyWith({
    String? id,
    Value<String?> idUsuario = const Value.absent(),
    Value<int?> pendienteSincronizar = const Value.absent(),
    Value<String?> actualizadoEn = const Value.absent(),
    String? nombre,
    double? montoObjetivo,
    double? montoActual,
    String? moneda,
    String? fechaLimite,
    String? icono,
    String? creadoEn,
    Value<String?> eliminadoEn = const Value.absent(),
  }) => Meta(
    id: id ?? this.id,
    idUsuario: idUsuario.present ? idUsuario.value : this.idUsuario,
    pendienteSincronizar: pendienteSincronizar.present
        ? pendienteSincronizar.value
        : this.pendienteSincronizar,
    actualizadoEn: actualizadoEn.present
        ? actualizadoEn.value
        : this.actualizadoEn,
    nombre: nombre ?? this.nombre,
    montoObjetivo: montoObjetivo ?? this.montoObjetivo,
    montoActual: montoActual ?? this.montoActual,
    moneda: moneda ?? this.moneda,
    fechaLimite: fechaLimite ?? this.fechaLimite,
    icono: icono ?? this.icono,
    creadoEn: creadoEn ?? this.creadoEn,
    eliminadoEn: eliminadoEn.present ? eliminadoEn.value : this.eliminadoEn,
  );
  Meta copyWithCompanion(MetasCompanion data) {
    return Meta(
      id: data.id.present ? data.id.value : this.id,
      idUsuario: data.idUsuario.present ? data.idUsuario.value : this.idUsuario,
      pendienteSincronizar: data.pendienteSincronizar.present
          ? data.pendienteSincronizar.value
          : this.pendienteSincronizar,
      actualizadoEn: data.actualizadoEn.present
          ? data.actualizadoEn.value
          : this.actualizadoEn,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      montoObjetivo: data.montoObjetivo.present
          ? data.montoObjetivo.value
          : this.montoObjetivo,
      montoActual: data.montoActual.present
          ? data.montoActual.value
          : this.montoActual,
      moneda: data.moneda.present ? data.moneda.value : this.moneda,
      fechaLimite: data.fechaLimite.present
          ? data.fechaLimite.value
          : this.fechaLimite,
      icono: data.icono.present ? data.icono.value : this.icono,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
      eliminadoEn: data.eliminadoEn.present
          ? data.eliminadoEn.value
          : this.eliminadoEn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Meta(')
          ..write('id: $id, ')
          ..write('idUsuario: $idUsuario, ')
          ..write('pendienteSincronizar: $pendienteSincronizar, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('nombre: $nombre, ')
          ..write('montoObjetivo: $montoObjetivo, ')
          ..write('montoActual: $montoActual, ')
          ..write('moneda: $moneda, ')
          ..write('fechaLimite: $fechaLimite, ')
          ..write('icono: $icono, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('eliminadoEn: $eliminadoEn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    idUsuario,
    pendienteSincronizar,
    actualizadoEn,
    nombre,
    montoObjetivo,
    montoActual,
    moneda,
    fechaLimite,
    icono,
    creadoEn,
    eliminadoEn,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Meta &&
          other.id == this.id &&
          other.idUsuario == this.idUsuario &&
          other.pendienteSincronizar == this.pendienteSincronizar &&
          other.actualizadoEn == this.actualizadoEn &&
          other.nombre == this.nombre &&
          other.montoObjetivo == this.montoObjetivo &&
          other.montoActual == this.montoActual &&
          other.moneda == this.moneda &&
          other.fechaLimite == this.fechaLimite &&
          other.icono == this.icono &&
          other.creadoEn == this.creadoEn &&
          other.eliminadoEn == this.eliminadoEn);
}

class MetasCompanion extends UpdateCompanion<Meta> {
  final Value<String> id;
  final Value<String?> idUsuario;
  final Value<int?> pendienteSincronizar;
  final Value<String?> actualizadoEn;
  final Value<String> nombre;
  final Value<double> montoObjetivo;
  final Value<double> montoActual;
  final Value<String> moneda;
  final Value<String> fechaLimite;
  final Value<String> icono;
  final Value<String> creadoEn;
  final Value<String?> eliminadoEn;
  final Value<int> rowid;
  const MetasCompanion({
    this.id = const Value.absent(),
    this.idUsuario = const Value.absent(),
    this.pendienteSincronizar = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.nombre = const Value.absent(),
    this.montoObjetivo = const Value.absent(),
    this.montoActual = const Value.absent(),
    this.moneda = const Value.absent(),
    this.fechaLimite = const Value.absent(),
    this.icono = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.eliminadoEn = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MetasCompanion.insert({
    required String id,
    this.idUsuario = const Value.absent(),
    this.pendienteSincronizar = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    required String nombre,
    required double montoObjetivo,
    required double montoActual,
    required String moneda,
    required String fechaLimite,
    required String icono,
    required String creadoEn,
    this.eliminadoEn = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       nombre = Value(nombre),
       montoObjetivo = Value(montoObjetivo),
       montoActual = Value(montoActual),
       moneda = Value(moneda),
       fechaLimite = Value(fechaLimite),
       icono = Value(icono),
       creadoEn = Value(creadoEn);
  static Insertable<Meta> custom({
    Expression<String>? id,
    Expression<String>? idUsuario,
    Expression<int>? pendienteSincronizar,
    Expression<String>? actualizadoEn,
    Expression<String>? nombre,
    Expression<double>? montoObjetivo,
    Expression<double>? montoActual,
    Expression<String>? moneda,
    Expression<String>? fechaLimite,
    Expression<String>? icono,
    Expression<String>? creadoEn,
    Expression<String>? eliminadoEn,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (idUsuario != null) 'id_usuario': idUsuario,
      if (pendienteSincronizar != null)
        'pendiente_sincronizar': pendienteSincronizar,
      if (actualizadoEn != null) 'actualizado_en': actualizadoEn,
      if (nombre != null) 'nombre': nombre,
      if (montoObjetivo != null) 'monto_objetivo': montoObjetivo,
      if (montoActual != null) 'monto_actual': montoActual,
      if (moneda != null) 'moneda': moneda,
      if (fechaLimite != null) 'fecha_limite': fechaLimite,
      if (icono != null) 'icono': icono,
      if (creadoEn != null) 'creado_en': creadoEn,
      if (eliminadoEn != null) 'eliminado_en': eliminadoEn,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MetasCompanion copyWith({
    Value<String>? id,
    Value<String?>? idUsuario,
    Value<int?>? pendienteSincronizar,
    Value<String?>? actualizadoEn,
    Value<String>? nombre,
    Value<double>? montoObjetivo,
    Value<double>? montoActual,
    Value<String>? moneda,
    Value<String>? fechaLimite,
    Value<String>? icono,
    Value<String>? creadoEn,
    Value<String?>? eliminadoEn,
    Value<int>? rowid,
  }) {
    return MetasCompanion(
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
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (idUsuario.present) {
      map['id_usuario'] = Variable<String>(idUsuario.value);
    }
    if (pendienteSincronizar.present) {
      map['pendiente_sincronizar'] = Variable<int>(pendienteSincronizar.value);
    }
    if (actualizadoEn.present) {
      map['actualizado_en'] = Variable<String>(actualizadoEn.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (montoObjetivo.present) {
      map['monto_objetivo'] = Variable<double>(montoObjetivo.value);
    }
    if (montoActual.present) {
      map['monto_actual'] = Variable<double>(montoActual.value);
    }
    if (moneda.present) {
      map['moneda'] = Variable<String>(moneda.value);
    }
    if (fechaLimite.present) {
      map['fecha_limite'] = Variable<String>(fechaLimite.value);
    }
    if (icono.present) {
      map['icono'] = Variable<String>(icono.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<String>(creadoEn.value);
    }
    if (eliminadoEn.present) {
      map['eliminado_en'] = Variable<String>(eliminadoEn.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MetasCompanion(')
          ..write('id: $id, ')
          ..write('idUsuario: $idUsuario, ')
          ..write('pendienteSincronizar: $pendienteSincronizar, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('nombre: $nombre, ')
          ..write('montoObjetivo: $montoObjetivo, ')
          ..write('montoActual: $montoActual, ')
          ..write('moneda: $moneda, ')
          ..write('fechaLimite: $fechaLimite, ')
          ..write('icono: $icono, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('eliminadoEn: $eliminadoEn, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CotizacionesTable extends Cotizaciones
    with TableInfo<$CotizacionesTable, Cotizacione> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CotizacionesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idUsuarioMeta = const VerificationMeta(
    'idUsuario',
  );
  @override
  late final GeneratedColumn<String> idUsuario = GeneratedColumn<String>(
    'id_usuario',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pendienteSincronizarMeta =
      const VerificationMeta('pendienteSincronizar');
  @override
  late final GeneratedColumn<int> pendienteSincronizar = GeneratedColumn<int>(
    'pendiente_sincronizar',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _actualizadoEnMeta = const VerificationMeta(
    'actualizadoEn',
  );
  @override
  late final GeneratedColumn<String> actualizadoEn = GeneratedColumn<String>(
    'actualizado_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tipoMeta = const VerificationMeta('tipo');
  @override
  late final GeneratedColumn<String> tipo = GeneratedColumn<String>(
    'tipo',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _compraMeta = const VerificationMeta('compra');
  @override
  late final GeneratedColumn<double> compra = GeneratedColumn<double>(
    'compra',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ventaMeta = const VerificationMeta('venta');
  @override
  late final GeneratedColumn<double> venta = GeneratedColumn<double>(
    'venta',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fuenteMeta = const VerificationMeta('fuente');
  @override
  late final GeneratedColumn<String> fuente = GeneratedColumn<String>(
    'fuente',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fechaMeta = const VerificationMeta('fecha');
  @override
  late final GeneratedColumn<String> fecha = GeneratedColumn<String>(
    'fecha',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    idUsuario,
    pendienteSincronizar,
    actualizadoEn,
    tipo,
    compra,
    venta,
    fuente,
    fecha,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'catalogo_tipo_cambio';
  @override
  VerificationContext validateIntegrity(
    Insertable<Cotizacione> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('id_usuario')) {
      context.handle(
        _idUsuarioMeta,
        idUsuario.isAcceptableOrUnknown(data['id_usuario']!, _idUsuarioMeta),
      );
    }
    if (data.containsKey('pendiente_sincronizar')) {
      context.handle(
        _pendienteSincronizarMeta,
        pendienteSincronizar.isAcceptableOrUnknown(
          data['pendiente_sincronizar']!,
          _pendienteSincronizarMeta,
        ),
      );
    }
    if (data.containsKey('actualizado_en')) {
      context.handle(
        _actualizadoEnMeta,
        actualizadoEn.isAcceptableOrUnknown(
          data['actualizado_en']!,
          _actualizadoEnMeta,
        ),
      );
    }
    if (data.containsKey('tipo')) {
      context.handle(
        _tipoMeta,
        tipo.isAcceptableOrUnknown(data['tipo']!, _tipoMeta),
      );
    } else if (isInserting) {
      context.missing(_tipoMeta);
    }
    if (data.containsKey('compra')) {
      context.handle(
        _compraMeta,
        compra.isAcceptableOrUnknown(data['compra']!, _compraMeta),
      );
    } else if (isInserting) {
      context.missing(_compraMeta);
    }
    if (data.containsKey('venta')) {
      context.handle(
        _ventaMeta,
        venta.isAcceptableOrUnknown(data['venta']!, _ventaMeta),
      );
    } else if (isInserting) {
      context.missing(_ventaMeta);
    }
    if (data.containsKey('fuente')) {
      context.handle(
        _fuenteMeta,
        fuente.isAcceptableOrUnknown(data['fuente']!, _fuenteMeta),
      );
    } else if (isInserting) {
      context.missing(_fuenteMeta);
    }
    if (data.containsKey('fecha')) {
      context.handle(
        _fechaMeta,
        fecha.isAcceptableOrUnknown(data['fecha']!, _fechaMeta),
      );
    } else if (isInserting) {
      context.missing(_fechaMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Cotizacione map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Cotizacione(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      idUsuario: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_usuario'],
      ),
      pendienteSincronizar: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pendiente_sincronizar'],
      ),
      actualizadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}actualizado_en'],
      ),
      tipo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tipo'],
      )!,
      compra: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}compra'],
      )!,
      venta: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}venta'],
      )!,
      fuente: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fuente'],
      )!,
      fecha: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fecha'],
      )!,
    );
  }

  @override
  $CotizacionesTable createAlias(String alias) {
    return $CotizacionesTable(attachedDatabase, alias);
  }
}

class Cotizacione extends DataClass implements Insertable<Cotizacione> {
  final String id;
  final String? idUsuario;
  final int? pendienteSincronizar;
  final String? actualizadoEn;
  final String tipo;
  final double compra;
  final double venta;
  final String fuente;
  final String fecha;
  const Cotizacione({
    required this.id,
    this.idUsuario,
    this.pendienteSincronizar,
    this.actualizadoEn,
    required this.tipo,
    required this.compra,
    required this.venta,
    required this.fuente,
    required this.fecha,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || idUsuario != null) {
      map['id_usuario'] = Variable<String>(idUsuario);
    }
    if (!nullToAbsent || pendienteSincronizar != null) {
      map['pendiente_sincronizar'] = Variable<int>(pendienteSincronizar);
    }
    if (!nullToAbsent || actualizadoEn != null) {
      map['actualizado_en'] = Variable<String>(actualizadoEn);
    }
    map['tipo'] = Variable<String>(tipo);
    map['compra'] = Variable<double>(compra);
    map['venta'] = Variable<double>(venta);
    map['fuente'] = Variable<String>(fuente);
    map['fecha'] = Variable<String>(fecha);
    return map;
  }

  CotizacionesCompanion toCompanion(bool nullToAbsent) {
    return CotizacionesCompanion(
      id: Value(id),
      idUsuario: idUsuario == null && nullToAbsent
          ? const Value.absent()
          : Value(idUsuario),
      pendienteSincronizar: pendienteSincronizar == null && nullToAbsent
          ? const Value.absent()
          : Value(pendienteSincronizar),
      actualizadoEn: actualizadoEn == null && nullToAbsent
          ? const Value.absent()
          : Value(actualizadoEn),
      tipo: Value(tipo),
      compra: Value(compra),
      venta: Value(venta),
      fuente: Value(fuente),
      fecha: Value(fecha),
    );
  }

  factory Cotizacione.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Cotizacione(
      id: serializer.fromJson<String>(json['id']),
      idUsuario: serializer.fromJson<String?>(json['idUsuario']),
      pendienteSincronizar: serializer.fromJson<int?>(
        json['pendienteSincronizar'],
      ),
      actualizadoEn: serializer.fromJson<String?>(json['actualizadoEn']),
      tipo: serializer.fromJson<String>(json['tipo']),
      compra: serializer.fromJson<double>(json['compra']),
      venta: serializer.fromJson<double>(json['venta']),
      fuente: serializer.fromJson<String>(json['fuente']),
      fecha: serializer.fromJson<String>(json['fecha']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'idUsuario': serializer.toJson<String?>(idUsuario),
      'pendienteSincronizar': serializer.toJson<int?>(pendienteSincronizar),
      'actualizadoEn': serializer.toJson<String?>(actualizadoEn),
      'tipo': serializer.toJson<String>(tipo),
      'compra': serializer.toJson<double>(compra),
      'venta': serializer.toJson<double>(venta),
      'fuente': serializer.toJson<String>(fuente),
      'fecha': serializer.toJson<String>(fecha),
    };
  }

  Cotizacione copyWith({
    String? id,
    Value<String?> idUsuario = const Value.absent(),
    Value<int?> pendienteSincronizar = const Value.absent(),
    Value<String?> actualizadoEn = const Value.absent(),
    String? tipo,
    double? compra,
    double? venta,
    String? fuente,
    String? fecha,
  }) => Cotizacione(
    id: id ?? this.id,
    idUsuario: idUsuario.present ? idUsuario.value : this.idUsuario,
    pendienteSincronizar: pendienteSincronizar.present
        ? pendienteSincronizar.value
        : this.pendienteSincronizar,
    actualizadoEn: actualizadoEn.present
        ? actualizadoEn.value
        : this.actualizadoEn,
    tipo: tipo ?? this.tipo,
    compra: compra ?? this.compra,
    venta: venta ?? this.venta,
    fuente: fuente ?? this.fuente,
    fecha: fecha ?? this.fecha,
  );
  Cotizacione copyWithCompanion(CotizacionesCompanion data) {
    return Cotizacione(
      id: data.id.present ? data.id.value : this.id,
      idUsuario: data.idUsuario.present ? data.idUsuario.value : this.idUsuario,
      pendienteSincronizar: data.pendienteSincronizar.present
          ? data.pendienteSincronizar.value
          : this.pendienteSincronizar,
      actualizadoEn: data.actualizadoEn.present
          ? data.actualizadoEn.value
          : this.actualizadoEn,
      tipo: data.tipo.present ? data.tipo.value : this.tipo,
      compra: data.compra.present ? data.compra.value : this.compra,
      venta: data.venta.present ? data.venta.value : this.venta,
      fuente: data.fuente.present ? data.fuente.value : this.fuente,
      fecha: data.fecha.present ? data.fecha.value : this.fecha,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Cotizacione(')
          ..write('id: $id, ')
          ..write('idUsuario: $idUsuario, ')
          ..write('pendienteSincronizar: $pendienteSincronizar, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('tipo: $tipo, ')
          ..write('compra: $compra, ')
          ..write('venta: $venta, ')
          ..write('fuente: $fuente, ')
          ..write('fecha: $fecha')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    idUsuario,
    pendienteSincronizar,
    actualizadoEn,
    tipo,
    compra,
    venta,
    fuente,
    fecha,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Cotizacione &&
          other.id == this.id &&
          other.idUsuario == this.idUsuario &&
          other.pendienteSincronizar == this.pendienteSincronizar &&
          other.actualizadoEn == this.actualizadoEn &&
          other.tipo == this.tipo &&
          other.compra == this.compra &&
          other.venta == this.venta &&
          other.fuente == this.fuente &&
          other.fecha == this.fecha);
}

class CotizacionesCompanion extends UpdateCompanion<Cotizacione> {
  final Value<String> id;
  final Value<String?> idUsuario;
  final Value<int?> pendienteSincronizar;
  final Value<String?> actualizadoEn;
  final Value<String> tipo;
  final Value<double> compra;
  final Value<double> venta;
  final Value<String> fuente;
  final Value<String> fecha;
  final Value<int> rowid;
  const CotizacionesCompanion({
    this.id = const Value.absent(),
    this.idUsuario = const Value.absent(),
    this.pendienteSincronizar = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.tipo = const Value.absent(),
    this.compra = const Value.absent(),
    this.venta = const Value.absent(),
    this.fuente = const Value.absent(),
    this.fecha = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CotizacionesCompanion.insert({
    required String id,
    this.idUsuario = const Value.absent(),
    this.pendienteSincronizar = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    required String tipo,
    required double compra,
    required double venta,
    required String fuente,
    required String fecha,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       tipo = Value(tipo),
       compra = Value(compra),
       venta = Value(venta),
       fuente = Value(fuente),
       fecha = Value(fecha);
  static Insertable<Cotizacione> custom({
    Expression<String>? id,
    Expression<String>? idUsuario,
    Expression<int>? pendienteSincronizar,
    Expression<String>? actualizadoEn,
    Expression<String>? tipo,
    Expression<double>? compra,
    Expression<double>? venta,
    Expression<String>? fuente,
    Expression<String>? fecha,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (idUsuario != null) 'id_usuario': idUsuario,
      if (pendienteSincronizar != null)
        'pendiente_sincronizar': pendienteSincronizar,
      if (actualizadoEn != null) 'actualizado_en': actualizadoEn,
      if (tipo != null) 'tipo': tipo,
      if (compra != null) 'compra': compra,
      if (venta != null) 'venta': venta,
      if (fuente != null) 'fuente': fuente,
      if (fecha != null) 'fecha': fecha,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CotizacionesCompanion copyWith({
    Value<String>? id,
    Value<String?>? idUsuario,
    Value<int?>? pendienteSincronizar,
    Value<String?>? actualizadoEn,
    Value<String>? tipo,
    Value<double>? compra,
    Value<double>? venta,
    Value<String>? fuente,
    Value<String>? fecha,
    Value<int>? rowid,
  }) {
    return CotizacionesCompanion(
      id: id ?? this.id,
      idUsuario: idUsuario ?? this.idUsuario,
      pendienteSincronizar: pendienteSincronizar ?? this.pendienteSincronizar,
      actualizadoEn: actualizadoEn ?? this.actualizadoEn,
      tipo: tipo ?? this.tipo,
      compra: compra ?? this.compra,
      venta: venta ?? this.venta,
      fuente: fuente ?? this.fuente,
      fecha: fecha ?? this.fecha,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (idUsuario.present) {
      map['id_usuario'] = Variable<String>(idUsuario.value);
    }
    if (pendienteSincronizar.present) {
      map['pendiente_sincronizar'] = Variable<int>(pendienteSincronizar.value);
    }
    if (actualizadoEn.present) {
      map['actualizado_en'] = Variable<String>(actualizadoEn.value);
    }
    if (tipo.present) {
      map['tipo'] = Variable<String>(tipo.value);
    }
    if (compra.present) {
      map['compra'] = Variable<double>(compra.value);
    }
    if (venta.present) {
      map['venta'] = Variable<double>(venta.value);
    }
    if (fuente.present) {
      map['fuente'] = Variable<String>(fuente.value);
    }
    if (fecha.present) {
      map['fecha'] = Variable<String>(fecha.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CotizacionesCompanion(')
          ..write('id: $id, ')
          ..write('idUsuario: $idUsuario, ')
          ..write('pendienteSincronizar: $pendienteSincronizar, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('tipo: $tipo, ')
          ..write('compra: $compra, ')
          ..write('venta: $venta, ')
          ..write('fuente: $fuente, ')
          ..write('fecha: $fecha, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PresetsTable extends Presets with TableInfo<$PresetsTable, Preset> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PresetsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idUsuarioMeta = const VerificationMeta(
    'idUsuario',
  );
  @override
  late final GeneratedColumn<String> idUsuario = GeneratedColumn<String>(
    'id_usuario',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pendienteSincronizarMeta =
      const VerificationMeta('pendienteSincronizar');
  @override
  late final GeneratedColumn<int> pendienteSincronizar = GeneratedColumn<int>(
    'pendiente_sincronizar',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _actualizadoEnMeta = const VerificationMeta(
    'actualizadoEn',
  );
  @override
  late final GeneratedColumn<String> actualizadoEn = GeneratedColumn<String>(
    'actualizado_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
    'nombre',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _iconoMeta = const VerificationMeta('icono');
  @override
  late final GeneratedColumn<String> icono = GeneratedColumn<String>(
    'icono',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _colorMeta = const VerificationMeta('color');
  @override
  late final GeneratedColumn<String> color = GeneratedColumn<String>(
    'color',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tipoMeta = const VerificationMeta('tipo');
  @override
  late final GeneratedColumn<int> tipo = GeneratedColumn<int>(
    'tipo',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _monedaMeta = const VerificationMeta('moneda');
  @override
  late final GeneratedColumn<String> moneda = GeneratedColumn<String>(
    'moneda',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _montoBaseMeta = const VerificationMeta(
    'montoBase',
  );
  @override
  late final GeneratedColumn<double> montoBase = GeneratedColumn<double>(
    'monto_base',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _descripcionBaseMeta = const VerificationMeta(
    'descripcionBase',
  );
  @override
  late final GeneratedColumn<String> descripcionBase = GeneratedColumn<String>(
    'descripcion_base',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _idCategoriaMeta = const VerificationMeta(
    'idCategoria',
  );
  @override
  late final GeneratedColumn<String> idCategoria = GeneratedColumn<String>(
    'id_categoria',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _idCuentaOrigenMeta = const VerificationMeta(
    'idCuentaOrigen',
  );
  @override
  late final GeneratedColumn<String> idCuentaOrigen = GeneratedColumn<String>(
    'id_cuenta_origen',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _idCuentaDestinoMeta = const VerificationMeta(
    'idCuentaDestino',
  );
  @override
  late final GeneratedColumn<String> idCuentaDestino = GeneratedColumn<String>(
    'id_cuenta_destino',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _idTarjetaMeta = const VerificationMeta(
    'idTarjeta',
  );
  @override
  late final GeneratedColumn<String> idTarjeta = GeneratedColumn<String>(
    'id_tarjeta',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    idUsuario,
    pendienteSincronizar,
    actualizadoEn,
    nombre,
    icono,
    color,
    tipo,
    moneda,
    montoBase,
    descripcionBase,
    idCategoria,
    idCuentaOrigen,
    idCuentaDestino,
    idTarjeta,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'presets';
  @override
  VerificationContext validateIntegrity(
    Insertable<Preset> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('id_usuario')) {
      context.handle(
        _idUsuarioMeta,
        idUsuario.isAcceptableOrUnknown(data['id_usuario']!, _idUsuarioMeta),
      );
    }
    if (data.containsKey('pendiente_sincronizar')) {
      context.handle(
        _pendienteSincronizarMeta,
        pendienteSincronizar.isAcceptableOrUnknown(
          data['pendiente_sincronizar']!,
          _pendienteSincronizarMeta,
        ),
      );
    }
    if (data.containsKey('actualizado_en')) {
      context.handle(
        _actualizadoEnMeta,
        actualizadoEn.isAcceptableOrUnknown(
          data['actualizado_en']!,
          _actualizadoEnMeta,
        ),
      );
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('icono')) {
      context.handle(
        _iconoMeta,
        icono.isAcceptableOrUnknown(data['icono']!, _iconoMeta),
      );
    } else if (isInserting) {
      context.missing(_iconoMeta);
    }
    if (data.containsKey('color')) {
      context.handle(
        _colorMeta,
        color.isAcceptableOrUnknown(data['color']!, _colorMeta),
      );
    } else if (isInserting) {
      context.missing(_colorMeta);
    }
    if (data.containsKey('tipo')) {
      context.handle(
        _tipoMeta,
        tipo.isAcceptableOrUnknown(data['tipo']!, _tipoMeta),
      );
    } else if (isInserting) {
      context.missing(_tipoMeta);
    }
    if (data.containsKey('moneda')) {
      context.handle(
        _monedaMeta,
        moneda.isAcceptableOrUnknown(data['moneda']!, _monedaMeta),
      );
    } else if (isInserting) {
      context.missing(_monedaMeta);
    }
    if (data.containsKey('monto_base')) {
      context.handle(
        _montoBaseMeta,
        montoBase.isAcceptableOrUnknown(data['monto_base']!, _montoBaseMeta),
      );
    }
    if (data.containsKey('descripcion_base')) {
      context.handle(
        _descripcionBaseMeta,
        descripcionBase.isAcceptableOrUnknown(
          data['descripcion_base']!,
          _descripcionBaseMeta,
        ),
      );
    }
    if (data.containsKey('id_categoria')) {
      context.handle(
        _idCategoriaMeta,
        idCategoria.isAcceptableOrUnknown(
          data['id_categoria']!,
          _idCategoriaMeta,
        ),
      );
    }
    if (data.containsKey('id_cuenta_origen')) {
      context.handle(
        _idCuentaOrigenMeta,
        idCuentaOrigen.isAcceptableOrUnknown(
          data['id_cuenta_origen']!,
          _idCuentaOrigenMeta,
        ),
      );
    }
    if (data.containsKey('id_cuenta_destino')) {
      context.handle(
        _idCuentaDestinoMeta,
        idCuentaDestino.isAcceptableOrUnknown(
          data['id_cuenta_destino']!,
          _idCuentaDestinoMeta,
        ),
      );
    }
    if (data.containsKey('id_tarjeta')) {
      context.handle(
        _idTarjetaMeta,
        idTarjeta.isAcceptableOrUnknown(data['id_tarjeta']!, _idTarjetaMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Preset map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Preset(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      idUsuario: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_usuario'],
      ),
      pendienteSincronizar: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pendiente_sincronizar'],
      ),
      actualizadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}actualizado_en'],
      ),
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      )!,
      icono: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icono'],
      )!,
      color: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}color'],
      )!,
      tipo: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tipo'],
      )!,
      moneda: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}moneda'],
      )!,
      montoBase: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}monto_base'],
      ),
      descripcionBase: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}descripcion_base'],
      ),
      idCategoria: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_categoria'],
      ),
      idCuentaOrigen: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_cuenta_origen'],
      ),
      idCuentaDestino: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_cuenta_destino'],
      ),
      idTarjeta: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_tarjeta'],
      ),
    );
  }

  @override
  $PresetsTable createAlias(String alias) {
    return $PresetsTable(attachedDatabase, alias);
  }
}

class Preset extends DataClass implements Insertable<Preset> {
  final String id;
  final String? idUsuario;
  final int? pendienteSincronizar;
  final String? actualizadoEn;
  final String nombre;
  final String icono;
  final String color;
  final int tipo;
  final String moneda;
  final double? montoBase;
  final String? descripcionBase;
  final String? idCategoria;
  final String? idCuentaOrigen;
  final String? idCuentaDestino;
  final String? idTarjeta;
  const Preset({
    required this.id,
    this.idUsuario,
    this.pendienteSincronizar,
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
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || idUsuario != null) {
      map['id_usuario'] = Variable<String>(idUsuario);
    }
    if (!nullToAbsent || pendienteSincronizar != null) {
      map['pendiente_sincronizar'] = Variable<int>(pendienteSincronizar);
    }
    if (!nullToAbsent || actualizadoEn != null) {
      map['actualizado_en'] = Variable<String>(actualizadoEn);
    }
    map['nombre'] = Variable<String>(nombre);
    map['icono'] = Variable<String>(icono);
    map['color'] = Variable<String>(color);
    map['tipo'] = Variable<int>(tipo);
    map['moneda'] = Variable<String>(moneda);
    if (!nullToAbsent || montoBase != null) {
      map['monto_base'] = Variable<double>(montoBase);
    }
    if (!nullToAbsent || descripcionBase != null) {
      map['descripcion_base'] = Variable<String>(descripcionBase);
    }
    if (!nullToAbsent || idCategoria != null) {
      map['id_categoria'] = Variable<String>(idCategoria);
    }
    if (!nullToAbsent || idCuentaOrigen != null) {
      map['id_cuenta_origen'] = Variable<String>(idCuentaOrigen);
    }
    if (!nullToAbsent || idCuentaDestino != null) {
      map['id_cuenta_destino'] = Variable<String>(idCuentaDestino);
    }
    if (!nullToAbsent || idTarjeta != null) {
      map['id_tarjeta'] = Variable<String>(idTarjeta);
    }
    return map;
  }

  PresetsCompanion toCompanion(bool nullToAbsent) {
    return PresetsCompanion(
      id: Value(id),
      idUsuario: idUsuario == null && nullToAbsent
          ? const Value.absent()
          : Value(idUsuario),
      pendienteSincronizar: pendienteSincronizar == null && nullToAbsent
          ? const Value.absent()
          : Value(pendienteSincronizar),
      actualizadoEn: actualizadoEn == null && nullToAbsent
          ? const Value.absent()
          : Value(actualizadoEn),
      nombre: Value(nombre),
      icono: Value(icono),
      color: Value(color),
      tipo: Value(tipo),
      moneda: Value(moneda),
      montoBase: montoBase == null && nullToAbsent
          ? const Value.absent()
          : Value(montoBase),
      descripcionBase: descripcionBase == null && nullToAbsent
          ? const Value.absent()
          : Value(descripcionBase),
      idCategoria: idCategoria == null && nullToAbsent
          ? const Value.absent()
          : Value(idCategoria),
      idCuentaOrigen: idCuentaOrigen == null && nullToAbsent
          ? const Value.absent()
          : Value(idCuentaOrigen),
      idCuentaDestino: idCuentaDestino == null && nullToAbsent
          ? const Value.absent()
          : Value(idCuentaDestino),
      idTarjeta: idTarjeta == null && nullToAbsent
          ? const Value.absent()
          : Value(idTarjeta),
    );
  }

  factory Preset.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Preset(
      id: serializer.fromJson<String>(json['id']),
      idUsuario: serializer.fromJson<String?>(json['idUsuario']),
      pendienteSincronizar: serializer.fromJson<int?>(
        json['pendienteSincronizar'],
      ),
      actualizadoEn: serializer.fromJson<String?>(json['actualizadoEn']),
      nombre: serializer.fromJson<String>(json['nombre']),
      icono: serializer.fromJson<String>(json['icono']),
      color: serializer.fromJson<String>(json['color']),
      tipo: serializer.fromJson<int>(json['tipo']),
      moneda: serializer.fromJson<String>(json['moneda']),
      montoBase: serializer.fromJson<double?>(json['montoBase']),
      descripcionBase: serializer.fromJson<String?>(json['descripcionBase']),
      idCategoria: serializer.fromJson<String?>(json['idCategoria']),
      idCuentaOrigen: serializer.fromJson<String?>(json['idCuentaOrigen']),
      idCuentaDestino: serializer.fromJson<String?>(json['idCuentaDestino']),
      idTarjeta: serializer.fromJson<String?>(json['idTarjeta']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'idUsuario': serializer.toJson<String?>(idUsuario),
      'pendienteSincronizar': serializer.toJson<int?>(pendienteSincronizar),
      'actualizadoEn': serializer.toJson<String?>(actualizadoEn),
      'nombre': serializer.toJson<String>(nombre),
      'icono': serializer.toJson<String>(icono),
      'color': serializer.toJson<String>(color),
      'tipo': serializer.toJson<int>(tipo),
      'moneda': serializer.toJson<String>(moneda),
      'montoBase': serializer.toJson<double?>(montoBase),
      'descripcionBase': serializer.toJson<String?>(descripcionBase),
      'idCategoria': serializer.toJson<String?>(idCategoria),
      'idCuentaOrigen': serializer.toJson<String?>(idCuentaOrigen),
      'idCuentaDestino': serializer.toJson<String?>(idCuentaDestino),
      'idTarjeta': serializer.toJson<String?>(idTarjeta),
    };
  }

  Preset copyWith({
    String? id,
    Value<String?> idUsuario = const Value.absent(),
    Value<int?> pendienteSincronizar = const Value.absent(),
    Value<String?> actualizadoEn = const Value.absent(),
    String? nombre,
    String? icono,
    String? color,
    int? tipo,
    String? moneda,
    Value<double?> montoBase = const Value.absent(),
    Value<String?> descripcionBase = const Value.absent(),
    Value<String?> idCategoria = const Value.absent(),
    Value<String?> idCuentaOrigen = const Value.absent(),
    Value<String?> idCuentaDestino = const Value.absent(),
    Value<String?> idTarjeta = const Value.absent(),
  }) => Preset(
    id: id ?? this.id,
    idUsuario: idUsuario.present ? idUsuario.value : this.idUsuario,
    pendienteSincronizar: pendienteSincronizar.present
        ? pendienteSincronizar.value
        : this.pendienteSincronizar,
    actualizadoEn: actualizadoEn.present
        ? actualizadoEn.value
        : this.actualizadoEn,
    nombre: nombre ?? this.nombre,
    icono: icono ?? this.icono,
    color: color ?? this.color,
    tipo: tipo ?? this.tipo,
    moneda: moneda ?? this.moneda,
    montoBase: montoBase.present ? montoBase.value : this.montoBase,
    descripcionBase: descripcionBase.present
        ? descripcionBase.value
        : this.descripcionBase,
    idCategoria: idCategoria.present ? idCategoria.value : this.idCategoria,
    idCuentaOrigen: idCuentaOrigen.present
        ? idCuentaOrigen.value
        : this.idCuentaOrigen,
    idCuentaDestino: idCuentaDestino.present
        ? idCuentaDestino.value
        : this.idCuentaDestino,
    idTarjeta: idTarjeta.present ? idTarjeta.value : this.idTarjeta,
  );
  Preset copyWithCompanion(PresetsCompanion data) {
    return Preset(
      id: data.id.present ? data.id.value : this.id,
      idUsuario: data.idUsuario.present ? data.idUsuario.value : this.idUsuario,
      pendienteSincronizar: data.pendienteSincronizar.present
          ? data.pendienteSincronizar.value
          : this.pendienteSincronizar,
      actualizadoEn: data.actualizadoEn.present
          ? data.actualizadoEn.value
          : this.actualizadoEn,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      icono: data.icono.present ? data.icono.value : this.icono,
      color: data.color.present ? data.color.value : this.color,
      tipo: data.tipo.present ? data.tipo.value : this.tipo,
      moneda: data.moneda.present ? data.moneda.value : this.moneda,
      montoBase: data.montoBase.present ? data.montoBase.value : this.montoBase,
      descripcionBase: data.descripcionBase.present
          ? data.descripcionBase.value
          : this.descripcionBase,
      idCategoria: data.idCategoria.present
          ? data.idCategoria.value
          : this.idCategoria,
      idCuentaOrigen: data.idCuentaOrigen.present
          ? data.idCuentaOrigen.value
          : this.idCuentaOrigen,
      idCuentaDestino: data.idCuentaDestino.present
          ? data.idCuentaDestino.value
          : this.idCuentaDestino,
      idTarjeta: data.idTarjeta.present ? data.idTarjeta.value : this.idTarjeta,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Preset(')
          ..write('id: $id, ')
          ..write('idUsuario: $idUsuario, ')
          ..write('pendienteSincronizar: $pendienteSincronizar, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('nombre: $nombre, ')
          ..write('icono: $icono, ')
          ..write('color: $color, ')
          ..write('tipo: $tipo, ')
          ..write('moneda: $moneda, ')
          ..write('montoBase: $montoBase, ')
          ..write('descripcionBase: $descripcionBase, ')
          ..write('idCategoria: $idCategoria, ')
          ..write('idCuentaOrigen: $idCuentaOrigen, ')
          ..write('idCuentaDestino: $idCuentaDestino, ')
          ..write('idTarjeta: $idTarjeta')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    idUsuario,
    pendienteSincronizar,
    actualizadoEn,
    nombre,
    icono,
    color,
    tipo,
    moneda,
    montoBase,
    descripcionBase,
    idCategoria,
    idCuentaOrigen,
    idCuentaDestino,
    idTarjeta,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Preset &&
          other.id == this.id &&
          other.idUsuario == this.idUsuario &&
          other.pendienteSincronizar == this.pendienteSincronizar &&
          other.actualizadoEn == this.actualizadoEn &&
          other.nombre == this.nombre &&
          other.icono == this.icono &&
          other.color == this.color &&
          other.tipo == this.tipo &&
          other.moneda == this.moneda &&
          other.montoBase == this.montoBase &&
          other.descripcionBase == this.descripcionBase &&
          other.idCategoria == this.idCategoria &&
          other.idCuentaOrigen == this.idCuentaOrigen &&
          other.idCuentaDestino == this.idCuentaDestino &&
          other.idTarjeta == this.idTarjeta);
}

class PresetsCompanion extends UpdateCompanion<Preset> {
  final Value<String> id;
  final Value<String?> idUsuario;
  final Value<int?> pendienteSincronizar;
  final Value<String?> actualizadoEn;
  final Value<String> nombre;
  final Value<String> icono;
  final Value<String> color;
  final Value<int> tipo;
  final Value<String> moneda;
  final Value<double?> montoBase;
  final Value<String?> descripcionBase;
  final Value<String?> idCategoria;
  final Value<String?> idCuentaOrigen;
  final Value<String?> idCuentaDestino;
  final Value<String?> idTarjeta;
  final Value<int> rowid;
  const PresetsCompanion({
    this.id = const Value.absent(),
    this.idUsuario = const Value.absent(),
    this.pendienteSincronizar = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.nombre = const Value.absent(),
    this.icono = const Value.absent(),
    this.color = const Value.absent(),
    this.tipo = const Value.absent(),
    this.moneda = const Value.absent(),
    this.montoBase = const Value.absent(),
    this.descripcionBase = const Value.absent(),
    this.idCategoria = const Value.absent(),
    this.idCuentaOrigen = const Value.absent(),
    this.idCuentaDestino = const Value.absent(),
    this.idTarjeta = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PresetsCompanion.insert({
    required String id,
    this.idUsuario = const Value.absent(),
    this.pendienteSincronizar = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    required String nombre,
    required String icono,
    required String color,
    required int tipo,
    required String moneda,
    this.montoBase = const Value.absent(),
    this.descripcionBase = const Value.absent(),
    this.idCategoria = const Value.absent(),
    this.idCuentaOrigen = const Value.absent(),
    this.idCuentaDestino = const Value.absent(),
    this.idTarjeta = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       nombre = Value(nombre),
       icono = Value(icono),
       color = Value(color),
       tipo = Value(tipo),
       moneda = Value(moneda);
  static Insertable<Preset> custom({
    Expression<String>? id,
    Expression<String>? idUsuario,
    Expression<int>? pendienteSincronizar,
    Expression<String>? actualizadoEn,
    Expression<String>? nombre,
    Expression<String>? icono,
    Expression<String>? color,
    Expression<int>? tipo,
    Expression<String>? moneda,
    Expression<double>? montoBase,
    Expression<String>? descripcionBase,
    Expression<String>? idCategoria,
    Expression<String>? idCuentaOrigen,
    Expression<String>? idCuentaDestino,
    Expression<String>? idTarjeta,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (idUsuario != null) 'id_usuario': idUsuario,
      if (pendienteSincronizar != null)
        'pendiente_sincronizar': pendienteSincronizar,
      if (actualizadoEn != null) 'actualizado_en': actualizadoEn,
      if (nombre != null) 'nombre': nombre,
      if (icono != null) 'icono': icono,
      if (color != null) 'color': color,
      if (tipo != null) 'tipo': tipo,
      if (moneda != null) 'moneda': moneda,
      if (montoBase != null) 'monto_base': montoBase,
      if (descripcionBase != null) 'descripcion_base': descripcionBase,
      if (idCategoria != null) 'id_categoria': idCategoria,
      if (idCuentaOrigen != null) 'id_cuenta_origen': idCuentaOrigen,
      if (idCuentaDestino != null) 'id_cuenta_destino': idCuentaDestino,
      if (idTarjeta != null) 'id_tarjeta': idTarjeta,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PresetsCompanion copyWith({
    Value<String>? id,
    Value<String?>? idUsuario,
    Value<int?>? pendienteSincronizar,
    Value<String?>? actualizadoEn,
    Value<String>? nombre,
    Value<String>? icono,
    Value<String>? color,
    Value<int>? tipo,
    Value<String>? moneda,
    Value<double?>? montoBase,
    Value<String?>? descripcionBase,
    Value<String?>? idCategoria,
    Value<String?>? idCuentaOrigen,
    Value<String?>? idCuentaDestino,
    Value<String?>? idTarjeta,
    Value<int>? rowid,
  }) {
    return PresetsCompanion(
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
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (idUsuario.present) {
      map['id_usuario'] = Variable<String>(idUsuario.value);
    }
    if (pendienteSincronizar.present) {
      map['pendiente_sincronizar'] = Variable<int>(pendienteSincronizar.value);
    }
    if (actualizadoEn.present) {
      map['actualizado_en'] = Variable<String>(actualizadoEn.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (icono.present) {
      map['icono'] = Variable<String>(icono.value);
    }
    if (color.present) {
      map['color'] = Variable<String>(color.value);
    }
    if (tipo.present) {
      map['tipo'] = Variable<int>(tipo.value);
    }
    if (moneda.present) {
      map['moneda'] = Variable<String>(moneda.value);
    }
    if (montoBase.present) {
      map['monto_base'] = Variable<double>(montoBase.value);
    }
    if (descripcionBase.present) {
      map['descripcion_base'] = Variable<String>(descripcionBase.value);
    }
    if (idCategoria.present) {
      map['id_categoria'] = Variable<String>(idCategoria.value);
    }
    if (idCuentaOrigen.present) {
      map['id_cuenta_origen'] = Variable<String>(idCuentaOrigen.value);
    }
    if (idCuentaDestino.present) {
      map['id_cuenta_destino'] = Variable<String>(idCuentaDestino.value);
    }
    if (idTarjeta.present) {
      map['id_tarjeta'] = Variable<String>(idTarjeta.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PresetsCompanion(')
          ..write('id: $id, ')
          ..write('idUsuario: $idUsuario, ')
          ..write('pendienteSincronizar: $pendienteSincronizar, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('nombre: $nombre, ')
          ..write('icono: $icono, ')
          ..write('color: $color, ')
          ..write('tipo: $tipo, ')
          ..write('moneda: $moneda, ')
          ..write('montoBase: $montoBase, ')
          ..write('descripcionBase: $descripcionBase, ')
          ..write('idCategoria: $idCategoria, ')
          ..write('idCuentaOrigen: $idCuentaOrigen, ')
          ..write('idCuentaDestino: $idCuentaDestino, ')
          ..write('idTarjeta: $idTarjeta, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncMetadataTable extends SyncMetadata
    with TableInfo<$SyncMetadataTable, SyncMetadataData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncMetadataTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valorMeta = const VerificationMeta('valor');
  @override
  late final GeneratedColumn<String> valor = GeneratedColumn<String>(
    'valor',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, valor];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_metadata';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncMetadataData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('valor')) {
      context.handle(
        _valorMeta,
        valor.isAcceptableOrUnknown(data['valor']!, _valorMeta),
      );
    } else if (isInserting) {
      context.missing(_valorMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SyncMetadataData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncMetadataData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      valor: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}valor'],
      )!,
    );
  }

  @override
  $SyncMetadataTable createAlias(String alias) {
    return $SyncMetadataTable(attachedDatabase, alias);
  }
}

class SyncMetadataData extends DataClass
    implements Insertable<SyncMetadataData> {
  final String id;
  final String valor;
  const SyncMetadataData({required this.id, required this.valor});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['valor'] = Variable<String>(valor);
    return map;
  }

  SyncMetadataCompanion toCompanion(bool nullToAbsent) {
    return SyncMetadataCompanion(id: Value(id), valor: Value(valor));
  }

  factory SyncMetadataData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncMetadataData(
      id: serializer.fromJson<String>(json['id']),
      valor: serializer.fromJson<String>(json['valor']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'valor': serializer.toJson<String>(valor),
    };
  }

  SyncMetadataData copyWith({String? id, String? valor}) =>
      SyncMetadataData(id: id ?? this.id, valor: valor ?? this.valor);
  SyncMetadataData copyWithCompanion(SyncMetadataCompanion data) {
    return SyncMetadataData(
      id: data.id.present ? data.id.value : this.id,
      valor: data.valor.present ? data.valor.value : this.valor,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncMetadataData(')
          ..write('id: $id, ')
          ..write('valor: $valor')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, valor);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncMetadataData &&
          other.id == this.id &&
          other.valor == this.valor);
}

class SyncMetadataCompanion extends UpdateCompanion<SyncMetadataData> {
  final Value<String> id;
  final Value<String> valor;
  final Value<int> rowid;
  const SyncMetadataCompanion({
    this.id = const Value.absent(),
    this.valor = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SyncMetadataCompanion.insert({
    required String id,
    required String valor,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       valor = Value(valor);
  static Insertable<SyncMetadataData> custom({
    Expression<String>? id,
    Expression<String>? valor,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (valor != null) 'valor': valor,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SyncMetadataCompanion copyWith({
    Value<String>? id,
    Value<String>? valor,
    Value<int>? rowid,
  }) {
    return SyncMetadataCompanion(
      id: id ?? this.id,
      valor: valor ?? this.valor,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (valor.present) {
      map['valor'] = Variable<String>(valor.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncMetadataCompanion(')
          ..write('id: $id, ')
          ..write('valor: $valor, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CatalogoCategoriasTable extends CatalogoCategorias
    with TableInfo<$CatalogoCategoriasTable, CatalogoCategoria> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CatalogoCategoriasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
    'nombre',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tipoMeta = const VerificationMeta('tipo');
  @override
  late final GeneratedColumn<int> tipo = GeneratedColumn<int>(
    'tipo',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _iconoMeta = const VerificationMeta('icono');
  @override
  late final GeneratedColumn<String> icono = GeneratedColumn<String>(
    'icono',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _creadoEnMeta = const VerificationMeta(
    'creadoEn',
  );
  @override
  late final GeneratedColumn<String> creadoEn = GeneratedColumn<String>(
    'creado_en',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _actualizadoEnMeta = const VerificationMeta(
    'actualizadoEn',
  );
  @override
  late final GeneratedColumn<String> actualizadoEn = GeneratedColumn<String>(
    'actualizado_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _eliminadoEnMeta = const VerificationMeta(
    'eliminadoEn',
  );
  @override
  late final GeneratedColumn<String> eliminadoEn = GeneratedColumn<String>(
    'eliminado_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nombre,
    tipo,
    icono,
    creadoEn,
    actualizadoEn,
    eliminadoEn,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'catalogo_categorias';
  @override
  VerificationContext validateIntegrity(
    Insertable<CatalogoCategoria> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('tipo')) {
      context.handle(
        _tipoMeta,
        tipo.isAcceptableOrUnknown(data['tipo']!, _tipoMeta),
      );
    } else if (isInserting) {
      context.missing(_tipoMeta);
    }
    if (data.containsKey('icono')) {
      context.handle(
        _iconoMeta,
        icono.isAcceptableOrUnknown(data['icono']!, _iconoMeta),
      );
    } else if (isInserting) {
      context.missing(_iconoMeta);
    }
    if (data.containsKey('creado_en')) {
      context.handle(
        _creadoEnMeta,
        creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta),
      );
    } else if (isInserting) {
      context.missing(_creadoEnMeta);
    }
    if (data.containsKey('actualizado_en')) {
      context.handle(
        _actualizadoEnMeta,
        actualizadoEn.isAcceptableOrUnknown(
          data['actualizado_en']!,
          _actualizadoEnMeta,
        ),
      );
    }
    if (data.containsKey('eliminado_en')) {
      context.handle(
        _eliminadoEnMeta,
        eliminadoEn.isAcceptableOrUnknown(
          data['eliminado_en']!,
          _eliminadoEnMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CatalogoCategoria map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CatalogoCategoria(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      )!,
      tipo: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tipo'],
      )!,
      icono: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icono'],
      )!,
      creadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}creado_en'],
      )!,
      actualizadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}actualizado_en'],
      ),
      eliminadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}eliminado_en'],
      ),
    );
  }

  @override
  $CatalogoCategoriasTable createAlias(String alias) {
    return $CatalogoCategoriasTable(attachedDatabase, alias);
  }
}

class CatalogoCategoria extends DataClass
    implements Insertable<CatalogoCategoria> {
  final String id;
  final String nombre;
  final int tipo;
  final String icono;
  final String creadoEn;
  final String? actualizadoEn;
  final String? eliminadoEn;
  const CatalogoCategoria({
    required this.id,
    required this.nombre,
    required this.tipo,
    required this.icono,
    required this.creadoEn,
    this.actualizadoEn,
    this.eliminadoEn,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['nombre'] = Variable<String>(nombre);
    map['tipo'] = Variable<int>(tipo);
    map['icono'] = Variable<String>(icono);
    map['creado_en'] = Variable<String>(creadoEn);
    if (!nullToAbsent || actualizadoEn != null) {
      map['actualizado_en'] = Variable<String>(actualizadoEn);
    }
    if (!nullToAbsent || eliminadoEn != null) {
      map['eliminado_en'] = Variable<String>(eliminadoEn);
    }
    return map;
  }

  CatalogoCategoriasCompanion toCompanion(bool nullToAbsent) {
    return CatalogoCategoriasCompanion(
      id: Value(id),
      nombre: Value(nombre),
      tipo: Value(tipo),
      icono: Value(icono),
      creadoEn: Value(creadoEn),
      actualizadoEn: actualizadoEn == null && nullToAbsent
          ? const Value.absent()
          : Value(actualizadoEn),
      eliminadoEn: eliminadoEn == null && nullToAbsent
          ? const Value.absent()
          : Value(eliminadoEn),
    );
  }

  factory CatalogoCategoria.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CatalogoCategoria(
      id: serializer.fromJson<String>(json['id']),
      nombre: serializer.fromJson<String>(json['nombre']),
      tipo: serializer.fromJson<int>(json['tipo']),
      icono: serializer.fromJson<String>(json['icono']),
      creadoEn: serializer.fromJson<String>(json['creadoEn']),
      actualizadoEn: serializer.fromJson<String?>(json['actualizadoEn']),
      eliminadoEn: serializer.fromJson<String?>(json['eliminadoEn']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'nombre': serializer.toJson<String>(nombre),
      'tipo': serializer.toJson<int>(tipo),
      'icono': serializer.toJson<String>(icono),
      'creadoEn': serializer.toJson<String>(creadoEn),
      'actualizadoEn': serializer.toJson<String?>(actualizadoEn),
      'eliminadoEn': serializer.toJson<String?>(eliminadoEn),
    };
  }

  CatalogoCategoria copyWith({
    String? id,
    String? nombre,
    int? tipo,
    String? icono,
    String? creadoEn,
    Value<String?> actualizadoEn = const Value.absent(),
    Value<String?> eliminadoEn = const Value.absent(),
  }) => CatalogoCategoria(
    id: id ?? this.id,
    nombre: nombre ?? this.nombre,
    tipo: tipo ?? this.tipo,
    icono: icono ?? this.icono,
    creadoEn: creadoEn ?? this.creadoEn,
    actualizadoEn: actualizadoEn.present
        ? actualizadoEn.value
        : this.actualizadoEn,
    eliminadoEn: eliminadoEn.present ? eliminadoEn.value : this.eliminadoEn,
  );
  CatalogoCategoria copyWithCompanion(CatalogoCategoriasCompanion data) {
    return CatalogoCategoria(
      id: data.id.present ? data.id.value : this.id,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      tipo: data.tipo.present ? data.tipo.value : this.tipo,
      icono: data.icono.present ? data.icono.value : this.icono,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
      actualizadoEn: data.actualizadoEn.present
          ? data.actualizadoEn.value
          : this.actualizadoEn,
      eliminadoEn: data.eliminadoEn.present
          ? data.eliminadoEn.value
          : this.eliminadoEn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CatalogoCategoria(')
          ..write('id: $id, ')
          ..write('nombre: $nombre, ')
          ..write('tipo: $tipo, ')
          ..write('icono: $icono, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminadoEn: $eliminadoEn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    nombre,
    tipo,
    icono,
    creadoEn,
    actualizadoEn,
    eliminadoEn,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CatalogoCategoria &&
          other.id == this.id &&
          other.nombre == this.nombre &&
          other.tipo == this.tipo &&
          other.icono == this.icono &&
          other.creadoEn == this.creadoEn &&
          other.actualizadoEn == this.actualizadoEn &&
          other.eliminadoEn == this.eliminadoEn);
}

class CatalogoCategoriasCompanion extends UpdateCompanion<CatalogoCategoria> {
  final Value<String> id;
  final Value<String> nombre;
  final Value<int> tipo;
  final Value<String> icono;
  final Value<String> creadoEn;
  final Value<String?> actualizadoEn;
  final Value<String?> eliminadoEn;
  final Value<int> rowid;
  const CatalogoCategoriasCompanion({
    this.id = const Value.absent(),
    this.nombre = const Value.absent(),
    this.tipo = const Value.absent(),
    this.icono = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.eliminadoEn = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CatalogoCategoriasCompanion.insert({
    required String id,
    required String nombre,
    required int tipo,
    required String icono,
    required String creadoEn,
    this.actualizadoEn = const Value.absent(),
    this.eliminadoEn = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       nombre = Value(nombre),
       tipo = Value(tipo),
       icono = Value(icono),
       creadoEn = Value(creadoEn);
  static Insertable<CatalogoCategoria> custom({
    Expression<String>? id,
    Expression<String>? nombre,
    Expression<int>? tipo,
    Expression<String>? icono,
    Expression<String>? creadoEn,
    Expression<String>? actualizadoEn,
    Expression<String>? eliminadoEn,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nombre != null) 'nombre': nombre,
      if (tipo != null) 'tipo': tipo,
      if (icono != null) 'icono': icono,
      if (creadoEn != null) 'creado_en': creadoEn,
      if (actualizadoEn != null) 'actualizado_en': actualizadoEn,
      if (eliminadoEn != null) 'eliminado_en': eliminadoEn,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CatalogoCategoriasCompanion copyWith({
    Value<String>? id,
    Value<String>? nombre,
    Value<int>? tipo,
    Value<String>? icono,
    Value<String>? creadoEn,
    Value<String?>? actualizadoEn,
    Value<String?>? eliminadoEn,
    Value<int>? rowid,
  }) {
    return CatalogoCategoriasCompanion(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      tipo: tipo ?? this.tipo,
      icono: icono ?? this.icono,
      creadoEn: creadoEn ?? this.creadoEn,
      actualizadoEn: actualizadoEn ?? this.actualizadoEn,
      eliminadoEn: eliminadoEn ?? this.eliminadoEn,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (tipo.present) {
      map['tipo'] = Variable<int>(tipo.value);
    }
    if (icono.present) {
      map['icono'] = Variable<String>(icono.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<String>(creadoEn.value);
    }
    if (actualizadoEn.present) {
      map['actualizado_en'] = Variable<String>(actualizadoEn.value);
    }
    if (eliminadoEn.present) {
      map['eliminado_en'] = Variable<String>(eliminadoEn.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CatalogoCategoriasCompanion(')
          ..write('id: $id, ')
          ..write('nombre: $nombre, ')
          ..write('tipo: $tipo, ')
          ..write('icono: $icono, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminadoEn: $eliminadoEn, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $EtiquetasTable extends Etiquetas
    with TableInfo<$EtiquetasTable, Etiqueta> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EtiquetasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idUsuarioMeta = const VerificationMeta(
    'idUsuario',
  );
  @override
  late final GeneratedColumn<String> idUsuario = GeneratedColumn<String>(
    'id_usuario',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
    'nombre',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _colorMeta = const VerificationMeta('color');
  @override
  late final GeneratedColumn<String> color = GeneratedColumn<String>(
    'color',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _creadoEnMeta = const VerificationMeta(
    'creadoEn',
  );
  @override
  late final GeneratedColumn<String> creadoEn = GeneratedColumn<String>(
    'creado_en',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _eliminadoEnMeta = const VerificationMeta(
    'eliminadoEn',
  );
  @override
  late final GeneratedColumn<String> eliminadoEn = GeneratedColumn<String>(
    'eliminado_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    idUsuario,
    nombre,
    color,
    creadoEn,
    eliminadoEn,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'etiquetas';
  @override
  VerificationContext validateIntegrity(
    Insertable<Etiqueta> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('id_usuario')) {
      context.handle(
        _idUsuarioMeta,
        idUsuario.isAcceptableOrUnknown(data['id_usuario']!, _idUsuarioMeta),
      );
    } else if (isInserting) {
      context.missing(_idUsuarioMeta);
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('color')) {
      context.handle(
        _colorMeta,
        color.isAcceptableOrUnknown(data['color']!, _colorMeta),
      );
    } else if (isInserting) {
      context.missing(_colorMeta);
    }
    if (data.containsKey('creado_en')) {
      context.handle(
        _creadoEnMeta,
        creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta),
      );
    } else if (isInserting) {
      context.missing(_creadoEnMeta);
    }
    if (data.containsKey('eliminado_en')) {
      context.handle(
        _eliminadoEnMeta,
        eliminadoEn.isAcceptableOrUnknown(
          data['eliminado_en']!,
          _eliminadoEnMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Etiqueta map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Etiqueta(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      idUsuario: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_usuario'],
      )!,
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      )!,
      color: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}color'],
      )!,
      creadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}creado_en'],
      )!,
      eliminadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}eliminado_en'],
      ),
    );
  }

  @override
  $EtiquetasTable createAlias(String alias) {
    return $EtiquetasTable(attachedDatabase, alias);
  }
}

class Etiqueta extends DataClass implements Insertable<Etiqueta> {
  final String id;
  final String idUsuario;
  final String nombre;
  final String color;
  final String creadoEn;
  final String? eliminadoEn;
  const Etiqueta({
    required this.id,
    required this.idUsuario,
    required this.nombre,
    required this.color,
    required this.creadoEn,
    this.eliminadoEn,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['id_usuario'] = Variable<String>(idUsuario);
    map['nombre'] = Variable<String>(nombre);
    map['color'] = Variable<String>(color);
    map['creado_en'] = Variable<String>(creadoEn);
    if (!nullToAbsent || eliminadoEn != null) {
      map['eliminado_en'] = Variable<String>(eliminadoEn);
    }
    return map;
  }

  EtiquetasCompanion toCompanion(bool nullToAbsent) {
    return EtiquetasCompanion(
      id: Value(id),
      idUsuario: Value(idUsuario),
      nombre: Value(nombre),
      color: Value(color),
      creadoEn: Value(creadoEn),
      eliminadoEn: eliminadoEn == null && nullToAbsent
          ? const Value.absent()
          : Value(eliminadoEn),
    );
  }

  factory Etiqueta.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Etiqueta(
      id: serializer.fromJson<String>(json['id']),
      idUsuario: serializer.fromJson<String>(json['idUsuario']),
      nombre: serializer.fromJson<String>(json['nombre']),
      color: serializer.fromJson<String>(json['color']),
      creadoEn: serializer.fromJson<String>(json['creadoEn']),
      eliminadoEn: serializer.fromJson<String?>(json['eliminadoEn']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'idUsuario': serializer.toJson<String>(idUsuario),
      'nombre': serializer.toJson<String>(nombre),
      'color': serializer.toJson<String>(color),
      'creadoEn': serializer.toJson<String>(creadoEn),
      'eliminadoEn': serializer.toJson<String?>(eliminadoEn),
    };
  }

  Etiqueta copyWith({
    String? id,
    String? idUsuario,
    String? nombre,
    String? color,
    String? creadoEn,
    Value<String?> eliminadoEn = const Value.absent(),
  }) => Etiqueta(
    id: id ?? this.id,
    idUsuario: idUsuario ?? this.idUsuario,
    nombre: nombre ?? this.nombre,
    color: color ?? this.color,
    creadoEn: creadoEn ?? this.creadoEn,
    eliminadoEn: eliminadoEn.present ? eliminadoEn.value : this.eliminadoEn,
  );
  Etiqueta copyWithCompanion(EtiquetasCompanion data) {
    return Etiqueta(
      id: data.id.present ? data.id.value : this.id,
      idUsuario: data.idUsuario.present ? data.idUsuario.value : this.idUsuario,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      color: data.color.present ? data.color.value : this.color,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
      eliminadoEn: data.eliminadoEn.present
          ? data.eliminadoEn.value
          : this.eliminadoEn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Etiqueta(')
          ..write('id: $id, ')
          ..write('idUsuario: $idUsuario, ')
          ..write('nombre: $nombre, ')
          ..write('color: $color, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('eliminadoEn: $eliminadoEn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, idUsuario, nombre, color, creadoEn, eliminadoEn);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Etiqueta &&
          other.id == this.id &&
          other.idUsuario == this.idUsuario &&
          other.nombre == this.nombre &&
          other.color == this.color &&
          other.creadoEn == this.creadoEn &&
          other.eliminadoEn == this.eliminadoEn);
}

class EtiquetasCompanion extends UpdateCompanion<Etiqueta> {
  final Value<String> id;
  final Value<String> idUsuario;
  final Value<String> nombre;
  final Value<String> color;
  final Value<String> creadoEn;
  final Value<String?> eliminadoEn;
  final Value<int> rowid;
  const EtiquetasCompanion({
    this.id = const Value.absent(),
    this.idUsuario = const Value.absent(),
    this.nombre = const Value.absent(),
    this.color = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.eliminadoEn = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  EtiquetasCompanion.insert({
    required String id,
    required String idUsuario,
    required String nombre,
    required String color,
    required String creadoEn,
    this.eliminadoEn = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       idUsuario = Value(idUsuario),
       nombre = Value(nombre),
       color = Value(color),
       creadoEn = Value(creadoEn);
  static Insertable<Etiqueta> custom({
    Expression<String>? id,
    Expression<String>? idUsuario,
    Expression<String>? nombre,
    Expression<String>? color,
    Expression<String>? creadoEn,
    Expression<String>? eliminadoEn,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (idUsuario != null) 'id_usuario': idUsuario,
      if (nombre != null) 'nombre': nombre,
      if (color != null) 'color': color,
      if (creadoEn != null) 'creado_en': creadoEn,
      if (eliminadoEn != null) 'eliminado_en': eliminadoEn,
      if (rowid != null) 'rowid': rowid,
    });
  }

  EtiquetasCompanion copyWith({
    Value<String>? id,
    Value<String>? idUsuario,
    Value<String>? nombre,
    Value<String>? color,
    Value<String>? creadoEn,
    Value<String?>? eliminadoEn,
    Value<int>? rowid,
  }) {
    return EtiquetasCompanion(
      id: id ?? this.id,
      idUsuario: idUsuario ?? this.idUsuario,
      nombre: nombre ?? this.nombre,
      color: color ?? this.color,
      creadoEn: creadoEn ?? this.creadoEn,
      eliminadoEn: eliminadoEn ?? this.eliminadoEn,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (idUsuario.present) {
      map['id_usuario'] = Variable<String>(idUsuario.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (color.present) {
      map['color'] = Variable<String>(color.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<String>(creadoEn.value);
    }
    if (eliminadoEn.present) {
      map['eliminado_en'] = Variable<String>(eliminadoEn.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EtiquetasCompanion(')
          ..write('id: $id, ')
          ..write('idUsuario: $idUsuario, ')
          ..write('nombre: $nombre, ')
          ..write('color: $color, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('eliminadoEn: $eliminadoEn, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TransaccionColaboradoresTable extends TransaccionColaboradores
    with TableInfo<$TransaccionColaboradoresTable, TransaccionColaboradore> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TransaccionColaboradoresTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idUsuarioMeta = const VerificationMeta(
    'idUsuario',
  );
  @override
  late final GeneratedColumn<String> idUsuario = GeneratedColumn<String>(
    'id_usuario',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idTransaccionMeta = const VerificationMeta(
    'idTransaccion',
  );
  @override
  late final GeneratedColumn<String> idTransaccion = GeneratedColumn<String>(
    'id_transaccion',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idUsuarioColaboradorMeta =
      const VerificationMeta('idUsuarioColaborador');
  @override
  late final GeneratedColumn<String> idUsuarioColaborador =
      GeneratedColumn<String>(
        'id_usuario_colaborador',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _nombreExternoMeta = const VerificationMeta(
    'nombreExterno',
  );
  @override
  late final GeneratedColumn<String> nombreExterno = GeneratedColumn<String>(
    'nombre_externo',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _montoParticipacionMeta =
      const VerificationMeta('montoParticipacion');
  @override
  late final GeneratedColumn<double> montoParticipacion =
      GeneratedColumn<double>(
        'monto_participacion',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _estadoPagoMeta = const VerificationMeta(
    'estadoPago',
  );
  @override
  late final GeneratedColumn<int> estadoPago = GeneratedColumn<int>(
    'estado_pago',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idPrestamoGeneradoMeta =
      const VerificationMeta('idPrestamoGenerado');
  @override
  late final GeneratedColumn<String> idPrestamoGenerado =
      GeneratedColumn<String>(
        'id_prestamo_generado',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _creadoEnMeta = const VerificationMeta(
    'creadoEn',
  );
  @override
  late final GeneratedColumn<String> creadoEn = GeneratedColumn<String>(
    'creado_en',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _actualizadoEnMeta = const VerificationMeta(
    'actualizadoEn',
  );
  @override
  late final GeneratedColumn<String> actualizadoEn = GeneratedColumn<String>(
    'actualizado_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _eliminadoEnMeta = const VerificationMeta(
    'eliminadoEn',
  );
  @override
  late final GeneratedColumn<String> eliminadoEn = GeneratedColumn<String>(
    'eliminado_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    idUsuario,
    idTransaccion,
    idUsuarioColaborador,
    nombreExterno,
    montoParticipacion,
    estadoPago,
    idPrestamoGenerado,
    creadoEn,
    actualizadoEn,
    eliminadoEn,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'transaccion_colaboradores';
  @override
  VerificationContext validateIntegrity(
    Insertable<TransaccionColaboradore> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('id_usuario')) {
      context.handle(
        _idUsuarioMeta,
        idUsuario.isAcceptableOrUnknown(data['id_usuario']!, _idUsuarioMeta),
      );
    } else if (isInserting) {
      context.missing(_idUsuarioMeta);
    }
    if (data.containsKey('id_transaccion')) {
      context.handle(
        _idTransaccionMeta,
        idTransaccion.isAcceptableOrUnknown(
          data['id_transaccion']!,
          _idTransaccionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_idTransaccionMeta);
    }
    if (data.containsKey('id_usuario_colaborador')) {
      context.handle(
        _idUsuarioColaboradorMeta,
        idUsuarioColaborador.isAcceptableOrUnknown(
          data['id_usuario_colaborador']!,
          _idUsuarioColaboradorMeta,
        ),
      );
    }
    if (data.containsKey('nombre_externo')) {
      context.handle(
        _nombreExternoMeta,
        nombreExterno.isAcceptableOrUnknown(
          data['nombre_externo']!,
          _nombreExternoMeta,
        ),
      );
    }
    if (data.containsKey('monto_participacion')) {
      context.handle(
        _montoParticipacionMeta,
        montoParticipacion.isAcceptableOrUnknown(
          data['monto_participacion']!,
          _montoParticipacionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_montoParticipacionMeta);
    }
    if (data.containsKey('estado_pago')) {
      context.handle(
        _estadoPagoMeta,
        estadoPago.isAcceptableOrUnknown(data['estado_pago']!, _estadoPagoMeta),
      );
    } else if (isInserting) {
      context.missing(_estadoPagoMeta);
    }
    if (data.containsKey('id_prestamo_generado')) {
      context.handle(
        _idPrestamoGeneradoMeta,
        idPrestamoGenerado.isAcceptableOrUnknown(
          data['id_prestamo_generado']!,
          _idPrestamoGeneradoMeta,
        ),
      );
    }
    if (data.containsKey('creado_en')) {
      context.handle(
        _creadoEnMeta,
        creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta),
      );
    } else if (isInserting) {
      context.missing(_creadoEnMeta);
    }
    if (data.containsKey('actualizado_en')) {
      context.handle(
        _actualizadoEnMeta,
        actualizadoEn.isAcceptableOrUnknown(
          data['actualizado_en']!,
          _actualizadoEnMeta,
        ),
      );
    }
    if (data.containsKey('eliminado_en')) {
      context.handle(
        _eliminadoEnMeta,
        eliminadoEn.isAcceptableOrUnknown(
          data['eliminado_en']!,
          _eliminadoEnMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TransaccionColaboradore map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TransaccionColaboradore(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      idUsuario: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_usuario'],
      )!,
      idTransaccion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_transaccion'],
      )!,
      idUsuarioColaborador: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_usuario_colaborador'],
      ),
      nombreExterno: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre_externo'],
      ),
      montoParticipacion: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}monto_participacion'],
      )!,
      estadoPago: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}estado_pago'],
      )!,
      idPrestamoGenerado: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_prestamo_generado'],
      ),
      creadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}creado_en'],
      )!,
      actualizadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}actualizado_en'],
      ),
      eliminadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}eliminado_en'],
      ),
    );
  }

  @override
  $TransaccionColaboradoresTable createAlias(String alias) {
    return $TransaccionColaboradoresTable(attachedDatabase, alias);
  }
}

class TransaccionColaboradore extends DataClass
    implements Insertable<TransaccionColaboradore> {
  final String id;
  final String idUsuario;
  final String idTransaccion;
  final String? idUsuarioColaborador;
  final String? nombreExterno;
  final double montoParticipacion;
  final int estadoPago;
  final String? idPrestamoGenerado;
  final String creadoEn;
  final String? actualizadoEn;
  final String? eliminadoEn;
  const TransaccionColaboradore({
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
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['id_usuario'] = Variable<String>(idUsuario);
    map['id_transaccion'] = Variable<String>(idTransaccion);
    if (!nullToAbsent || idUsuarioColaborador != null) {
      map['id_usuario_colaborador'] = Variable<String>(idUsuarioColaborador);
    }
    if (!nullToAbsent || nombreExterno != null) {
      map['nombre_externo'] = Variable<String>(nombreExterno);
    }
    map['monto_participacion'] = Variable<double>(montoParticipacion);
    map['estado_pago'] = Variable<int>(estadoPago);
    if (!nullToAbsent || idPrestamoGenerado != null) {
      map['id_prestamo_generado'] = Variable<String>(idPrestamoGenerado);
    }
    map['creado_en'] = Variable<String>(creadoEn);
    if (!nullToAbsent || actualizadoEn != null) {
      map['actualizado_en'] = Variable<String>(actualizadoEn);
    }
    if (!nullToAbsent || eliminadoEn != null) {
      map['eliminado_en'] = Variable<String>(eliminadoEn);
    }
    return map;
  }

  TransaccionColaboradoresCompanion toCompanion(bool nullToAbsent) {
    return TransaccionColaboradoresCompanion(
      id: Value(id),
      idUsuario: Value(idUsuario),
      idTransaccion: Value(idTransaccion),
      idUsuarioColaborador: idUsuarioColaborador == null && nullToAbsent
          ? const Value.absent()
          : Value(idUsuarioColaborador),
      nombreExterno: nombreExterno == null && nullToAbsent
          ? const Value.absent()
          : Value(nombreExterno),
      montoParticipacion: Value(montoParticipacion),
      estadoPago: Value(estadoPago),
      idPrestamoGenerado: idPrestamoGenerado == null && nullToAbsent
          ? const Value.absent()
          : Value(idPrestamoGenerado),
      creadoEn: Value(creadoEn),
      actualizadoEn: actualizadoEn == null && nullToAbsent
          ? const Value.absent()
          : Value(actualizadoEn),
      eliminadoEn: eliminadoEn == null && nullToAbsent
          ? const Value.absent()
          : Value(eliminadoEn),
    );
  }

  factory TransaccionColaboradore.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TransaccionColaboradore(
      id: serializer.fromJson<String>(json['id']),
      idUsuario: serializer.fromJson<String>(json['idUsuario']),
      idTransaccion: serializer.fromJson<String>(json['idTransaccion']),
      idUsuarioColaborador: serializer.fromJson<String?>(
        json['idUsuarioColaborador'],
      ),
      nombreExterno: serializer.fromJson<String?>(json['nombreExterno']),
      montoParticipacion: serializer.fromJson<double>(
        json['montoParticipacion'],
      ),
      estadoPago: serializer.fromJson<int>(json['estadoPago']),
      idPrestamoGenerado: serializer.fromJson<String?>(
        json['idPrestamoGenerado'],
      ),
      creadoEn: serializer.fromJson<String>(json['creadoEn']),
      actualizadoEn: serializer.fromJson<String?>(json['actualizadoEn']),
      eliminadoEn: serializer.fromJson<String?>(json['eliminadoEn']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'idUsuario': serializer.toJson<String>(idUsuario),
      'idTransaccion': serializer.toJson<String>(idTransaccion),
      'idUsuarioColaborador': serializer.toJson<String?>(idUsuarioColaborador),
      'nombreExterno': serializer.toJson<String?>(nombreExterno),
      'montoParticipacion': serializer.toJson<double>(montoParticipacion),
      'estadoPago': serializer.toJson<int>(estadoPago),
      'idPrestamoGenerado': serializer.toJson<String?>(idPrestamoGenerado),
      'creadoEn': serializer.toJson<String>(creadoEn),
      'actualizadoEn': serializer.toJson<String?>(actualizadoEn),
      'eliminadoEn': serializer.toJson<String?>(eliminadoEn),
    };
  }

  TransaccionColaboradore copyWith({
    String? id,
    String? idUsuario,
    String? idTransaccion,
    Value<String?> idUsuarioColaborador = const Value.absent(),
    Value<String?> nombreExterno = const Value.absent(),
    double? montoParticipacion,
    int? estadoPago,
    Value<String?> idPrestamoGenerado = const Value.absent(),
    String? creadoEn,
    Value<String?> actualizadoEn = const Value.absent(),
    Value<String?> eliminadoEn = const Value.absent(),
  }) => TransaccionColaboradore(
    id: id ?? this.id,
    idUsuario: idUsuario ?? this.idUsuario,
    idTransaccion: idTransaccion ?? this.idTransaccion,
    idUsuarioColaborador: idUsuarioColaborador.present
        ? idUsuarioColaborador.value
        : this.idUsuarioColaborador,
    nombreExterno: nombreExterno.present
        ? nombreExterno.value
        : this.nombreExterno,
    montoParticipacion: montoParticipacion ?? this.montoParticipacion,
    estadoPago: estadoPago ?? this.estadoPago,
    idPrestamoGenerado: idPrestamoGenerado.present
        ? idPrestamoGenerado.value
        : this.idPrestamoGenerado,
    creadoEn: creadoEn ?? this.creadoEn,
    actualizadoEn: actualizadoEn.present
        ? actualizadoEn.value
        : this.actualizadoEn,
    eliminadoEn: eliminadoEn.present ? eliminadoEn.value : this.eliminadoEn,
  );
  TransaccionColaboradore copyWithCompanion(
    TransaccionColaboradoresCompanion data,
  ) {
    return TransaccionColaboradore(
      id: data.id.present ? data.id.value : this.id,
      idUsuario: data.idUsuario.present ? data.idUsuario.value : this.idUsuario,
      idTransaccion: data.idTransaccion.present
          ? data.idTransaccion.value
          : this.idTransaccion,
      idUsuarioColaborador: data.idUsuarioColaborador.present
          ? data.idUsuarioColaborador.value
          : this.idUsuarioColaborador,
      nombreExterno: data.nombreExterno.present
          ? data.nombreExterno.value
          : this.nombreExterno,
      montoParticipacion: data.montoParticipacion.present
          ? data.montoParticipacion.value
          : this.montoParticipacion,
      estadoPago: data.estadoPago.present
          ? data.estadoPago.value
          : this.estadoPago,
      idPrestamoGenerado: data.idPrestamoGenerado.present
          ? data.idPrestamoGenerado.value
          : this.idPrestamoGenerado,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
      actualizadoEn: data.actualizadoEn.present
          ? data.actualizadoEn.value
          : this.actualizadoEn,
      eliminadoEn: data.eliminadoEn.present
          ? data.eliminadoEn.value
          : this.eliminadoEn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TransaccionColaboradore(')
          ..write('id: $id, ')
          ..write('idUsuario: $idUsuario, ')
          ..write('idTransaccion: $idTransaccion, ')
          ..write('idUsuarioColaborador: $idUsuarioColaborador, ')
          ..write('nombreExterno: $nombreExterno, ')
          ..write('montoParticipacion: $montoParticipacion, ')
          ..write('estadoPago: $estadoPago, ')
          ..write('idPrestamoGenerado: $idPrestamoGenerado, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminadoEn: $eliminadoEn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    idUsuario,
    idTransaccion,
    idUsuarioColaborador,
    nombreExterno,
    montoParticipacion,
    estadoPago,
    idPrestamoGenerado,
    creadoEn,
    actualizadoEn,
    eliminadoEn,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TransaccionColaboradore &&
          other.id == this.id &&
          other.idUsuario == this.idUsuario &&
          other.idTransaccion == this.idTransaccion &&
          other.idUsuarioColaborador == this.idUsuarioColaborador &&
          other.nombreExterno == this.nombreExterno &&
          other.montoParticipacion == this.montoParticipacion &&
          other.estadoPago == this.estadoPago &&
          other.idPrestamoGenerado == this.idPrestamoGenerado &&
          other.creadoEn == this.creadoEn &&
          other.actualizadoEn == this.actualizadoEn &&
          other.eliminadoEn == this.eliminadoEn);
}

class TransaccionColaboradoresCompanion
    extends UpdateCompanion<TransaccionColaboradore> {
  final Value<String> id;
  final Value<String> idUsuario;
  final Value<String> idTransaccion;
  final Value<String?> idUsuarioColaborador;
  final Value<String?> nombreExterno;
  final Value<double> montoParticipacion;
  final Value<int> estadoPago;
  final Value<String?> idPrestamoGenerado;
  final Value<String> creadoEn;
  final Value<String?> actualizadoEn;
  final Value<String?> eliminadoEn;
  final Value<int> rowid;
  const TransaccionColaboradoresCompanion({
    this.id = const Value.absent(),
    this.idUsuario = const Value.absent(),
    this.idTransaccion = const Value.absent(),
    this.idUsuarioColaborador = const Value.absent(),
    this.nombreExterno = const Value.absent(),
    this.montoParticipacion = const Value.absent(),
    this.estadoPago = const Value.absent(),
    this.idPrestamoGenerado = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.eliminadoEn = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TransaccionColaboradoresCompanion.insert({
    required String id,
    required String idUsuario,
    required String idTransaccion,
    this.idUsuarioColaborador = const Value.absent(),
    this.nombreExterno = const Value.absent(),
    required double montoParticipacion,
    required int estadoPago,
    this.idPrestamoGenerado = const Value.absent(),
    required String creadoEn,
    this.actualizadoEn = const Value.absent(),
    this.eliminadoEn = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       idUsuario = Value(idUsuario),
       idTransaccion = Value(idTransaccion),
       montoParticipacion = Value(montoParticipacion),
       estadoPago = Value(estadoPago),
       creadoEn = Value(creadoEn);
  static Insertable<TransaccionColaboradore> custom({
    Expression<String>? id,
    Expression<String>? idUsuario,
    Expression<String>? idTransaccion,
    Expression<String>? idUsuarioColaborador,
    Expression<String>? nombreExterno,
    Expression<double>? montoParticipacion,
    Expression<int>? estadoPago,
    Expression<String>? idPrestamoGenerado,
    Expression<String>? creadoEn,
    Expression<String>? actualizadoEn,
    Expression<String>? eliminadoEn,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (idUsuario != null) 'id_usuario': idUsuario,
      if (idTransaccion != null) 'id_transaccion': idTransaccion,
      if (idUsuarioColaborador != null)
        'id_usuario_colaborador': idUsuarioColaborador,
      if (nombreExterno != null) 'nombre_externo': nombreExterno,
      if (montoParticipacion != null) 'monto_participacion': montoParticipacion,
      if (estadoPago != null) 'estado_pago': estadoPago,
      if (idPrestamoGenerado != null)
        'id_prestamo_generado': idPrestamoGenerado,
      if (creadoEn != null) 'creado_en': creadoEn,
      if (actualizadoEn != null) 'actualizado_en': actualizadoEn,
      if (eliminadoEn != null) 'eliminado_en': eliminadoEn,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TransaccionColaboradoresCompanion copyWith({
    Value<String>? id,
    Value<String>? idUsuario,
    Value<String>? idTransaccion,
    Value<String?>? idUsuarioColaborador,
    Value<String?>? nombreExterno,
    Value<double>? montoParticipacion,
    Value<int>? estadoPago,
    Value<String?>? idPrestamoGenerado,
    Value<String>? creadoEn,
    Value<String?>? actualizadoEn,
    Value<String?>? eliminadoEn,
    Value<int>? rowid,
  }) {
    return TransaccionColaboradoresCompanion(
      id: id ?? this.id,
      idUsuario: idUsuario ?? this.idUsuario,
      idTransaccion: idTransaccion ?? this.idTransaccion,
      idUsuarioColaborador: idUsuarioColaborador ?? this.idUsuarioColaborador,
      nombreExterno: nombreExterno ?? this.nombreExterno,
      montoParticipacion: montoParticipacion ?? this.montoParticipacion,
      estadoPago: estadoPago ?? this.estadoPago,
      idPrestamoGenerado: idPrestamoGenerado ?? this.idPrestamoGenerado,
      creadoEn: creadoEn ?? this.creadoEn,
      actualizadoEn: actualizadoEn ?? this.actualizadoEn,
      eliminadoEn: eliminadoEn ?? this.eliminadoEn,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (idUsuario.present) {
      map['id_usuario'] = Variable<String>(idUsuario.value);
    }
    if (idTransaccion.present) {
      map['id_transaccion'] = Variable<String>(idTransaccion.value);
    }
    if (idUsuarioColaborador.present) {
      map['id_usuario_colaborador'] = Variable<String>(
        idUsuarioColaborador.value,
      );
    }
    if (nombreExterno.present) {
      map['nombre_externo'] = Variable<String>(nombreExterno.value);
    }
    if (montoParticipacion.present) {
      map['monto_participacion'] = Variable<double>(montoParticipacion.value);
    }
    if (estadoPago.present) {
      map['estado_pago'] = Variable<int>(estadoPago.value);
    }
    if (idPrestamoGenerado.present) {
      map['id_prestamo_generado'] = Variable<String>(idPrestamoGenerado.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<String>(creadoEn.value);
    }
    if (actualizadoEn.present) {
      map['actualizado_en'] = Variable<String>(actualizadoEn.value);
    }
    if (eliminadoEn.present) {
      map['eliminado_en'] = Variable<String>(eliminadoEn.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TransaccionColaboradoresCompanion(')
          ..write('id: $id, ')
          ..write('idUsuario: $idUsuario, ')
          ..write('idTransaccion: $idTransaccion, ')
          ..write('idUsuarioColaborador: $idUsuarioColaborador, ')
          ..write('nombreExterno: $nombreExterno, ')
          ..write('montoParticipacion: $montoParticipacion, ')
          ..write('estadoPago: $estadoPago, ')
          ..write('idPrestamoGenerado: $idPrestamoGenerado, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminadoEn: $eliminadoEn, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TransaccionDetallesTable extends TransaccionDetalles
    with TableInfo<$TransaccionDetallesTable, TransaccionDetalle> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TransaccionDetallesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idUsuarioMeta = const VerificationMeta(
    'idUsuario',
  );
  @override
  late final GeneratedColumn<String> idUsuario = GeneratedColumn<String>(
    'id_usuario',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idTransaccionMeta = const VerificationMeta(
    'idTransaccion',
  );
  @override
  late final GeneratedColumn<String> idTransaccion = GeneratedColumn<String>(
    'id_transaccion',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descripcionMeta = const VerificationMeta(
    'descripcion',
  );
  @override
  late final GeneratedColumn<String> descripcion = GeneratedColumn<String>(
    'descripcion',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cantidadMeta = const VerificationMeta(
    'cantidad',
  );
  @override
  late final GeneratedColumn<int> cantidad = GeneratedColumn<int>(
    'cantidad',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _precioUnitarioMeta = const VerificationMeta(
    'precioUnitario',
  );
  @override
  late final GeneratedColumn<double> precioUnitario = GeneratedColumn<double>(
    'precio_unitario',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _precioTotalMeta = const VerificationMeta(
    'precioTotal',
  );
  @override
  late final GeneratedColumn<double> precioTotal = GeneratedColumn<double>(
    'precio_total',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _creadoEnMeta = const VerificationMeta(
    'creadoEn',
  );
  @override
  late final GeneratedColumn<String> creadoEn = GeneratedColumn<String>(
    'creado_en',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _actualizadoEnMeta = const VerificationMeta(
    'actualizadoEn',
  );
  @override
  late final GeneratedColumn<String> actualizadoEn = GeneratedColumn<String>(
    'actualizado_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _eliminadoEnMeta = const VerificationMeta(
    'eliminadoEn',
  );
  @override
  late final GeneratedColumn<String> eliminadoEn = GeneratedColumn<String>(
    'eliminado_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    idUsuario,
    idTransaccion,
    descripcion,
    cantidad,
    precioUnitario,
    precioTotal,
    creadoEn,
    actualizadoEn,
    eliminadoEn,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'transaccion_detalles';
  @override
  VerificationContext validateIntegrity(
    Insertable<TransaccionDetalle> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('id_usuario')) {
      context.handle(
        _idUsuarioMeta,
        idUsuario.isAcceptableOrUnknown(data['id_usuario']!, _idUsuarioMeta),
      );
    } else if (isInserting) {
      context.missing(_idUsuarioMeta);
    }
    if (data.containsKey('id_transaccion')) {
      context.handle(
        _idTransaccionMeta,
        idTransaccion.isAcceptableOrUnknown(
          data['id_transaccion']!,
          _idTransaccionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_idTransaccionMeta);
    }
    if (data.containsKey('descripcion')) {
      context.handle(
        _descripcionMeta,
        descripcion.isAcceptableOrUnknown(
          data['descripcion']!,
          _descripcionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descripcionMeta);
    }
    if (data.containsKey('cantidad')) {
      context.handle(
        _cantidadMeta,
        cantidad.isAcceptableOrUnknown(data['cantidad']!, _cantidadMeta),
      );
    }
    if (data.containsKey('precio_unitario')) {
      context.handle(
        _precioUnitarioMeta,
        precioUnitario.isAcceptableOrUnknown(
          data['precio_unitario']!,
          _precioUnitarioMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_precioUnitarioMeta);
    }
    if (data.containsKey('precio_total')) {
      context.handle(
        _precioTotalMeta,
        precioTotal.isAcceptableOrUnknown(
          data['precio_total']!,
          _precioTotalMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_precioTotalMeta);
    }
    if (data.containsKey('creado_en')) {
      context.handle(
        _creadoEnMeta,
        creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta),
      );
    } else if (isInserting) {
      context.missing(_creadoEnMeta);
    }
    if (data.containsKey('actualizado_en')) {
      context.handle(
        _actualizadoEnMeta,
        actualizadoEn.isAcceptableOrUnknown(
          data['actualizado_en']!,
          _actualizadoEnMeta,
        ),
      );
    }
    if (data.containsKey('eliminado_en')) {
      context.handle(
        _eliminadoEnMeta,
        eliminadoEn.isAcceptableOrUnknown(
          data['eliminado_en']!,
          _eliminadoEnMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TransaccionDetalle map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TransaccionDetalle(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      idUsuario: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_usuario'],
      )!,
      idTransaccion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_transaccion'],
      )!,
      descripcion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}descripcion'],
      )!,
      cantidad: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cantidad'],
      )!,
      precioUnitario: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}precio_unitario'],
      )!,
      precioTotal: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}precio_total'],
      )!,
      creadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}creado_en'],
      )!,
      actualizadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}actualizado_en'],
      ),
      eliminadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}eliminado_en'],
      ),
    );
  }

  @override
  $TransaccionDetallesTable createAlias(String alias) {
    return $TransaccionDetallesTable(attachedDatabase, alias);
  }
}

class TransaccionDetalle extends DataClass
    implements Insertable<TransaccionDetalle> {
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
  const TransaccionDetalle({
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
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['id_usuario'] = Variable<String>(idUsuario);
    map['id_transaccion'] = Variable<String>(idTransaccion);
    map['descripcion'] = Variable<String>(descripcion);
    map['cantidad'] = Variable<int>(cantidad);
    map['precio_unitario'] = Variable<double>(precioUnitario);
    map['precio_total'] = Variable<double>(precioTotal);
    map['creado_en'] = Variable<String>(creadoEn);
    if (!nullToAbsent || actualizadoEn != null) {
      map['actualizado_en'] = Variable<String>(actualizadoEn);
    }
    if (!nullToAbsent || eliminadoEn != null) {
      map['eliminado_en'] = Variable<String>(eliminadoEn);
    }
    return map;
  }

  TransaccionDetallesCompanion toCompanion(bool nullToAbsent) {
    return TransaccionDetallesCompanion(
      id: Value(id),
      idUsuario: Value(idUsuario),
      idTransaccion: Value(idTransaccion),
      descripcion: Value(descripcion),
      cantidad: Value(cantidad),
      precioUnitario: Value(precioUnitario),
      precioTotal: Value(precioTotal),
      creadoEn: Value(creadoEn),
      actualizadoEn: actualizadoEn == null && nullToAbsent
          ? const Value.absent()
          : Value(actualizadoEn),
      eliminadoEn: eliminadoEn == null && nullToAbsent
          ? const Value.absent()
          : Value(eliminadoEn),
    );
  }

  factory TransaccionDetalle.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TransaccionDetalle(
      id: serializer.fromJson<String>(json['id']),
      idUsuario: serializer.fromJson<String>(json['idUsuario']),
      idTransaccion: serializer.fromJson<String>(json['idTransaccion']),
      descripcion: serializer.fromJson<String>(json['descripcion']),
      cantidad: serializer.fromJson<int>(json['cantidad']),
      precioUnitario: serializer.fromJson<double>(json['precioUnitario']),
      precioTotal: serializer.fromJson<double>(json['precioTotal']),
      creadoEn: serializer.fromJson<String>(json['creadoEn']),
      actualizadoEn: serializer.fromJson<String?>(json['actualizadoEn']),
      eliminadoEn: serializer.fromJson<String?>(json['eliminadoEn']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'idUsuario': serializer.toJson<String>(idUsuario),
      'idTransaccion': serializer.toJson<String>(idTransaccion),
      'descripcion': serializer.toJson<String>(descripcion),
      'cantidad': serializer.toJson<int>(cantidad),
      'precioUnitario': serializer.toJson<double>(precioUnitario),
      'precioTotal': serializer.toJson<double>(precioTotal),
      'creadoEn': serializer.toJson<String>(creadoEn),
      'actualizadoEn': serializer.toJson<String?>(actualizadoEn),
      'eliminadoEn': serializer.toJson<String?>(eliminadoEn),
    };
  }

  TransaccionDetalle copyWith({
    String? id,
    String? idUsuario,
    String? idTransaccion,
    String? descripcion,
    int? cantidad,
    double? precioUnitario,
    double? precioTotal,
    String? creadoEn,
    Value<String?> actualizadoEn = const Value.absent(),
    Value<String?> eliminadoEn = const Value.absent(),
  }) => TransaccionDetalle(
    id: id ?? this.id,
    idUsuario: idUsuario ?? this.idUsuario,
    idTransaccion: idTransaccion ?? this.idTransaccion,
    descripcion: descripcion ?? this.descripcion,
    cantidad: cantidad ?? this.cantidad,
    precioUnitario: precioUnitario ?? this.precioUnitario,
    precioTotal: precioTotal ?? this.precioTotal,
    creadoEn: creadoEn ?? this.creadoEn,
    actualizadoEn: actualizadoEn.present
        ? actualizadoEn.value
        : this.actualizadoEn,
    eliminadoEn: eliminadoEn.present ? eliminadoEn.value : this.eliminadoEn,
  );
  TransaccionDetalle copyWithCompanion(TransaccionDetallesCompanion data) {
    return TransaccionDetalle(
      id: data.id.present ? data.id.value : this.id,
      idUsuario: data.idUsuario.present ? data.idUsuario.value : this.idUsuario,
      idTransaccion: data.idTransaccion.present
          ? data.idTransaccion.value
          : this.idTransaccion,
      descripcion: data.descripcion.present
          ? data.descripcion.value
          : this.descripcion,
      cantidad: data.cantidad.present ? data.cantidad.value : this.cantidad,
      precioUnitario: data.precioUnitario.present
          ? data.precioUnitario.value
          : this.precioUnitario,
      precioTotal: data.precioTotal.present
          ? data.precioTotal.value
          : this.precioTotal,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
      actualizadoEn: data.actualizadoEn.present
          ? data.actualizadoEn.value
          : this.actualizadoEn,
      eliminadoEn: data.eliminadoEn.present
          ? data.eliminadoEn.value
          : this.eliminadoEn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TransaccionDetalle(')
          ..write('id: $id, ')
          ..write('idUsuario: $idUsuario, ')
          ..write('idTransaccion: $idTransaccion, ')
          ..write('descripcion: $descripcion, ')
          ..write('cantidad: $cantidad, ')
          ..write('precioUnitario: $precioUnitario, ')
          ..write('precioTotal: $precioTotal, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminadoEn: $eliminadoEn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    idUsuario,
    idTransaccion,
    descripcion,
    cantidad,
    precioUnitario,
    precioTotal,
    creadoEn,
    actualizadoEn,
    eliminadoEn,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TransaccionDetalle &&
          other.id == this.id &&
          other.idUsuario == this.idUsuario &&
          other.idTransaccion == this.idTransaccion &&
          other.descripcion == this.descripcion &&
          other.cantidad == this.cantidad &&
          other.precioUnitario == this.precioUnitario &&
          other.precioTotal == this.precioTotal &&
          other.creadoEn == this.creadoEn &&
          other.actualizadoEn == this.actualizadoEn &&
          other.eliminadoEn == this.eliminadoEn);
}

class TransaccionDetallesCompanion extends UpdateCompanion<TransaccionDetalle> {
  final Value<String> id;
  final Value<String> idUsuario;
  final Value<String> idTransaccion;
  final Value<String> descripcion;
  final Value<int> cantidad;
  final Value<double> precioUnitario;
  final Value<double> precioTotal;
  final Value<String> creadoEn;
  final Value<String?> actualizadoEn;
  final Value<String?> eliminadoEn;
  final Value<int> rowid;
  const TransaccionDetallesCompanion({
    this.id = const Value.absent(),
    this.idUsuario = const Value.absent(),
    this.idTransaccion = const Value.absent(),
    this.descripcion = const Value.absent(),
    this.cantidad = const Value.absent(),
    this.precioUnitario = const Value.absent(),
    this.precioTotal = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.eliminadoEn = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TransaccionDetallesCompanion.insert({
    required String id,
    required String idUsuario,
    required String idTransaccion,
    required String descripcion,
    this.cantidad = const Value.absent(),
    required double precioUnitario,
    required double precioTotal,
    required String creadoEn,
    this.actualizadoEn = const Value.absent(),
    this.eliminadoEn = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       idUsuario = Value(idUsuario),
       idTransaccion = Value(idTransaccion),
       descripcion = Value(descripcion),
       precioUnitario = Value(precioUnitario),
       precioTotal = Value(precioTotal),
       creadoEn = Value(creadoEn);
  static Insertable<TransaccionDetalle> custom({
    Expression<String>? id,
    Expression<String>? idUsuario,
    Expression<String>? idTransaccion,
    Expression<String>? descripcion,
    Expression<int>? cantidad,
    Expression<double>? precioUnitario,
    Expression<double>? precioTotal,
    Expression<String>? creadoEn,
    Expression<String>? actualizadoEn,
    Expression<String>? eliminadoEn,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (idUsuario != null) 'id_usuario': idUsuario,
      if (idTransaccion != null) 'id_transaccion': idTransaccion,
      if (descripcion != null) 'descripcion': descripcion,
      if (cantidad != null) 'cantidad': cantidad,
      if (precioUnitario != null) 'precio_unitario': precioUnitario,
      if (precioTotal != null) 'precio_total': precioTotal,
      if (creadoEn != null) 'creado_en': creadoEn,
      if (actualizadoEn != null) 'actualizado_en': actualizadoEn,
      if (eliminadoEn != null) 'eliminado_en': eliminadoEn,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TransaccionDetallesCompanion copyWith({
    Value<String>? id,
    Value<String>? idUsuario,
    Value<String>? idTransaccion,
    Value<String>? descripcion,
    Value<int>? cantidad,
    Value<double>? precioUnitario,
    Value<double>? precioTotal,
    Value<String>? creadoEn,
    Value<String?>? actualizadoEn,
    Value<String?>? eliminadoEn,
    Value<int>? rowid,
  }) {
    return TransaccionDetallesCompanion(
      id: id ?? this.id,
      idUsuario: idUsuario ?? this.idUsuario,
      idTransaccion: idTransaccion ?? this.idTransaccion,
      descripcion: descripcion ?? this.descripcion,
      cantidad: cantidad ?? this.cantidad,
      precioUnitario: precioUnitario ?? this.precioUnitario,
      precioTotal: precioTotal ?? this.precioTotal,
      creadoEn: creadoEn ?? this.creadoEn,
      actualizadoEn: actualizadoEn ?? this.actualizadoEn,
      eliminadoEn: eliminadoEn ?? this.eliminadoEn,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (idUsuario.present) {
      map['id_usuario'] = Variable<String>(idUsuario.value);
    }
    if (idTransaccion.present) {
      map['id_transaccion'] = Variable<String>(idTransaccion.value);
    }
    if (descripcion.present) {
      map['descripcion'] = Variable<String>(descripcion.value);
    }
    if (cantidad.present) {
      map['cantidad'] = Variable<int>(cantidad.value);
    }
    if (precioUnitario.present) {
      map['precio_unitario'] = Variable<double>(precioUnitario.value);
    }
    if (precioTotal.present) {
      map['precio_total'] = Variable<double>(precioTotal.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<String>(creadoEn.value);
    }
    if (actualizadoEn.present) {
      map['actualizado_en'] = Variable<String>(actualizadoEn.value);
    }
    if (eliminadoEn.present) {
      map['eliminado_en'] = Variable<String>(eliminadoEn.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TransaccionDetallesCompanion(')
          ..write('id: $id, ')
          ..write('idUsuario: $idUsuario, ')
          ..write('idTransaccion: $idTransaccion, ')
          ..write('descripcion: $descripcion, ')
          ..write('cantidad: $cantidad, ')
          ..write('precioUnitario: $precioUnitario, ')
          ..write('precioTotal: $precioTotal, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminadoEn: $eliminadoEn, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TransaccionCuotasTable extends TransaccionCuotas
    with TableInfo<$TransaccionCuotasTable, TransaccionCuota> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TransaccionCuotasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idUsuarioMeta = const VerificationMeta(
    'idUsuario',
  );
  @override
  late final GeneratedColumn<String> idUsuario = GeneratedColumn<String>(
    'id_usuario',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idTransaccionMadreMeta =
      const VerificationMeta('idTransaccionMadre');
  @override
  late final GeneratedColumn<String> idTransaccionMadre =
      GeneratedColumn<String>(
        'id_transaccion_madre',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _numeroCuotaMeta = const VerificationMeta(
    'numeroCuota',
  );
  @override
  late final GeneratedColumn<int> numeroCuota = GeneratedColumn<int>(
    'numero_cuota',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cuotaBaseMeta = const VerificationMeta(
    'cuotaBase',
  );
  @override
  late final GeneratedColumn<double> cuotaBase = GeneratedColumn<double>(
    'cuota_base',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _interesMeta = const VerificationMeta(
    'interes',
  );
  @override
  late final GeneratedColumn<double> interes = GeneratedColumn<double>(
    'interes',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amortizacionPrincipalMeta =
      const VerificationMeta('amortizacionPrincipal');
  @override
  late final GeneratedColumn<double> amortizacionPrincipal =
      GeneratedColumn<double>(
        'amortizacion_principal',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _seguroMeta = const VerificationMeta('seguro');
  @override
  late final GeneratedColumn<double> seguro = GeneratedColumn<double>(
    'seguro',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totalCuotaMeta = const VerificationMeta(
    'totalCuota',
  );
  @override
  late final GeneratedColumn<double> totalCuota = GeneratedColumn<double>(
    'total_cuota',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _saldoRestanteMeta = const VerificationMeta(
    'saldoRestante',
  );
  @override
  late final GeneratedColumn<double> saldoRestante = GeneratedColumn<double>(
    'saldo_restante',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fechaCobroEstimadaMeta =
      const VerificationMeta('fechaCobroEstimada');
  @override
  late final GeneratedColumn<String> fechaCobroEstimada =
      GeneratedColumn<String>(
        'fecha_cobro_estimada',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _estadoPagoMeta = const VerificationMeta(
    'estadoPago',
  );
  @override
  late final GeneratedColumn<int> estadoPago = GeneratedColumn<int>(
    'estado_pago',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idTransaccionPagoMeta = const VerificationMeta(
    'idTransaccionPago',
  );
  @override
  late final GeneratedColumn<String> idTransaccionPago =
      GeneratedColumn<String>(
        'id_transaccion_pago',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _creadoEnMeta = const VerificationMeta(
    'creadoEn',
  );
  @override
  late final GeneratedColumn<String> creadoEn = GeneratedColumn<String>(
    'creado_en',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _actualizadoEnMeta = const VerificationMeta(
    'actualizadoEn',
  );
  @override
  late final GeneratedColumn<String> actualizadoEn = GeneratedColumn<String>(
    'actualizado_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _eliminadoEnMeta = const VerificationMeta(
    'eliminadoEn',
  );
  @override
  late final GeneratedColumn<String> eliminadoEn = GeneratedColumn<String>(
    'eliminado_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    idUsuario,
    idTransaccionMadre,
    numeroCuota,
    cuotaBase,
    interes,
    amortizacionPrincipal,
    seguro,
    totalCuota,
    saldoRestante,
    fechaCobroEstimada,
    estadoPago,
    idTransaccionPago,
    creadoEn,
    actualizadoEn,
    eliminadoEn,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'transaccion_cuotas';
  @override
  VerificationContext validateIntegrity(
    Insertable<TransaccionCuota> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('id_usuario')) {
      context.handle(
        _idUsuarioMeta,
        idUsuario.isAcceptableOrUnknown(data['id_usuario']!, _idUsuarioMeta),
      );
    } else if (isInserting) {
      context.missing(_idUsuarioMeta);
    }
    if (data.containsKey('id_transaccion_madre')) {
      context.handle(
        _idTransaccionMadreMeta,
        idTransaccionMadre.isAcceptableOrUnknown(
          data['id_transaccion_madre']!,
          _idTransaccionMadreMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_idTransaccionMadreMeta);
    }
    if (data.containsKey('numero_cuota')) {
      context.handle(
        _numeroCuotaMeta,
        numeroCuota.isAcceptableOrUnknown(
          data['numero_cuota']!,
          _numeroCuotaMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_numeroCuotaMeta);
    }
    if (data.containsKey('cuota_base')) {
      context.handle(
        _cuotaBaseMeta,
        cuotaBase.isAcceptableOrUnknown(data['cuota_base']!, _cuotaBaseMeta),
      );
    } else if (isInserting) {
      context.missing(_cuotaBaseMeta);
    }
    if (data.containsKey('interes')) {
      context.handle(
        _interesMeta,
        interes.isAcceptableOrUnknown(data['interes']!, _interesMeta),
      );
    } else if (isInserting) {
      context.missing(_interesMeta);
    }
    if (data.containsKey('amortizacion_principal')) {
      context.handle(
        _amortizacionPrincipalMeta,
        amortizacionPrincipal.isAcceptableOrUnknown(
          data['amortizacion_principal']!,
          _amortizacionPrincipalMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_amortizacionPrincipalMeta);
    }
    if (data.containsKey('seguro')) {
      context.handle(
        _seguroMeta,
        seguro.isAcceptableOrUnknown(data['seguro']!, _seguroMeta),
      );
    } else if (isInserting) {
      context.missing(_seguroMeta);
    }
    if (data.containsKey('total_cuota')) {
      context.handle(
        _totalCuotaMeta,
        totalCuota.isAcceptableOrUnknown(data['total_cuota']!, _totalCuotaMeta),
      );
    } else if (isInserting) {
      context.missing(_totalCuotaMeta);
    }
    if (data.containsKey('saldo_restante')) {
      context.handle(
        _saldoRestanteMeta,
        saldoRestante.isAcceptableOrUnknown(
          data['saldo_restante']!,
          _saldoRestanteMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_saldoRestanteMeta);
    }
    if (data.containsKey('fecha_cobro_estimada')) {
      context.handle(
        _fechaCobroEstimadaMeta,
        fechaCobroEstimada.isAcceptableOrUnknown(
          data['fecha_cobro_estimada']!,
          _fechaCobroEstimadaMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_fechaCobroEstimadaMeta);
    }
    if (data.containsKey('estado_pago')) {
      context.handle(
        _estadoPagoMeta,
        estadoPago.isAcceptableOrUnknown(data['estado_pago']!, _estadoPagoMeta),
      );
    } else if (isInserting) {
      context.missing(_estadoPagoMeta);
    }
    if (data.containsKey('id_transaccion_pago')) {
      context.handle(
        _idTransaccionPagoMeta,
        idTransaccionPago.isAcceptableOrUnknown(
          data['id_transaccion_pago']!,
          _idTransaccionPagoMeta,
        ),
      );
    }
    if (data.containsKey('creado_en')) {
      context.handle(
        _creadoEnMeta,
        creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta),
      );
    } else if (isInserting) {
      context.missing(_creadoEnMeta);
    }
    if (data.containsKey('actualizado_en')) {
      context.handle(
        _actualizadoEnMeta,
        actualizadoEn.isAcceptableOrUnknown(
          data['actualizado_en']!,
          _actualizadoEnMeta,
        ),
      );
    }
    if (data.containsKey('eliminado_en')) {
      context.handle(
        _eliminadoEnMeta,
        eliminadoEn.isAcceptableOrUnknown(
          data['eliminado_en']!,
          _eliminadoEnMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TransaccionCuota map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TransaccionCuota(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      idUsuario: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_usuario'],
      )!,
      idTransaccionMadre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_transaccion_madre'],
      )!,
      numeroCuota: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}numero_cuota'],
      )!,
      cuotaBase: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}cuota_base'],
      )!,
      interes: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}interes'],
      )!,
      amortizacionPrincipal: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}amortizacion_principal'],
      )!,
      seguro: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}seguro'],
      )!,
      totalCuota: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}total_cuota'],
      )!,
      saldoRestante: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}saldo_restante'],
      )!,
      fechaCobroEstimada: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fecha_cobro_estimada'],
      )!,
      estadoPago: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}estado_pago'],
      )!,
      idTransaccionPago: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_transaccion_pago'],
      ),
      creadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}creado_en'],
      )!,
      actualizadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}actualizado_en'],
      ),
      eliminadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}eliminado_en'],
      ),
    );
  }

  @override
  $TransaccionCuotasTable createAlias(String alias) {
    return $TransaccionCuotasTable(attachedDatabase, alias);
  }
}

class TransaccionCuota extends DataClass
    implements Insertable<TransaccionCuota> {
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
  final int estadoPago;
  final String? idTransaccionPago;
  final String creadoEn;
  final String? actualizadoEn;
  final String? eliminadoEn;
  const TransaccionCuota({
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
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['id_usuario'] = Variable<String>(idUsuario);
    map['id_transaccion_madre'] = Variable<String>(idTransaccionMadre);
    map['numero_cuota'] = Variable<int>(numeroCuota);
    map['cuota_base'] = Variable<double>(cuotaBase);
    map['interes'] = Variable<double>(interes);
    map['amortizacion_principal'] = Variable<double>(amortizacionPrincipal);
    map['seguro'] = Variable<double>(seguro);
    map['total_cuota'] = Variable<double>(totalCuota);
    map['saldo_restante'] = Variable<double>(saldoRestante);
    map['fecha_cobro_estimada'] = Variable<String>(fechaCobroEstimada);
    map['estado_pago'] = Variable<int>(estadoPago);
    if (!nullToAbsent || idTransaccionPago != null) {
      map['id_transaccion_pago'] = Variable<String>(idTransaccionPago);
    }
    map['creado_en'] = Variable<String>(creadoEn);
    if (!nullToAbsent || actualizadoEn != null) {
      map['actualizado_en'] = Variable<String>(actualizadoEn);
    }
    if (!nullToAbsent || eliminadoEn != null) {
      map['eliminado_en'] = Variable<String>(eliminadoEn);
    }
    return map;
  }

  TransaccionCuotasCompanion toCompanion(bool nullToAbsent) {
    return TransaccionCuotasCompanion(
      id: Value(id),
      idUsuario: Value(idUsuario),
      idTransaccionMadre: Value(idTransaccionMadre),
      numeroCuota: Value(numeroCuota),
      cuotaBase: Value(cuotaBase),
      interes: Value(interes),
      amortizacionPrincipal: Value(amortizacionPrincipal),
      seguro: Value(seguro),
      totalCuota: Value(totalCuota),
      saldoRestante: Value(saldoRestante),
      fechaCobroEstimada: Value(fechaCobroEstimada),
      estadoPago: Value(estadoPago),
      idTransaccionPago: idTransaccionPago == null && nullToAbsent
          ? const Value.absent()
          : Value(idTransaccionPago),
      creadoEn: Value(creadoEn),
      actualizadoEn: actualizadoEn == null && nullToAbsent
          ? const Value.absent()
          : Value(actualizadoEn),
      eliminadoEn: eliminadoEn == null && nullToAbsent
          ? const Value.absent()
          : Value(eliminadoEn),
    );
  }

  factory TransaccionCuota.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TransaccionCuota(
      id: serializer.fromJson<String>(json['id']),
      idUsuario: serializer.fromJson<String>(json['idUsuario']),
      idTransaccionMadre: serializer.fromJson<String>(
        json['idTransaccionMadre'],
      ),
      numeroCuota: serializer.fromJson<int>(json['numeroCuota']),
      cuotaBase: serializer.fromJson<double>(json['cuotaBase']),
      interes: serializer.fromJson<double>(json['interes']),
      amortizacionPrincipal: serializer.fromJson<double>(
        json['amortizacionPrincipal'],
      ),
      seguro: serializer.fromJson<double>(json['seguro']),
      totalCuota: serializer.fromJson<double>(json['totalCuota']),
      saldoRestante: serializer.fromJson<double>(json['saldoRestante']),
      fechaCobroEstimada: serializer.fromJson<String>(
        json['fechaCobroEstimada'],
      ),
      estadoPago: serializer.fromJson<int>(json['estadoPago']),
      idTransaccionPago: serializer.fromJson<String?>(
        json['idTransaccionPago'],
      ),
      creadoEn: serializer.fromJson<String>(json['creadoEn']),
      actualizadoEn: serializer.fromJson<String?>(json['actualizadoEn']),
      eliminadoEn: serializer.fromJson<String?>(json['eliminadoEn']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'idUsuario': serializer.toJson<String>(idUsuario),
      'idTransaccionMadre': serializer.toJson<String>(idTransaccionMadre),
      'numeroCuota': serializer.toJson<int>(numeroCuota),
      'cuotaBase': serializer.toJson<double>(cuotaBase),
      'interes': serializer.toJson<double>(interes),
      'amortizacionPrincipal': serializer.toJson<double>(amortizacionPrincipal),
      'seguro': serializer.toJson<double>(seguro),
      'totalCuota': serializer.toJson<double>(totalCuota),
      'saldoRestante': serializer.toJson<double>(saldoRestante),
      'fechaCobroEstimada': serializer.toJson<String>(fechaCobroEstimada),
      'estadoPago': serializer.toJson<int>(estadoPago),
      'idTransaccionPago': serializer.toJson<String?>(idTransaccionPago),
      'creadoEn': serializer.toJson<String>(creadoEn),
      'actualizadoEn': serializer.toJson<String?>(actualizadoEn),
      'eliminadoEn': serializer.toJson<String?>(eliminadoEn),
    };
  }

  TransaccionCuota copyWith({
    String? id,
    String? idUsuario,
    String? idTransaccionMadre,
    int? numeroCuota,
    double? cuotaBase,
    double? interes,
    double? amortizacionPrincipal,
    double? seguro,
    double? totalCuota,
    double? saldoRestante,
    String? fechaCobroEstimada,
    int? estadoPago,
    Value<String?> idTransaccionPago = const Value.absent(),
    String? creadoEn,
    Value<String?> actualizadoEn = const Value.absent(),
    Value<String?> eliminadoEn = const Value.absent(),
  }) => TransaccionCuota(
    id: id ?? this.id,
    idUsuario: idUsuario ?? this.idUsuario,
    idTransaccionMadre: idTransaccionMadre ?? this.idTransaccionMadre,
    numeroCuota: numeroCuota ?? this.numeroCuota,
    cuotaBase: cuotaBase ?? this.cuotaBase,
    interes: interes ?? this.interes,
    amortizacionPrincipal: amortizacionPrincipal ?? this.amortizacionPrincipal,
    seguro: seguro ?? this.seguro,
    totalCuota: totalCuota ?? this.totalCuota,
    saldoRestante: saldoRestante ?? this.saldoRestante,
    fechaCobroEstimada: fechaCobroEstimada ?? this.fechaCobroEstimada,
    estadoPago: estadoPago ?? this.estadoPago,
    idTransaccionPago: idTransaccionPago.present
        ? idTransaccionPago.value
        : this.idTransaccionPago,
    creadoEn: creadoEn ?? this.creadoEn,
    actualizadoEn: actualizadoEn.present
        ? actualizadoEn.value
        : this.actualizadoEn,
    eliminadoEn: eliminadoEn.present ? eliminadoEn.value : this.eliminadoEn,
  );
  TransaccionCuota copyWithCompanion(TransaccionCuotasCompanion data) {
    return TransaccionCuota(
      id: data.id.present ? data.id.value : this.id,
      idUsuario: data.idUsuario.present ? data.idUsuario.value : this.idUsuario,
      idTransaccionMadre: data.idTransaccionMadre.present
          ? data.idTransaccionMadre.value
          : this.idTransaccionMadre,
      numeroCuota: data.numeroCuota.present
          ? data.numeroCuota.value
          : this.numeroCuota,
      cuotaBase: data.cuotaBase.present ? data.cuotaBase.value : this.cuotaBase,
      interes: data.interes.present ? data.interes.value : this.interes,
      amortizacionPrincipal: data.amortizacionPrincipal.present
          ? data.amortizacionPrincipal.value
          : this.amortizacionPrincipal,
      seguro: data.seguro.present ? data.seguro.value : this.seguro,
      totalCuota: data.totalCuota.present
          ? data.totalCuota.value
          : this.totalCuota,
      saldoRestante: data.saldoRestante.present
          ? data.saldoRestante.value
          : this.saldoRestante,
      fechaCobroEstimada: data.fechaCobroEstimada.present
          ? data.fechaCobroEstimada.value
          : this.fechaCobroEstimada,
      estadoPago: data.estadoPago.present
          ? data.estadoPago.value
          : this.estadoPago,
      idTransaccionPago: data.idTransaccionPago.present
          ? data.idTransaccionPago.value
          : this.idTransaccionPago,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
      actualizadoEn: data.actualizadoEn.present
          ? data.actualizadoEn.value
          : this.actualizadoEn,
      eliminadoEn: data.eliminadoEn.present
          ? data.eliminadoEn.value
          : this.eliminadoEn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TransaccionCuota(')
          ..write('id: $id, ')
          ..write('idUsuario: $idUsuario, ')
          ..write('idTransaccionMadre: $idTransaccionMadre, ')
          ..write('numeroCuota: $numeroCuota, ')
          ..write('cuotaBase: $cuotaBase, ')
          ..write('interes: $interes, ')
          ..write('amortizacionPrincipal: $amortizacionPrincipal, ')
          ..write('seguro: $seguro, ')
          ..write('totalCuota: $totalCuota, ')
          ..write('saldoRestante: $saldoRestante, ')
          ..write('fechaCobroEstimada: $fechaCobroEstimada, ')
          ..write('estadoPago: $estadoPago, ')
          ..write('idTransaccionPago: $idTransaccionPago, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminadoEn: $eliminadoEn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    idUsuario,
    idTransaccionMadre,
    numeroCuota,
    cuotaBase,
    interes,
    amortizacionPrincipal,
    seguro,
    totalCuota,
    saldoRestante,
    fechaCobroEstimada,
    estadoPago,
    idTransaccionPago,
    creadoEn,
    actualizadoEn,
    eliminadoEn,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TransaccionCuota &&
          other.id == this.id &&
          other.idUsuario == this.idUsuario &&
          other.idTransaccionMadre == this.idTransaccionMadre &&
          other.numeroCuota == this.numeroCuota &&
          other.cuotaBase == this.cuotaBase &&
          other.interes == this.interes &&
          other.amortizacionPrincipal == this.amortizacionPrincipal &&
          other.seguro == this.seguro &&
          other.totalCuota == this.totalCuota &&
          other.saldoRestante == this.saldoRestante &&
          other.fechaCobroEstimada == this.fechaCobroEstimada &&
          other.estadoPago == this.estadoPago &&
          other.idTransaccionPago == this.idTransaccionPago &&
          other.creadoEn == this.creadoEn &&
          other.actualizadoEn == this.actualizadoEn &&
          other.eliminadoEn == this.eliminadoEn);
}

class TransaccionCuotasCompanion extends UpdateCompanion<TransaccionCuota> {
  final Value<String> id;
  final Value<String> idUsuario;
  final Value<String> idTransaccionMadre;
  final Value<int> numeroCuota;
  final Value<double> cuotaBase;
  final Value<double> interes;
  final Value<double> amortizacionPrincipal;
  final Value<double> seguro;
  final Value<double> totalCuota;
  final Value<double> saldoRestante;
  final Value<String> fechaCobroEstimada;
  final Value<int> estadoPago;
  final Value<String?> idTransaccionPago;
  final Value<String> creadoEn;
  final Value<String?> actualizadoEn;
  final Value<String?> eliminadoEn;
  final Value<int> rowid;
  const TransaccionCuotasCompanion({
    this.id = const Value.absent(),
    this.idUsuario = const Value.absent(),
    this.idTransaccionMadre = const Value.absent(),
    this.numeroCuota = const Value.absent(),
    this.cuotaBase = const Value.absent(),
    this.interes = const Value.absent(),
    this.amortizacionPrincipal = const Value.absent(),
    this.seguro = const Value.absent(),
    this.totalCuota = const Value.absent(),
    this.saldoRestante = const Value.absent(),
    this.fechaCobroEstimada = const Value.absent(),
    this.estadoPago = const Value.absent(),
    this.idTransaccionPago = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.actualizadoEn = const Value.absent(),
    this.eliminadoEn = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TransaccionCuotasCompanion.insert({
    required String id,
    required String idUsuario,
    required String idTransaccionMadre,
    required int numeroCuota,
    required double cuotaBase,
    required double interes,
    required double amortizacionPrincipal,
    required double seguro,
    required double totalCuota,
    required double saldoRestante,
    required String fechaCobroEstimada,
    required int estadoPago,
    this.idTransaccionPago = const Value.absent(),
    required String creadoEn,
    this.actualizadoEn = const Value.absent(),
    this.eliminadoEn = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       idUsuario = Value(idUsuario),
       idTransaccionMadre = Value(idTransaccionMadre),
       numeroCuota = Value(numeroCuota),
       cuotaBase = Value(cuotaBase),
       interes = Value(interes),
       amortizacionPrincipal = Value(amortizacionPrincipal),
       seguro = Value(seguro),
       totalCuota = Value(totalCuota),
       saldoRestante = Value(saldoRestante),
       fechaCobroEstimada = Value(fechaCobroEstimada),
       estadoPago = Value(estadoPago),
       creadoEn = Value(creadoEn);
  static Insertable<TransaccionCuota> custom({
    Expression<String>? id,
    Expression<String>? idUsuario,
    Expression<String>? idTransaccionMadre,
    Expression<int>? numeroCuota,
    Expression<double>? cuotaBase,
    Expression<double>? interes,
    Expression<double>? amortizacionPrincipal,
    Expression<double>? seguro,
    Expression<double>? totalCuota,
    Expression<double>? saldoRestante,
    Expression<String>? fechaCobroEstimada,
    Expression<int>? estadoPago,
    Expression<String>? idTransaccionPago,
    Expression<String>? creadoEn,
    Expression<String>? actualizadoEn,
    Expression<String>? eliminadoEn,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (idUsuario != null) 'id_usuario': idUsuario,
      if (idTransaccionMadre != null)
        'id_transaccion_madre': idTransaccionMadre,
      if (numeroCuota != null) 'numero_cuota': numeroCuota,
      if (cuotaBase != null) 'cuota_base': cuotaBase,
      if (interes != null) 'interes': interes,
      if (amortizacionPrincipal != null)
        'amortizacion_principal': amortizacionPrincipal,
      if (seguro != null) 'seguro': seguro,
      if (totalCuota != null) 'total_cuota': totalCuota,
      if (saldoRestante != null) 'saldo_restante': saldoRestante,
      if (fechaCobroEstimada != null)
        'fecha_cobro_estimada': fechaCobroEstimada,
      if (estadoPago != null) 'estado_pago': estadoPago,
      if (idTransaccionPago != null) 'id_transaccion_pago': idTransaccionPago,
      if (creadoEn != null) 'creado_en': creadoEn,
      if (actualizadoEn != null) 'actualizado_en': actualizadoEn,
      if (eliminadoEn != null) 'eliminado_en': eliminadoEn,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TransaccionCuotasCompanion copyWith({
    Value<String>? id,
    Value<String>? idUsuario,
    Value<String>? idTransaccionMadre,
    Value<int>? numeroCuota,
    Value<double>? cuotaBase,
    Value<double>? interes,
    Value<double>? amortizacionPrincipal,
    Value<double>? seguro,
    Value<double>? totalCuota,
    Value<double>? saldoRestante,
    Value<String>? fechaCobroEstimada,
    Value<int>? estadoPago,
    Value<String?>? idTransaccionPago,
    Value<String>? creadoEn,
    Value<String?>? actualizadoEn,
    Value<String?>? eliminadoEn,
    Value<int>? rowid,
  }) {
    return TransaccionCuotasCompanion(
      id: id ?? this.id,
      idUsuario: idUsuario ?? this.idUsuario,
      idTransaccionMadre: idTransaccionMadre ?? this.idTransaccionMadre,
      numeroCuota: numeroCuota ?? this.numeroCuota,
      cuotaBase: cuotaBase ?? this.cuotaBase,
      interes: interes ?? this.interes,
      amortizacionPrincipal:
          amortizacionPrincipal ?? this.amortizacionPrincipal,
      seguro: seguro ?? this.seguro,
      totalCuota: totalCuota ?? this.totalCuota,
      saldoRestante: saldoRestante ?? this.saldoRestante,
      fechaCobroEstimada: fechaCobroEstimada ?? this.fechaCobroEstimada,
      estadoPago: estadoPago ?? this.estadoPago,
      idTransaccionPago: idTransaccionPago ?? this.idTransaccionPago,
      creadoEn: creadoEn ?? this.creadoEn,
      actualizadoEn: actualizadoEn ?? this.actualizadoEn,
      eliminadoEn: eliminadoEn ?? this.eliminadoEn,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (idUsuario.present) {
      map['id_usuario'] = Variable<String>(idUsuario.value);
    }
    if (idTransaccionMadre.present) {
      map['id_transaccion_madre'] = Variable<String>(idTransaccionMadre.value);
    }
    if (numeroCuota.present) {
      map['numero_cuota'] = Variable<int>(numeroCuota.value);
    }
    if (cuotaBase.present) {
      map['cuota_base'] = Variable<double>(cuotaBase.value);
    }
    if (interes.present) {
      map['interes'] = Variable<double>(interes.value);
    }
    if (amortizacionPrincipal.present) {
      map['amortizacion_principal'] = Variable<double>(
        amortizacionPrincipal.value,
      );
    }
    if (seguro.present) {
      map['seguro'] = Variable<double>(seguro.value);
    }
    if (totalCuota.present) {
      map['total_cuota'] = Variable<double>(totalCuota.value);
    }
    if (saldoRestante.present) {
      map['saldo_restante'] = Variable<double>(saldoRestante.value);
    }
    if (fechaCobroEstimada.present) {
      map['fecha_cobro_estimada'] = Variable<String>(fechaCobroEstimada.value);
    }
    if (estadoPago.present) {
      map['estado_pago'] = Variable<int>(estadoPago.value);
    }
    if (idTransaccionPago.present) {
      map['id_transaccion_pago'] = Variable<String>(idTransaccionPago.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<String>(creadoEn.value);
    }
    if (actualizadoEn.present) {
      map['actualizado_en'] = Variable<String>(actualizadoEn.value);
    }
    if (eliminadoEn.present) {
      map['eliminado_en'] = Variable<String>(eliminadoEn.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TransaccionCuotasCompanion(')
          ..write('id: $id, ')
          ..write('idUsuario: $idUsuario, ')
          ..write('idTransaccionMadre: $idTransaccionMadre, ')
          ..write('numeroCuota: $numeroCuota, ')
          ..write('cuotaBase: $cuotaBase, ')
          ..write('interes: $interes, ')
          ..write('amortizacionPrincipal: $amortizacionPrincipal, ')
          ..write('seguro: $seguro, ')
          ..write('totalCuota: $totalCuota, ')
          ..write('saldoRestante: $saldoRestante, ')
          ..write('fechaCobroEstimada: $fechaCobroEstimada, ')
          ..write('estadoPago: $estadoPago, ')
          ..write('idTransaccionPago: $idTransaccionPago, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('actualizadoEn: $actualizadoEn, ')
          ..write('eliminadoEn: $eliminadoEn, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CierresMensualesTable extends CierresMensuales
    with TableInfo<$CierresMensualesTable, CierresMensuale> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CierresMensualesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idUsuarioMeta = const VerificationMeta(
    'idUsuario',
  );
  @override
  late final GeneratedColumn<String> idUsuario = GeneratedColumn<String>(
    'id_usuario',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _periodoAnioMeta = const VerificationMeta(
    'periodoAnio',
  );
  @override
  late final GeneratedColumn<int> periodoAnio = GeneratedColumn<int>(
    'periodo_anio',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _periodoMesMeta = const VerificationMeta(
    'periodoMes',
  );
  @override
  late final GeneratedColumn<int> periodoMes = GeneratedColumn<int>(
    'periodo_mes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _patrimonioLiquidoCierreMeta =
      const VerificationMeta('patrimonioLiquidoCierre');
  @override
  late final GeneratedColumn<double> patrimonioLiquidoCierre =
      GeneratedColumn<double>(
        'patrimonio_liquido_cierre',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _deudaTcCierreMeta = const VerificationMeta(
    'deudaTcCierre',
  );
  @override
  late final GeneratedColumn<double> deudaTcCierre = GeneratedColumn<double>(
    'deuda_tc_cierre',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totalIngresosMeta = const VerificationMeta(
    'totalIngresos',
  );
  @override
  late final GeneratedColumn<double> totalIngresos = GeneratedColumn<double>(
    'total_ingresos',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totalEgresosMeta = const VerificationMeta(
    'totalEgresos',
  );
  @override
  late final GeneratedColumn<double> totalEgresos = GeneratedColumn<double>(
    'total_egresos',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ahorroNetoMeta = const VerificationMeta(
    'ahorroNeto',
  );
  @override
  late final GeneratedColumn<double> ahorroNeto = GeneratedColumn<double>(
    'ahorro_neto',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _estadoMeta = const VerificationMeta('estado');
  @override
  late final GeneratedColumn<int> estado = GeneratedColumn<int>(
    'estado',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _timestampCierreMeta = const VerificationMeta(
    'timestampCierre',
  );
  @override
  late final GeneratedColumn<String> timestampCierre = GeneratedColumn<String>(
    'timestamp_cierre',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    idUsuario,
    periodoAnio,
    periodoMes,
    patrimonioLiquidoCierre,
    deudaTcCierre,
    totalIngresos,
    totalEgresos,
    ahorroNeto,
    estado,
    timestampCierre,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cierres_mensuales';
  @override
  VerificationContext validateIntegrity(
    Insertable<CierresMensuale> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('id_usuario')) {
      context.handle(
        _idUsuarioMeta,
        idUsuario.isAcceptableOrUnknown(data['id_usuario']!, _idUsuarioMeta),
      );
    } else if (isInserting) {
      context.missing(_idUsuarioMeta);
    }
    if (data.containsKey('periodo_anio')) {
      context.handle(
        _periodoAnioMeta,
        periodoAnio.isAcceptableOrUnknown(
          data['periodo_anio']!,
          _periodoAnioMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_periodoAnioMeta);
    }
    if (data.containsKey('periodo_mes')) {
      context.handle(
        _periodoMesMeta,
        periodoMes.isAcceptableOrUnknown(data['periodo_mes']!, _periodoMesMeta),
      );
    } else if (isInserting) {
      context.missing(_periodoMesMeta);
    }
    if (data.containsKey('patrimonio_liquido_cierre')) {
      context.handle(
        _patrimonioLiquidoCierreMeta,
        patrimonioLiquidoCierre.isAcceptableOrUnknown(
          data['patrimonio_liquido_cierre']!,
          _patrimonioLiquidoCierreMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_patrimonioLiquidoCierreMeta);
    }
    if (data.containsKey('deuda_tc_cierre')) {
      context.handle(
        _deudaTcCierreMeta,
        deudaTcCierre.isAcceptableOrUnknown(
          data['deuda_tc_cierre']!,
          _deudaTcCierreMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_deudaTcCierreMeta);
    }
    if (data.containsKey('total_ingresos')) {
      context.handle(
        _totalIngresosMeta,
        totalIngresos.isAcceptableOrUnknown(
          data['total_ingresos']!,
          _totalIngresosMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_totalIngresosMeta);
    }
    if (data.containsKey('total_egresos')) {
      context.handle(
        _totalEgresosMeta,
        totalEgresos.isAcceptableOrUnknown(
          data['total_egresos']!,
          _totalEgresosMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_totalEgresosMeta);
    }
    if (data.containsKey('ahorro_neto')) {
      context.handle(
        _ahorroNetoMeta,
        ahorroNeto.isAcceptableOrUnknown(data['ahorro_neto']!, _ahorroNetoMeta),
      );
    } else if (isInserting) {
      context.missing(_ahorroNetoMeta);
    }
    if (data.containsKey('estado')) {
      context.handle(
        _estadoMeta,
        estado.isAcceptableOrUnknown(data['estado']!, _estadoMeta),
      );
    } else if (isInserting) {
      context.missing(_estadoMeta);
    }
    if (data.containsKey('timestamp_cierre')) {
      context.handle(
        _timestampCierreMeta,
        timestampCierre.isAcceptableOrUnknown(
          data['timestamp_cierre']!,
          _timestampCierreMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_timestampCierreMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CierresMensuale map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CierresMensuale(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      idUsuario: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_usuario'],
      )!,
      periodoAnio: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}periodo_anio'],
      )!,
      periodoMes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}periodo_mes'],
      )!,
      patrimonioLiquidoCierre: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}patrimonio_liquido_cierre'],
      )!,
      deudaTcCierre: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}deuda_tc_cierre'],
      )!,
      totalIngresos: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}total_ingresos'],
      )!,
      totalEgresos: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}total_egresos'],
      )!,
      ahorroNeto: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}ahorro_neto'],
      )!,
      estado: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}estado'],
      )!,
      timestampCierre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}timestamp_cierre'],
      )!,
    );
  }

  @override
  $CierresMensualesTable createAlias(String alias) {
    return $CierresMensualesTable(attachedDatabase, alias);
  }
}

class CierresMensuale extends DataClass implements Insertable<CierresMensuale> {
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
  const CierresMensuale({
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
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['id_usuario'] = Variable<String>(idUsuario);
    map['periodo_anio'] = Variable<int>(periodoAnio);
    map['periodo_mes'] = Variable<int>(periodoMes);
    map['patrimonio_liquido_cierre'] = Variable<double>(
      patrimonioLiquidoCierre,
    );
    map['deuda_tc_cierre'] = Variable<double>(deudaTcCierre);
    map['total_ingresos'] = Variable<double>(totalIngresos);
    map['total_egresos'] = Variable<double>(totalEgresos);
    map['ahorro_neto'] = Variable<double>(ahorroNeto);
    map['estado'] = Variable<int>(estado);
    map['timestamp_cierre'] = Variable<String>(timestampCierre);
    return map;
  }

  CierresMensualesCompanion toCompanion(bool nullToAbsent) {
    return CierresMensualesCompanion(
      id: Value(id),
      idUsuario: Value(idUsuario),
      periodoAnio: Value(periodoAnio),
      periodoMes: Value(periodoMes),
      patrimonioLiquidoCierre: Value(patrimonioLiquidoCierre),
      deudaTcCierre: Value(deudaTcCierre),
      totalIngresos: Value(totalIngresos),
      totalEgresos: Value(totalEgresos),
      ahorroNeto: Value(ahorroNeto),
      estado: Value(estado),
      timestampCierre: Value(timestampCierre),
    );
  }

  factory CierresMensuale.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CierresMensuale(
      id: serializer.fromJson<String>(json['id']),
      idUsuario: serializer.fromJson<String>(json['idUsuario']),
      periodoAnio: serializer.fromJson<int>(json['periodoAnio']),
      periodoMes: serializer.fromJson<int>(json['periodoMes']),
      patrimonioLiquidoCierre: serializer.fromJson<double>(
        json['patrimonioLiquidoCierre'],
      ),
      deudaTcCierre: serializer.fromJson<double>(json['deudaTcCierre']),
      totalIngresos: serializer.fromJson<double>(json['totalIngresos']),
      totalEgresos: serializer.fromJson<double>(json['totalEgresos']),
      ahorroNeto: serializer.fromJson<double>(json['ahorroNeto']),
      estado: serializer.fromJson<int>(json['estado']),
      timestampCierre: serializer.fromJson<String>(json['timestampCierre']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'idUsuario': serializer.toJson<String>(idUsuario),
      'periodoAnio': serializer.toJson<int>(periodoAnio),
      'periodoMes': serializer.toJson<int>(periodoMes),
      'patrimonioLiquidoCierre': serializer.toJson<double>(
        patrimonioLiquidoCierre,
      ),
      'deudaTcCierre': serializer.toJson<double>(deudaTcCierre),
      'totalIngresos': serializer.toJson<double>(totalIngresos),
      'totalEgresos': serializer.toJson<double>(totalEgresos),
      'ahorroNeto': serializer.toJson<double>(ahorroNeto),
      'estado': serializer.toJson<int>(estado),
      'timestampCierre': serializer.toJson<String>(timestampCierre),
    };
  }

  CierresMensuale copyWith({
    String? id,
    String? idUsuario,
    int? periodoAnio,
    int? periodoMes,
    double? patrimonioLiquidoCierre,
    double? deudaTcCierre,
    double? totalIngresos,
    double? totalEgresos,
    double? ahorroNeto,
    int? estado,
    String? timestampCierre,
  }) => CierresMensuale(
    id: id ?? this.id,
    idUsuario: idUsuario ?? this.idUsuario,
    periodoAnio: periodoAnio ?? this.periodoAnio,
    periodoMes: periodoMes ?? this.periodoMes,
    patrimonioLiquidoCierre:
        patrimonioLiquidoCierre ?? this.patrimonioLiquidoCierre,
    deudaTcCierre: deudaTcCierre ?? this.deudaTcCierre,
    totalIngresos: totalIngresos ?? this.totalIngresos,
    totalEgresos: totalEgresos ?? this.totalEgresos,
    ahorroNeto: ahorroNeto ?? this.ahorroNeto,
    estado: estado ?? this.estado,
    timestampCierre: timestampCierre ?? this.timestampCierre,
  );
  CierresMensuale copyWithCompanion(CierresMensualesCompanion data) {
    return CierresMensuale(
      id: data.id.present ? data.id.value : this.id,
      idUsuario: data.idUsuario.present ? data.idUsuario.value : this.idUsuario,
      periodoAnio: data.periodoAnio.present
          ? data.periodoAnio.value
          : this.periodoAnio,
      periodoMes: data.periodoMes.present
          ? data.periodoMes.value
          : this.periodoMes,
      patrimonioLiquidoCierre: data.patrimonioLiquidoCierre.present
          ? data.patrimonioLiquidoCierre.value
          : this.patrimonioLiquidoCierre,
      deudaTcCierre: data.deudaTcCierre.present
          ? data.deudaTcCierre.value
          : this.deudaTcCierre,
      totalIngresos: data.totalIngresos.present
          ? data.totalIngresos.value
          : this.totalIngresos,
      totalEgresos: data.totalEgresos.present
          ? data.totalEgresos.value
          : this.totalEgresos,
      ahorroNeto: data.ahorroNeto.present
          ? data.ahorroNeto.value
          : this.ahorroNeto,
      estado: data.estado.present ? data.estado.value : this.estado,
      timestampCierre: data.timestampCierre.present
          ? data.timestampCierre.value
          : this.timestampCierre,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CierresMensuale(')
          ..write('id: $id, ')
          ..write('idUsuario: $idUsuario, ')
          ..write('periodoAnio: $periodoAnio, ')
          ..write('periodoMes: $periodoMes, ')
          ..write('patrimonioLiquidoCierre: $patrimonioLiquidoCierre, ')
          ..write('deudaTcCierre: $deudaTcCierre, ')
          ..write('totalIngresos: $totalIngresos, ')
          ..write('totalEgresos: $totalEgresos, ')
          ..write('ahorroNeto: $ahorroNeto, ')
          ..write('estado: $estado, ')
          ..write('timestampCierre: $timestampCierre')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    idUsuario,
    periodoAnio,
    periodoMes,
    patrimonioLiquidoCierre,
    deudaTcCierre,
    totalIngresos,
    totalEgresos,
    ahorroNeto,
    estado,
    timestampCierre,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CierresMensuale &&
          other.id == this.id &&
          other.idUsuario == this.idUsuario &&
          other.periodoAnio == this.periodoAnio &&
          other.periodoMes == this.periodoMes &&
          other.patrimonioLiquidoCierre == this.patrimonioLiquidoCierre &&
          other.deudaTcCierre == this.deudaTcCierre &&
          other.totalIngresos == this.totalIngresos &&
          other.totalEgresos == this.totalEgresos &&
          other.ahorroNeto == this.ahorroNeto &&
          other.estado == this.estado &&
          other.timestampCierre == this.timestampCierre);
}

class CierresMensualesCompanion extends UpdateCompanion<CierresMensuale> {
  final Value<String> id;
  final Value<String> idUsuario;
  final Value<int> periodoAnio;
  final Value<int> periodoMes;
  final Value<double> patrimonioLiquidoCierre;
  final Value<double> deudaTcCierre;
  final Value<double> totalIngresos;
  final Value<double> totalEgresos;
  final Value<double> ahorroNeto;
  final Value<int> estado;
  final Value<String> timestampCierre;
  final Value<int> rowid;
  const CierresMensualesCompanion({
    this.id = const Value.absent(),
    this.idUsuario = const Value.absent(),
    this.periodoAnio = const Value.absent(),
    this.periodoMes = const Value.absent(),
    this.patrimonioLiquidoCierre = const Value.absent(),
    this.deudaTcCierre = const Value.absent(),
    this.totalIngresos = const Value.absent(),
    this.totalEgresos = const Value.absent(),
    this.ahorroNeto = const Value.absent(),
    this.estado = const Value.absent(),
    this.timestampCierre = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CierresMensualesCompanion.insert({
    required String id,
    required String idUsuario,
    required int periodoAnio,
    required int periodoMes,
    required double patrimonioLiquidoCierre,
    required double deudaTcCierre,
    required double totalIngresos,
    required double totalEgresos,
    required double ahorroNeto,
    required int estado,
    required String timestampCierre,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       idUsuario = Value(idUsuario),
       periodoAnio = Value(periodoAnio),
       periodoMes = Value(periodoMes),
       patrimonioLiquidoCierre = Value(patrimonioLiquidoCierre),
       deudaTcCierre = Value(deudaTcCierre),
       totalIngresos = Value(totalIngresos),
       totalEgresos = Value(totalEgresos),
       ahorroNeto = Value(ahorroNeto),
       estado = Value(estado),
       timestampCierre = Value(timestampCierre);
  static Insertable<CierresMensuale> custom({
    Expression<String>? id,
    Expression<String>? idUsuario,
    Expression<int>? periodoAnio,
    Expression<int>? periodoMes,
    Expression<double>? patrimonioLiquidoCierre,
    Expression<double>? deudaTcCierre,
    Expression<double>? totalIngresos,
    Expression<double>? totalEgresos,
    Expression<double>? ahorroNeto,
    Expression<int>? estado,
    Expression<String>? timestampCierre,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (idUsuario != null) 'id_usuario': idUsuario,
      if (periodoAnio != null) 'periodo_anio': periodoAnio,
      if (periodoMes != null) 'periodo_mes': periodoMes,
      if (patrimonioLiquidoCierre != null)
        'patrimonio_liquido_cierre': patrimonioLiquidoCierre,
      if (deudaTcCierre != null) 'deuda_tc_cierre': deudaTcCierre,
      if (totalIngresos != null) 'total_ingresos': totalIngresos,
      if (totalEgresos != null) 'total_egresos': totalEgresos,
      if (ahorroNeto != null) 'ahorro_neto': ahorroNeto,
      if (estado != null) 'estado': estado,
      if (timestampCierre != null) 'timestamp_cierre': timestampCierre,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CierresMensualesCompanion copyWith({
    Value<String>? id,
    Value<String>? idUsuario,
    Value<int>? periodoAnio,
    Value<int>? periodoMes,
    Value<double>? patrimonioLiquidoCierre,
    Value<double>? deudaTcCierre,
    Value<double>? totalIngresos,
    Value<double>? totalEgresos,
    Value<double>? ahorroNeto,
    Value<int>? estado,
    Value<String>? timestampCierre,
    Value<int>? rowid,
  }) {
    return CierresMensualesCompanion(
      id: id ?? this.id,
      idUsuario: idUsuario ?? this.idUsuario,
      periodoAnio: periodoAnio ?? this.periodoAnio,
      periodoMes: periodoMes ?? this.periodoMes,
      patrimonioLiquidoCierre:
          patrimonioLiquidoCierre ?? this.patrimonioLiquidoCierre,
      deudaTcCierre: deudaTcCierre ?? this.deudaTcCierre,
      totalIngresos: totalIngresos ?? this.totalIngresos,
      totalEgresos: totalEgresos ?? this.totalEgresos,
      ahorroNeto: ahorroNeto ?? this.ahorroNeto,
      estado: estado ?? this.estado,
      timestampCierre: timestampCierre ?? this.timestampCierre,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (idUsuario.present) {
      map['id_usuario'] = Variable<String>(idUsuario.value);
    }
    if (periodoAnio.present) {
      map['periodo_anio'] = Variable<int>(periodoAnio.value);
    }
    if (periodoMes.present) {
      map['periodo_mes'] = Variable<int>(periodoMes.value);
    }
    if (patrimonioLiquidoCierre.present) {
      map['patrimonio_liquido_cierre'] = Variable<double>(
        patrimonioLiquidoCierre.value,
      );
    }
    if (deudaTcCierre.present) {
      map['deuda_tc_cierre'] = Variable<double>(deudaTcCierre.value);
    }
    if (totalIngresos.present) {
      map['total_ingresos'] = Variable<double>(totalIngresos.value);
    }
    if (totalEgresos.present) {
      map['total_egresos'] = Variable<double>(totalEgresos.value);
    }
    if (ahorroNeto.present) {
      map['ahorro_neto'] = Variable<double>(ahorroNeto.value);
    }
    if (estado.present) {
      map['estado'] = Variable<int>(estado.value);
    }
    if (timestampCierre.present) {
      map['timestamp_cierre'] = Variable<String>(timestampCierre.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CierresMensualesCompanion(')
          ..write('id: $id, ')
          ..write('idUsuario: $idUsuario, ')
          ..write('periodoAnio: $periodoAnio, ')
          ..write('periodoMes: $periodoMes, ')
          ..write('patrimonioLiquidoCierre: $patrimonioLiquidoCierre, ')
          ..write('deudaTcCierre: $deudaTcCierre, ')
          ..write('totalIngresos: $totalIngresos, ')
          ..write('totalEgresos: $totalEgresos, ')
          ..write('ahorroNeto: $ahorroNeto, ')
          ..write('estado: $estado, ')
          ..write('timestampCierre: $timestampCierre, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $HistorialPresupuestosCategoriasTable
    extends HistorialPresupuestosCategorias
    with
        TableInfo<
          $HistorialPresupuestosCategoriasTable,
          HistorialPresupuestosCategoria
        > {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HistorialPresupuestosCategoriasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idUsuarioMeta = const VerificationMeta(
    'idUsuario',
  );
  @override
  late final GeneratedColumn<String> idUsuario = GeneratedColumn<String>(
    'id_usuario',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idCategoriaMeta = const VerificationMeta(
    'idCategoria',
  );
  @override
  late final GeneratedColumn<String> idCategoria = GeneratedColumn<String>(
    'id_categoria',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _periodoAnioMeta = const VerificationMeta(
    'periodoAnio',
  );
  @override
  late final GeneratedColumn<int> periodoAnio = GeneratedColumn<int>(
    'periodo_anio',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _periodoMesMeta = const VerificationMeta(
    'periodoMes',
  );
  @override
  late final GeneratedColumn<int> periodoMes = GeneratedColumn<int>(
    'periodo_mes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _montoPresupuestoMeta = const VerificationMeta(
    'montoPresupuesto',
  );
  @override
  late final GeneratedColumn<double> montoPresupuesto = GeneratedColumn<double>(
    'monto_presupuesto',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _montoEjecutadoMeta = const VerificationMeta(
    'montoEjecutado',
  );
  @override
  late final GeneratedColumn<double> montoEjecutado = GeneratedColumn<double>(
    'monto_ejecutado',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _creadoEnMeta = const VerificationMeta(
    'creadoEn',
  );
  @override
  late final GeneratedColumn<String> creadoEn = GeneratedColumn<String>(
    'creado_en',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    idUsuario,
    idCategoria,
    periodoAnio,
    periodoMes,
    montoPresupuesto,
    montoEjecutado,
    creadoEn,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'historial_presupuestos_categorias';
  @override
  VerificationContext validateIntegrity(
    Insertable<HistorialPresupuestosCategoria> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('id_usuario')) {
      context.handle(
        _idUsuarioMeta,
        idUsuario.isAcceptableOrUnknown(data['id_usuario']!, _idUsuarioMeta),
      );
    } else if (isInserting) {
      context.missing(_idUsuarioMeta);
    }
    if (data.containsKey('id_categoria')) {
      context.handle(
        _idCategoriaMeta,
        idCategoria.isAcceptableOrUnknown(
          data['id_categoria']!,
          _idCategoriaMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_idCategoriaMeta);
    }
    if (data.containsKey('periodo_anio')) {
      context.handle(
        _periodoAnioMeta,
        periodoAnio.isAcceptableOrUnknown(
          data['periodo_anio']!,
          _periodoAnioMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_periodoAnioMeta);
    }
    if (data.containsKey('periodo_mes')) {
      context.handle(
        _periodoMesMeta,
        periodoMes.isAcceptableOrUnknown(data['periodo_mes']!, _periodoMesMeta),
      );
    } else if (isInserting) {
      context.missing(_periodoMesMeta);
    }
    if (data.containsKey('monto_presupuesto')) {
      context.handle(
        _montoPresupuestoMeta,
        montoPresupuesto.isAcceptableOrUnknown(
          data['monto_presupuesto']!,
          _montoPresupuestoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_montoPresupuestoMeta);
    }
    if (data.containsKey('monto_ejecutado')) {
      context.handle(
        _montoEjecutadoMeta,
        montoEjecutado.isAcceptableOrUnknown(
          data['monto_ejecutado']!,
          _montoEjecutadoMeta,
        ),
      );
    }
    if (data.containsKey('creado_en')) {
      context.handle(
        _creadoEnMeta,
        creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta),
      );
    } else if (isInserting) {
      context.missing(_creadoEnMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HistorialPresupuestosCategoria map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HistorialPresupuestosCategoria(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      idUsuario: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_usuario'],
      )!,
      idCategoria: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_categoria'],
      )!,
      periodoAnio: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}periodo_anio'],
      )!,
      periodoMes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}periodo_mes'],
      )!,
      montoPresupuesto: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}monto_presupuesto'],
      )!,
      montoEjecutado: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}monto_ejecutado'],
      )!,
      creadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}creado_en'],
      )!,
    );
  }

  @override
  $HistorialPresupuestosCategoriasTable createAlias(String alias) {
    return $HistorialPresupuestosCategoriasTable(attachedDatabase, alias);
  }
}

class HistorialPresupuestosCategoria extends DataClass
    implements Insertable<HistorialPresupuestosCategoria> {
  final String id;
  final String idUsuario;
  final String idCategoria;
  final int periodoAnio;
  final int periodoMes;
  final double montoPresupuesto;
  final double montoEjecutado;
  final String creadoEn;
  const HistorialPresupuestosCategoria({
    required this.id,
    required this.idUsuario,
    required this.idCategoria,
    required this.periodoAnio,
    required this.periodoMes,
    required this.montoPresupuesto,
    required this.montoEjecutado,
    required this.creadoEn,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['id_usuario'] = Variable<String>(idUsuario);
    map['id_categoria'] = Variable<String>(idCategoria);
    map['periodo_anio'] = Variable<int>(periodoAnio);
    map['periodo_mes'] = Variable<int>(periodoMes);
    map['monto_presupuesto'] = Variable<double>(montoPresupuesto);
    map['monto_ejecutado'] = Variable<double>(montoEjecutado);
    map['creado_en'] = Variable<String>(creadoEn);
    return map;
  }

  HistorialPresupuestosCategoriasCompanion toCompanion(bool nullToAbsent) {
    return HistorialPresupuestosCategoriasCompanion(
      id: Value(id),
      idUsuario: Value(idUsuario),
      idCategoria: Value(idCategoria),
      periodoAnio: Value(periodoAnio),
      periodoMes: Value(periodoMes),
      montoPresupuesto: Value(montoPresupuesto),
      montoEjecutado: Value(montoEjecutado),
      creadoEn: Value(creadoEn),
    );
  }

  factory HistorialPresupuestosCategoria.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HistorialPresupuestosCategoria(
      id: serializer.fromJson<String>(json['id']),
      idUsuario: serializer.fromJson<String>(json['idUsuario']),
      idCategoria: serializer.fromJson<String>(json['idCategoria']),
      periodoAnio: serializer.fromJson<int>(json['periodoAnio']),
      periodoMes: serializer.fromJson<int>(json['periodoMes']),
      montoPresupuesto: serializer.fromJson<double>(json['montoPresupuesto']),
      montoEjecutado: serializer.fromJson<double>(json['montoEjecutado']),
      creadoEn: serializer.fromJson<String>(json['creadoEn']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'idUsuario': serializer.toJson<String>(idUsuario),
      'idCategoria': serializer.toJson<String>(idCategoria),
      'periodoAnio': serializer.toJson<int>(periodoAnio),
      'periodoMes': serializer.toJson<int>(periodoMes),
      'montoPresupuesto': serializer.toJson<double>(montoPresupuesto),
      'montoEjecutado': serializer.toJson<double>(montoEjecutado),
      'creadoEn': serializer.toJson<String>(creadoEn),
    };
  }

  HistorialPresupuestosCategoria copyWith({
    String? id,
    String? idUsuario,
    String? idCategoria,
    int? periodoAnio,
    int? periodoMes,
    double? montoPresupuesto,
    double? montoEjecutado,
    String? creadoEn,
  }) => HistorialPresupuestosCategoria(
    id: id ?? this.id,
    idUsuario: idUsuario ?? this.idUsuario,
    idCategoria: idCategoria ?? this.idCategoria,
    periodoAnio: periodoAnio ?? this.periodoAnio,
    periodoMes: periodoMes ?? this.periodoMes,
    montoPresupuesto: montoPresupuesto ?? this.montoPresupuesto,
    montoEjecutado: montoEjecutado ?? this.montoEjecutado,
    creadoEn: creadoEn ?? this.creadoEn,
  );
  HistorialPresupuestosCategoria copyWithCompanion(
    HistorialPresupuestosCategoriasCompanion data,
  ) {
    return HistorialPresupuestosCategoria(
      id: data.id.present ? data.id.value : this.id,
      idUsuario: data.idUsuario.present ? data.idUsuario.value : this.idUsuario,
      idCategoria: data.idCategoria.present
          ? data.idCategoria.value
          : this.idCategoria,
      periodoAnio: data.periodoAnio.present
          ? data.periodoAnio.value
          : this.periodoAnio,
      periodoMes: data.periodoMes.present
          ? data.periodoMes.value
          : this.periodoMes,
      montoPresupuesto: data.montoPresupuesto.present
          ? data.montoPresupuesto.value
          : this.montoPresupuesto,
      montoEjecutado: data.montoEjecutado.present
          ? data.montoEjecutado.value
          : this.montoEjecutado,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HistorialPresupuestosCategoria(')
          ..write('id: $id, ')
          ..write('idUsuario: $idUsuario, ')
          ..write('idCategoria: $idCategoria, ')
          ..write('periodoAnio: $periodoAnio, ')
          ..write('periodoMes: $periodoMes, ')
          ..write('montoPresupuesto: $montoPresupuesto, ')
          ..write('montoEjecutado: $montoEjecutado, ')
          ..write('creadoEn: $creadoEn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    idUsuario,
    idCategoria,
    periodoAnio,
    periodoMes,
    montoPresupuesto,
    montoEjecutado,
    creadoEn,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HistorialPresupuestosCategoria &&
          other.id == this.id &&
          other.idUsuario == this.idUsuario &&
          other.idCategoria == this.idCategoria &&
          other.periodoAnio == this.periodoAnio &&
          other.periodoMes == this.periodoMes &&
          other.montoPresupuesto == this.montoPresupuesto &&
          other.montoEjecutado == this.montoEjecutado &&
          other.creadoEn == this.creadoEn);
}

class HistorialPresupuestosCategoriasCompanion
    extends UpdateCompanion<HistorialPresupuestosCategoria> {
  final Value<String> id;
  final Value<String> idUsuario;
  final Value<String> idCategoria;
  final Value<int> periodoAnio;
  final Value<int> periodoMes;
  final Value<double> montoPresupuesto;
  final Value<double> montoEjecutado;
  final Value<String> creadoEn;
  final Value<int> rowid;
  const HistorialPresupuestosCategoriasCompanion({
    this.id = const Value.absent(),
    this.idUsuario = const Value.absent(),
    this.idCategoria = const Value.absent(),
    this.periodoAnio = const Value.absent(),
    this.periodoMes = const Value.absent(),
    this.montoPresupuesto = const Value.absent(),
    this.montoEjecutado = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  HistorialPresupuestosCategoriasCompanion.insert({
    required String id,
    required String idUsuario,
    required String idCategoria,
    required int periodoAnio,
    required int periodoMes,
    required double montoPresupuesto,
    this.montoEjecutado = const Value.absent(),
    required String creadoEn,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       idUsuario = Value(idUsuario),
       idCategoria = Value(idCategoria),
       periodoAnio = Value(periodoAnio),
       periodoMes = Value(periodoMes),
       montoPresupuesto = Value(montoPresupuesto),
       creadoEn = Value(creadoEn);
  static Insertable<HistorialPresupuestosCategoria> custom({
    Expression<String>? id,
    Expression<String>? idUsuario,
    Expression<String>? idCategoria,
    Expression<int>? periodoAnio,
    Expression<int>? periodoMes,
    Expression<double>? montoPresupuesto,
    Expression<double>? montoEjecutado,
    Expression<String>? creadoEn,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (idUsuario != null) 'id_usuario': idUsuario,
      if (idCategoria != null) 'id_categoria': idCategoria,
      if (periodoAnio != null) 'periodo_anio': periodoAnio,
      if (periodoMes != null) 'periodo_mes': periodoMes,
      if (montoPresupuesto != null) 'monto_presupuesto': montoPresupuesto,
      if (montoEjecutado != null) 'monto_ejecutado': montoEjecutado,
      if (creadoEn != null) 'creado_en': creadoEn,
      if (rowid != null) 'rowid': rowid,
    });
  }

  HistorialPresupuestosCategoriasCompanion copyWith({
    Value<String>? id,
    Value<String>? idUsuario,
    Value<String>? idCategoria,
    Value<int>? periodoAnio,
    Value<int>? periodoMes,
    Value<double>? montoPresupuesto,
    Value<double>? montoEjecutado,
    Value<String>? creadoEn,
    Value<int>? rowid,
  }) {
    return HistorialPresupuestosCategoriasCompanion(
      id: id ?? this.id,
      idUsuario: idUsuario ?? this.idUsuario,
      idCategoria: idCategoria ?? this.idCategoria,
      periodoAnio: periodoAnio ?? this.periodoAnio,
      periodoMes: periodoMes ?? this.periodoMes,
      montoPresupuesto: montoPresupuesto ?? this.montoPresupuesto,
      montoEjecutado: montoEjecutado ?? this.montoEjecutado,
      creadoEn: creadoEn ?? this.creadoEn,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (idUsuario.present) {
      map['id_usuario'] = Variable<String>(idUsuario.value);
    }
    if (idCategoria.present) {
      map['id_categoria'] = Variable<String>(idCategoria.value);
    }
    if (periodoAnio.present) {
      map['periodo_anio'] = Variable<int>(periodoAnio.value);
    }
    if (periodoMes.present) {
      map['periodo_mes'] = Variable<int>(periodoMes.value);
    }
    if (montoPresupuesto.present) {
      map['monto_presupuesto'] = Variable<double>(montoPresupuesto.value);
    }
    if (montoEjecutado.present) {
      map['monto_ejecutado'] = Variable<double>(montoEjecutado.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<String>(creadoEn.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HistorialPresupuestosCategoriasCompanion(')
          ..write('id: $id, ')
          ..write('idUsuario: $idUsuario, ')
          ..write('idCategoria: $idCategoria, ')
          ..write('periodoAnio: $periodoAnio, ')
          ..write('periodoMes: $periodoMes, ')
          ..write('montoPresupuesto: $montoPresupuesto, ')
          ..write('montoEjecutado: $montoEjecutado, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $HistorialMetasTable extends HistorialMetas
    with TableInfo<$HistorialMetasTable, HistorialMeta> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HistorialMetasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idUsuarioMeta = const VerificationMeta(
    'idUsuario',
  );
  @override
  late final GeneratedColumn<String> idUsuario = GeneratedColumn<String>(
    'id_usuario',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idMetaMeta = const VerificationMeta('idMeta');
  @override
  late final GeneratedColumn<String> idMeta = GeneratedColumn<String>(
    'id_meta',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _periodoAnioMeta = const VerificationMeta(
    'periodoAnio',
  );
  @override
  late final GeneratedColumn<int> periodoAnio = GeneratedColumn<int>(
    'periodo_anio',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _periodoMesMeta = const VerificationMeta(
    'periodoMes',
  );
  @override
  late final GeneratedColumn<int> periodoMes = GeneratedColumn<int>(
    'periodo_mes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _montoObjetivoMeta = const VerificationMeta(
    'montoObjetivo',
  );
  @override
  late final GeneratedColumn<double> montoObjetivo = GeneratedColumn<double>(
    'monto_objetivo',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _montoActualCierreMeta = const VerificationMeta(
    'montoActualCierre',
  );
  @override
  late final GeneratedColumn<double> montoActualCierre =
      GeneratedColumn<double>(
        'monto_actual_cierre',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _creadoEnMeta = const VerificationMeta(
    'creadoEn',
  );
  @override
  late final GeneratedColumn<String> creadoEn = GeneratedColumn<String>(
    'creado_en',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    idUsuario,
    idMeta,
    periodoAnio,
    periodoMes,
    montoObjetivo,
    montoActualCierre,
    creadoEn,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'historial_metas';
  @override
  VerificationContext validateIntegrity(
    Insertable<HistorialMeta> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('id_usuario')) {
      context.handle(
        _idUsuarioMeta,
        idUsuario.isAcceptableOrUnknown(data['id_usuario']!, _idUsuarioMeta),
      );
    } else if (isInserting) {
      context.missing(_idUsuarioMeta);
    }
    if (data.containsKey('id_meta')) {
      context.handle(
        _idMetaMeta,
        idMeta.isAcceptableOrUnknown(data['id_meta']!, _idMetaMeta),
      );
    } else if (isInserting) {
      context.missing(_idMetaMeta);
    }
    if (data.containsKey('periodo_anio')) {
      context.handle(
        _periodoAnioMeta,
        periodoAnio.isAcceptableOrUnknown(
          data['periodo_anio']!,
          _periodoAnioMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_periodoAnioMeta);
    }
    if (data.containsKey('periodo_mes')) {
      context.handle(
        _periodoMesMeta,
        periodoMes.isAcceptableOrUnknown(data['periodo_mes']!, _periodoMesMeta),
      );
    } else if (isInserting) {
      context.missing(_periodoMesMeta);
    }
    if (data.containsKey('monto_objetivo')) {
      context.handle(
        _montoObjetivoMeta,
        montoObjetivo.isAcceptableOrUnknown(
          data['monto_objetivo']!,
          _montoObjetivoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_montoObjetivoMeta);
    }
    if (data.containsKey('monto_actual_cierre')) {
      context.handle(
        _montoActualCierreMeta,
        montoActualCierre.isAcceptableOrUnknown(
          data['monto_actual_cierre']!,
          _montoActualCierreMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_montoActualCierreMeta);
    }
    if (data.containsKey('creado_en')) {
      context.handle(
        _creadoEnMeta,
        creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta),
      );
    } else if (isInserting) {
      context.missing(_creadoEnMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HistorialMeta map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HistorialMeta(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      idUsuario: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_usuario'],
      )!,
      idMeta: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_meta'],
      )!,
      periodoAnio: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}periodo_anio'],
      )!,
      periodoMes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}periodo_mes'],
      )!,
      montoObjetivo: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}monto_objetivo'],
      )!,
      montoActualCierre: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}monto_actual_cierre'],
      )!,
      creadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}creado_en'],
      )!,
    );
  }

  @override
  $HistorialMetasTable createAlias(String alias) {
    return $HistorialMetasTable(attachedDatabase, alias);
  }
}

class HistorialMeta extends DataClass implements Insertable<HistorialMeta> {
  final String id;
  final String idUsuario;
  final String idMeta;
  final int periodoAnio;
  final int periodoMes;
  final double montoObjetivo;
  final double montoActualCierre;
  final String creadoEn;
  const HistorialMeta({
    required this.id,
    required this.idUsuario,
    required this.idMeta,
    required this.periodoAnio,
    required this.periodoMes,
    required this.montoObjetivo,
    required this.montoActualCierre,
    required this.creadoEn,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['id_usuario'] = Variable<String>(idUsuario);
    map['id_meta'] = Variable<String>(idMeta);
    map['periodo_anio'] = Variable<int>(periodoAnio);
    map['periodo_mes'] = Variable<int>(periodoMes);
    map['monto_objetivo'] = Variable<double>(montoObjetivo);
    map['monto_actual_cierre'] = Variable<double>(montoActualCierre);
    map['creado_en'] = Variable<String>(creadoEn);
    return map;
  }

  HistorialMetasCompanion toCompanion(bool nullToAbsent) {
    return HistorialMetasCompanion(
      id: Value(id),
      idUsuario: Value(idUsuario),
      idMeta: Value(idMeta),
      periodoAnio: Value(periodoAnio),
      periodoMes: Value(periodoMes),
      montoObjetivo: Value(montoObjetivo),
      montoActualCierre: Value(montoActualCierre),
      creadoEn: Value(creadoEn),
    );
  }

  factory HistorialMeta.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HistorialMeta(
      id: serializer.fromJson<String>(json['id']),
      idUsuario: serializer.fromJson<String>(json['idUsuario']),
      idMeta: serializer.fromJson<String>(json['idMeta']),
      periodoAnio: serializer.fromJson<int>(json['periodoAnio']),
      periodoMes: serializer.fromJson<int>(json['periodoMes']),
      montoObjetivo: serializer.fromJson<double>(json['montoObjetivo']),
      montoActualCierre: serializer.fromJson<double>(json['montoActualCierre']),
      creadoEn: serializer.fromJson<String>(json['creadoEn']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'idUsuario': serializer.toJson<String>(idUsuario),
      'idMeta': serializer.toJson<String>(idMeta),
      'periodoAnio': serializer.toJson<int>(periodoAnio),
      'periodoMes': serializer.toJson<int>(periodoMes),
      'montoObjetivo': serializer.toJson<double>(montoObjetivo),
      'montoActualCierre': serializer.toJson<double>(montoActualCierre),
      'creadoEn': serializer.toJson<String>(creadoEn),
    };
  }

  HistorialMeta copyWith({
    String? id,
    String? idUsuario,
    String? idMeta,
    int? periodoAnio,
    int? periodoMes,
    double? montoObjetivo,
    double? montoActualCierre,
    String? creadoEn,
  }) => HistorialMeta(
    id: id ?? this.id,
    idUsuario: idUsuario ?? this.idUsuario,
    idMeta: idMeta ?? this.idMeta,
    periodoAnio: periodoAnio ?? this.periodoAnio,
    periodoMes: periodoMes ?? this.periodoMes,
    montoObjetivo: montoObjetivo ?? this.montoObjetivo,
    montoActualCierre: montoActualCierre ?? this.montoActualCierre,
    creadoEn: creadoEn ?? this.creadoEn,
  );
  HistorialMeta copyWithCompanion(HistorialMetasCompanion data) {
    return HistorialMeta(
      id: data.id.present ? data.id.value : this.id,
      idUsuario: data.idUsuario.present ? data.idUsuario.value : this.idUsuario,
      idMeta: data.idMeta.present ? data.idMeta.value : this.idMeta,
      periodoAnio: data.periodoAnio.present
          ? data.periodoAnio.value
          : this.periodoAnio,
      periodoMes: data.periodoMes.present
          ? data.periodoMes.value
          : this.periodoMes,
      montoObjetivo: data.montoObjetivo.present
          ? data.montoObjetivo.value
          : this.montoObjetivo,
      montoActualCierre: data.montoActualCierre.present
          ? data.montoActualCierre.value
          : this.montoActualCierre,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HistorialMeta(')
          ..write('id: $id, ')
          ..write('idUsuario: $idUsuario, ')
          ..write('idMeta: $idMeta, ')
          ..write('periodoAnio: $periodoAnio, ')
          ..write('periodoMes: $periodoMes, ')
          ..write('montoObjetivo: $montoObjetivo, ')
          ..write('montoActualCierre: $montoActualCierre, ')
          ..write('creadoEn: $creadoEn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    idUsuario,
    idMeta,
    periodoAnio,
    periodoMes,
    montoObjetivo,
    montoActualCierre,
    creadoEn,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HistorialMeta &&
          other.id == this.id &&
          other.idUsuario == this.idUsuario &&
          other.idMeta == this.idMeta &&
          other.periodoAnio == this.periodoAnio &&
          other.periodoMes == this.periodoMes &&
          other.montoObjetivo == this.montoObjetivo &&
          other.montoActualCierre == this.montoActualCierre &&
          other.creadoEn == this.creadoEn);
}

class HistorialMetasCompanion extends UpdateCompanion<HistorialMeta> {
  final Value<String> id;
  final Value<String> idUsuario;
  final Value<String> idMeta;
  final Value<int> periodoAnio;
  final Value<int> periodoMes;
  final Value<double> montoObjetivo;
  final Value<double> montoActualCierre;
  final Value<String> creadoEn;
  final Value<int> rowid;
  const HistorialMetasCompanion({
    this.id = const Value.absent(),
    this.idUsuario = const Value.absent(),
    this.idMeta = const Value.absent(),
    this.periodoAnio = const Value.absent(),
    this.periodoMes = const Value.absent(),
    this.montoObjetivo = const Value.absent(),
    this.montoActualCierre = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  HistorialMetasCompanion.insert({
    required String id,
    required String idUsuario,
    required String idMeta,
    required int periodoAnio,
    required int periodoMes,
    required double montoObjetivo,
    required double montoActualCierre,
    required String creadoEn,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       idUsuario = Value(idUsuario),
       idMeta = Value(idMeta),
       periodoAnio = Value(periodoAnio),
       periodoMes = Value(periodoMes),
       montoObjetivo = Value(montoObjetivo),
       montoActualCierre = Value(montoActualCierre),
       creadoEn = Value(creadoEn);
  static Insertable<HistorialMeta> custom({
    Expression<String>? id,
    Expression<String>? idUsuario,
    Expression<String>? idMeta,
    Expression<int>? periodoAnio,
    Expression<int>? periodoMes,
    Expression<double>? montoObjetivo,
    Expression<double>? montoActualCierre,
    Expression<String>? creadoEn,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (idUsuario != null) 'id_usuario': idUsuario,
      if (idMeta != null) 'id_meta': idMeta,
      if (periodoAnio != null) 'periodo_anio': periodoAnio,
      if (periodoMes != null) 'periodo_mes': periodoMes,
      if (montoObjetivo != null) 'monto_objetivo': montoObjetivo,
      if (montoActualCierre != null) 'monto_actual_cierre': montoActualCierre,
      if (creadoEn != null) 'creado_en': creadoEn,
      if (rowid != null) 'rowid': rowid,
    });
  }

  HistorialMetasCompanion copyWith({
    Value<String>? id,
    Value<String>? idUsuario,
    Value<String>? idMeta,
    Value<int>? periodoAnio,
    Value<int>? periodoMes,
    Value<double>? montoObjetivo,
    Value<double>? montoActualCierre,
    Value<String>? creadoEn,
    Value<int>? rowid,
  }) {
    return HistorialMetasCompanion(
      id: id ?? this.id,
      idUsuario: idUsuario ?? this.idUsuario,
      idMeta: idMeta ?? this.idMeta,
      periodoAnio: periodoAnio ?? this.periodoAnio,
      periodoMes: periodoMes ?? this.periodoMes,
      montoObjetivo: montoObjetivo ?? this.montoObjetivo,
      montoActualCierre: montoActualCierre ?? this.montoActualCierre,
      creadoEn: creadoEn ?? this.creadoEn,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (idUsuario.present) {
      map['id_usuario'] = Variable<String>(idUsuario.value);
    }
    if (idMeta.present) {
      map['id_meta'] = Variable<String>(idMeta.value);
    }
    if (periodoAnio.present) {
      map['periodo_anio'] = Variable<int>(periodoAnio.value);
    }
    if (periodoMes.present) {
      map['periodo_mes'] = Variable<int>(periodoMes.value);
    }
    if (montoObjetivo.present) {
      map['monto_objetivo'] = Variable<double>(montoObjetivo.value);
    }
    if (montoActualCierre.present) {
      map['monto_actual_cierre'] = Variable<double>(montoActualCierre.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<String>(creadoEn.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HistorialMetasCompanion(')
          ..write('id: $id, ')
          ..write('idUsuario: $idUsuario, ')
          ..write('idMeta: $idMeta, ')
          ..write('periodoAnio: $periodoAnio, ')
          ..write('periodoMes: $periodoMes, ')
          ..write('montoObjetivo: $montoObjetivo, ')
          ..write('montoActualCierre: $montoActualCierre, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $HistorialPagosRecurrentesTable extends HistorialPagosRecurrentes
    with TableInfo<$HistorialPagosRecurrentesTable, HistorialPagosRecurrente> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HistorialPagosRecurrentesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idUsuarioMeta = const VerificationMeta(
    'idUsuario',
  );
  @override
  late final GeneratedColumn<String> idUsuario = GeneratedColumn<String>(
    'id_usuario',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idRecurrenteMeta = const VerificationMeta(
    'idRecurrente',
  );
  @override
  late final GeneratedColumn<String> idRecurrente = GeneratedColumn<String>(
    'id_recurrente',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _periodoAnioMeta = const VerificationMeta(
    'periodoAnio',
  );
  @override
  late final GeneratedColumn<int> periodoAnio = GeneratedColumn<int>(
    'periodo_anio',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _periodoMesMeta = const VerificationMeta(
    'periodoMes',
  );
  @override
  late final GeneratedColumn<int> periodoMes = GeneratedColumn<int>(
    'periodo_mes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _montoPagadoMeta = const VerificationMeta(
    'montoPagado',
  );
  @override
  late final GeneratedColumn<double> montoPagado = GeneratedColumn<double>(
    'monto_pagado',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idTransaccionPagoMeta = const VerificationMeta(
    'idTransaccionPago',
  );
  @override
  late final GeneratedColumn<String> idTransaccionPago =
      GeneratedColumn<String>(
        'id_transaccion_pago',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _creadoEnMeta = const VerificationMeta(
    'creadoEn',
  );
  @override
  late final GeneratedColumn<String> creadoEn = GeneratedColumn<String>(
    'creado_en',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    idUsuario,
    idRecurrente,
    periodoAnio,
    periodoMes,
    montoPagado,
    idTransaccionPago,
    creadoEn,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'historial_pagos_recurrentes';
  @override
  VerificationContext validateIntegrity(
    Insertable<HistorialPagosRecurrente> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('id_usuario')) {
      context.handle(
        _idUsuarioMeta,
        idUsuario.isAcceptableOrUnknown(data['id_usuario']!, _idUsuarioMeta),
      );
    } else if (isInserting) {
      context.missing(_idUsuarioMeta);
    }
    if (data.containsKey('id_recurrente')) {
      context.handle(
        _idRecurrenteMeta,
        idRecurrente.isAcceptableOrUnknown(
          data['id_recurrente']!,
          _idRecurrenteMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_idRecurrenteMeta);
    }
    if (data.containsKey('periodo_anio')) {
      context.handle(
        _periodoAnioMeta,
        periodoAnio.isAcceptableOrUnknown(
          data['periodo_anio']!,
          _periodoAnioMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_periodoAnioMeta);
    }
    if (data.containsKey('periodo_mes')) {
      context.handle(
        _periodoMesMeta,
        periodoMes.isAcceptableOrUnknown(data['periodo_mes']!, _periodoMesMeta),
      );
    } else if (isInserting) {
      context.missing(_periodoMesMeta);
    }
    if (data.containsKey('monto_pagado')) {
      context.handle(
        _montoPagadoMeta,
        montoPagado.isAcceptableOrUnknown(
          data['monto_pagado']!,
          _montoPagadoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_montoPagadoMeta);
    }
    if (data.containsKey('id_transaccion_pago')) {
      context.handle(
        _idTransaccionPagoMeta,
        idTransaccionPago.isAcceptableOrUnknown(
          data['id_transaccion_pago']!,
          _idTransaccionPagoMeta,
        ),
      );
    }
    if (data.containsKey('creado_en')) {
      context.handle(
        _creadoEnMeta,
        creadoEn.isAcceptableOrUnknown(data['creado_en']!, _creadoEnMeta),
      );
    } else if (isInserting) {
      context.missing(_creadoEnMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HistorialPagosRecurrente map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HistorialPagosRecurrente(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      idUsuario: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_usuario'],
      )!,
      idRecurrente: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_recurrente'],
      )!,
      periodoAnio: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}periodo_anio'],
      )!,
      periodoMes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}periodo_mes'],
      )!,
      montoPagado: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}monto_pagado'],
      )!,
      idTransaccionPago: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_transaccion_pago'],
      ),
      creadoEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}creado_en'],
      )!,
    );
  }

  @override
  $HistorialPagosRecurrentesTable createAlias(String alias) {
    return $HistorialPagosRecurrentesTable(attachedDatabase, alias);
  }
}

class HistorialPagosRecurrente extends DataClass
    implements Insertable<HistorialPagosRecurrente> {
  final String id;
  final String idUsuario;
  final String idRecurrente;
  final int periodoAnio;
  final int periodoMes;
  final double montoPagado;
  final String? idTransaccionPago;
  final String creadoEn;
  const HistorialPagosRecurrente({
    required this.id,
    required this.idUsuario,
    required this.idRecurrente,
    required this.periodoAnio,
    required this.periodoMes,
    required this.montoPagado,
    this.idTransaccionPago,
    required this.creadoEn,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['id_usuario'] = Variable<String>(idUsuario);
    map['id_recurrente'] = Variable<String>(idRecurrente);
    map['periodo_anio'] = Variable<int>(periodoAnio);
    map['periodo_mes'] = Variable<int>(periodoMes);
    map['monto_pagado'] = Variable<double>(montoPagado);
    if (!nullToAbsent || idTransaccionPago != null) {
      map['id_transaccion_pago'] = Variable<String>(idTransaccionPago);
    }
    map['creado_en'] = Variable<String>(creadoEn);
    return map;
  }

  HistorialPagosRecurrentesCompanion toCompanion(bool nullToAbsent) {
    return HistorialPagosRecurrentesCompanion(
      id: Value(id),
      idUsuario: Value(idUsuario),
      idRecurrente: Value(idRecurrente),
      periodoAnio: Value(periodoAnio),
      periodoMes: Value(periodoMes),
      montoPagado: Value(montoPagado),
      idTransaccionPago: idTransaccionPago == null && nullToAbsent
          ? const Value.absent()
          : Value(idTransaccionPago),
      creadoEn: Value(creadoEn),
    );
  }

  factory HistorialPagosRecurrente.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HistorialPagosRecurrente(
      id: serializer.fromJson<String>(json['id']),
      idUsuario: serializer.fromJson<String>(json['idUsuario']),
      idRecurrente: serializer.fromJson<String>(json['idRecurrente']),
      periodoAnio: serializer.fromJson<int>(json['periodoAnio']),
      periodoMes: serializer.fromJson<int>(json['periodoMes']),
      montoPagado: serializer.fromJson<double>(json['montoPagado']),
      idTransaccionPago: serializer.fromJson<String?>(
        json['idTransaccionPago'],
      ),
      creadoEn: serializer.fromJson<String>(json['creadoEn']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'idUsuario': serializer.toJson<String>(idUsuario),
      'idRecurrente': serializer.toJson<String>(idRecurrente),
      'periodoAnio': serializer.toJson<int>(periodoAnio),
      'periodoMes': serializer.toJson<int>(periodoMes),
      'montoPagado': serializer.toJson<double>(montoPagado),
      'idTransaccionPago': serializer.toJson<String?>(idTransaccionPago),
      'creadoEn': serializer.toJson<String>(creadoEn),
    };
  }

  HistorialPagosRecurrente copyWith({
    String? id,
    String? idUsuario,
    String? idRecurrente,
    int? periodoAnio,
    int? periodoMes,
    double? montoPagado,
    Value<String?> idTransaccionPago = const Value.absent(),
    String? creadoEn,
  }) => HistorialPagosRecurrente(
    id: id ?? this.id,
    idUsuario: idUsuario ?? this.idUsuario,
    idRecurrente: idRecurrente ?? this.idRecurrente,
    periodoAnio: periodoAnio ?? this.periodoAnio,
    periodoMes: periodoMes ?? this.periodoMes,
    montoPagado: montoPagado ?? this.montoPagado,
    idTransaccionPago: idTransaccionPago.present
        ? idTransaccionPago.value
        : this.idTransaccionPago,
    creadoEn: creadoEn ?? this.creadoEn,
  );
  HistorialPagosRecurrente copyWithCompanion(
    HistorialPagosRecurrentesCompanion data,
  ) {
    return HistorialPagosRecurrente(
      id: data.id.present ? data.id.value : this.id,
      idUsuario: data.idUsuario.present ? data.idUsuario.value : this.idUsuario,
      idRecurrente: data.idRecurrente.present
          ? data.idRecurrente.value
          : this.idRecurrente,
      periodoAnio: data.periodoAnio.present
          ? data.periodoAnio.value
          : this.periodoAnio,
      periodoMes: data.periodoMes.present
          ? data.periodoMes.value
          : this.periodoMes,
      montoPagado: data.montoPagado.present
          ? data.montoPagado.value
          : this.montoPagado,
      idTransaccionPago: data.idTransaccionPago.present
          ? data.idTransaccionPago.value
          : this.idTransaccionPago,
      creadoEn: data.creadoEn.present ? data.creadoEn.value : this.creadoEn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HistorialPagosRecurrente(')
          ..write('id: $id, ')
          ..write('idUsuario: $idUsuario, ')
          ..write('idRecurrente: $idRecurrente, ')
          ..write('periodoAnio: $periodoAnio, ')
          ..write('periodoMes: $periodoMes, ')
          ..write('montoPagado: $montoPagado, ')
          ..write('idTransaccionPago: $idTransaccionPago, ')
          ..write('creadoEn: $creadoEn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    idUsuario,
    idRecurrente,
    periodoAnio,
    periodoMes,
    montoPagado,
    idTransaccionPago,
    creadoEn,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HistorialPagosRecurrente &&
          other.id == this.id &&
          other.idUsuario == this.idUsuario &&
          other.idRecurrente == this.idRecurrente &&
          other.periodoAnio == this.periodoAnio &&
          other.periodoMes == this.periodoMes &&
          other.montoPagado == this.montoPagado &&
          other.idTransaccionPago == this.idTransaccionPago &&
          other.creadoEn == this.creadoEn);
}

class HistorialPagosRecurrentesCompanion
    extends UpdateCompanion<HistorialPagosRecurrente> {
  final Value<String> id;
  final Value<String> idUsuario;
  final Value<String> idRecurrente;
  final Value<int> periodoAnio;
  final Value<int> periodoMes;
  final Value<double> montoPagado;
  final Value<String?> idTransaccionPago;
  final Value<String> creadoEn;
  final Value<int> rowid;
  const HistorialPagosRecurrentesCompanion({
    this.id = const Value.absent(),
    this.idUsuario = const Value.absent(),
    this.idRecurrente = const Value.absent(),
    this.periodoAnio = const Value.absent(),
    this.periodoMes = const Value.absent(),
    this.montoPagado = const Value.absent(),
    this.idTransaccionPago = const Value.absent(),
    this.creadoEn = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  HistorialPagosRecurrentesCompanion.insert({
    required String id,
    required String idUsuario,
    required String idRecurrente,
    required int periodoAnio,
    required int periodoMes,
    required double montoPagado,
    this.idTransaccionPago = const Value.absent(),
    required String creadoEn,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       idUsuario = Value(idUsuario),
       idRecurrente = Value(idRecurrente),
       periodoAnio = Value(periodoAnio),
       periodoMes = Value(periodoMes),
       montoPagado = Value(montoPagado),
       creadoEn = Value(creadoEn);
  static Insertable<HistorialPagosRecurrente> custom({
    Expression<String>? id,
    Expression<String>? idUsuario,
    Expression<String>? idRecurrente,
    Expression<int>? periodoAnio,
    Expression<int>? periodoMes,
    Expression<double>? montoPagado,
    Expression<String>? idTransaccionPago,
    Expression<String>? creadoEn,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (idUsuario != null) 'id_usuario': idUsuario,
      if (idRecurrente != null) 'id_recurrente': idRecurrente,
      if (periodoAnio != null) 'periodo_anio': periodoAnio,
      if (periodoMes != null) 'periodo_mes': periodoMes,
      if (montoPagado != null) 'monto_pagado': montoPagado,
      if (idTransaccionPago != null) 'id_transaccion_pago': idTransaccionPago,
      if (creadoEn != null) 'creado_en': creadoEn,
      if (rowid != null) 'rowid': rowid,
    });
  }

  HistorialPagosRecurrentesCompanion copyWith({
    Value<String>? id,
    Value<String>? idUsuario,
    Value<String>? idRecurrente,
    Value<int>? periodoAnio,
    Value<int>? periodoMes,
    Value<double>? montoPagado,
    Value<String?>? idTransaccionPago,
    Value<String>? creadoEn,
    Value<int>? rowid,
  }) {
    return HistorialPagosRecurrentesCompanion(
      id: id ?? this.id,
      idUsuario: idUsuario ?? this.idUsuario,
      idRecurrente: idRecurrente ?? this.idRecurrente,
      periodoAnio: periodoAnio ?? this.periodoAnio,
      periodoMes: periodoMes ?? this.periodoMes,
      montoPagado: montoPagado ?? this.montoPagado,
      idTransaccionPago: idTransaccionPago ?? this.idTransaccionPago,
      creadoEn: creadoEn ?? this.creadoEn,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (idUsuario.present) {
      map['id_usuario'] = Variable<String>(idUsuario.value);
    }
    if (idRecurrente.present) {
      map['id_recurrente'] = Variable<String>(idRecurrente.value);
    }
    if (periodoAnio.present) {
      map['periodo_anio'] = Variable<int>(periodoAnio.value);
    }
    if (periodoMes.present) {
      map['periodo_mes'] = Variable<int>(periodoMes.value);
    }
    if (montoPagado.present) {
      map['monto_pagado'] = Variable<double>(montoPagado.value);
    }
    if (idTransaccionPago.present) {
      map['id_transaccion_pago'] = Variable<String>(idTransaccionPago.value);
    }
    if (creadoEn.present) {
      map['creado_en'] = Variable<String>(creadoEn.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HistorialPagosRecurrentesCompanion(')
          ..write('id: $id, ')
          ..write('idUsuario: $idUsuario, ')
          ..write('idRecurrente: $idRecurrente, ')
          ..write('periodoAnio: $periodoAnio, ')
          ..write('periodoMes: $periodoMes, ')
          ..write('montoPagado: $montoPagado, ')
          ..write('idTransaccionPago: $idTransaccionPago, ')
          ..write('creadoEn: $creadoEn, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $UsuariosTable usuarios = $UsuariosTable(this);
  late final $InstitucionesTable instituciones = $InstitucionesTable(this);
  late final $CuentasTable cuentas = $CuentasTable(this);
  late final $TarjetasTable tarjetas = $TarjetasTable(this);
  late final $TarjetaCuentasTable tarjetaCuentas = $TarjetaCuentasTable(this);
  late final $CategoriasTable categorias = $CategoriasTable(this);
  late final $TransaccionesTable transacciones = $TransaccionesTable(this);
  late final $PrestamosTable prestamos = $PrestamosTable(this);
  late final $RecurrentesTable recurrentes = $RecurrentesTable(this);
  late final $MetasTable metas = $MetasTable(this);
  late final $CotizacionesTable cotizaciones = $CotizacionesTable(this);
  late final $PresetsTable presets = $PresetsTable(this);
  late final $SyncMetadataTable syncMetadata = $SyncMetadataTable(this);
  late final $CatalogoCategoriasTable catalogoCategorias =
      $CatalogoCategoriasTable(this);
  late final $EtiquetasTable etiquetas = $EtiquetasTable(this);
  late final $TransaccionColaboradoresTable transaccionColaboradores =
      $TransaccionColaboradoresTable(this);
  late final $TransaccionDetallesTable transaccionDetalles =
      $TransaccionDetallesTable(this);
  late final $TransaccionCuotasTable transaccionCuotas =
      $TransaccionCuotasTable(this);
  late final $CierresMensualesTable cierresMensuales = $CierresMensualesTable(
    this,
  );
  late final $HistorialPresupuestosCategoriasTable
  historialPresupuestosCategorias = $HistorialPresupuestosCategoriasTable(this);
  late final $HistorialMetasTable historialMetas = $HistorialMetasTable(this);
  late final $HistorialPagosRecurrentesTable historialPagosRecurrentes =
      $HistorialPagosRecurrentesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    usuarios,
    instituciones,
    cuentas,
    tarjetas,
    tarjetaCuentas,
    categorias,
    transacciones,
    prestamos,
    recurrentes,
    metas,
    cotizaciones,
    presets,
    syncMetadata,
    catalogoCategorias,
    etiquetas,
    transaccionColaboradores,
    transaccionDetalles,
    transaccionCuotas,
    cierresMensuales,
    historialPresupuestosCategorias,
    historialMetas,
    historialPagosRecurrentes,
  ];
}

typedef $$UsuariosTableCreateCompanionBuilder =
    UsuariosCompanion Function({
      required String id,
      required String email,
      required String nombre,
      Value<String?> avatarUrl,
      required String creadoEn,
      Value<String?> eliminadoEn,
      Value<bool> esAdmin,
      Value<int> rowid,
    });
typedef $$UsuariosTableUpdateCompanionBuilder =
    UsuariosCompanion Function({
      Value<String> id,
      Value<String> email,
      Value<String> nombre,
      Value<String?> avatarUrl,
      Value<String> creadoEn,
      Value<String?> eliminadoEn,
      Value<bool> esAdmin,
      Value<int> rowid,
    });

class $$UsuariosTableFilterComposer
    extends Composer<_$AppDatabase, $UsuariosTable> {
  $$UsuariosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get avatarUrl => $composableBuilder(
    column: $table.avatarUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get eliminadoEn => $composableBuilder(
    column: $table.eliminadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get esAdmin => $composableBuilder(
    column: $table.esAdmin,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UsuariosTableOrderingComposer
    extends Composer<_$AppDatabase, $UsuariosTable> {
  $$UsuariosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get avatarUrl => $composableBuilder(
    column: $table.avatarUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get eliminadoEn => $composableBuilder(
    column: $table.eliminadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get esAdmin => $composableBuilder(
    column: $table.esAdmin,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UsuariosTableAnnotationComposer
    extends Composer<_$AppDatabase, $UsuariosTable> {
  $$UsuariosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumn<String> get avatarUrl =>
      $composableBuilder(column: $table.avatarUrl, builder: (column) => column);

  GeneratedColumn<String> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  GeneratedColumn<String> get eliminadoEn => $composableBuilder(
    column: $table.eliminadoEn,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get esAdmin =>
      $composableBuilder(column: $table.esAdmin, builder: (column) => column);
}

class $$UsuariosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UsuariosTable,
          Usuario,
          $$UsuariosTableFilterComposer,
          $$UsuariosTableOrderingComposer,
          $$UsuariosTableAnnotationComposer,
          $$UsuariosTableCreateCompanionBuilder,
          $$UsuariosTableUpdateCompanionBuilder,
          (Usuario, BaseReferences<_$AppDatabase, $UsuariosTable, Usuario>),
          Usuario,
          PrefetchHooks Function()
        > {
  $$UsuariosTableTableManager(_$AppDatabase db, $UsuariosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UsuariosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UsuariosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UsuariosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> email = const Value.absent(),
                Value<String> nombre = const Value.absent(),
                Value<String?> avatarUrl = const Value.absent(),
                Value<String> creadoEn = const Value.absent(),
                Value<String?> eliminadoEn = const Value.absent(),
                Value<bool> esAdmin = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UsuariosCompanion(
                id: id,
                email: email,
                nombre: nombre,
                avatarUrl: avatarUrl,
                creadoEn: creadoEn,
                eliminadoEn: eliminadoEn,
                esAdmin: esAdmin,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String email,
                required String nombre,
                Value<String?> avatarUrl = const Value.absent(),
                required String creadoEn,
                Value<String?> eliminadoEn = const Value.absent(),
                Value<bool> esAdmin = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UsuariosCompanion.insert(
                id: id,
                email: email,
                nombre: nombre,
                avatarUrl: avatarUrl,
                creadoEn: creadoEn,
                eliminadoEn: eliminadoEn,
                esAdmin: esAdmin,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UsuariosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UsuariosTable,
      Usuario,
      $$UsuariosTableFilterComposer,
      $$UsuariosTableOrderingComposer,
      $$UsuariosTableAnnotationComposer,
      $$UsuariosTableCreateCompanionBuilder,
      $$UsuariosTableUpdateCompanionBuilder,
      (Usuario, BaseReferences<_$AppDatabase, $UsuariosTable, Usuario>),
      Usuario,
      PrefetchHooks Function()
    >;
typedef $$InstitucionesTableCreateCompanionBuilder =
    InstitucionesCompanion Function({
      required String id,
      Value<String?> idUsuario,
      Value<int?> pendienteSincronizar,
      Value<String?> actualizadoEn,
      required String nombre,
      required String icono,
      Value<String?> fondoHex,
      required int tipo,
      Value<String?> pais,
      required String creadoEn,
      Value<String?> eliminadoEn,
      Value<int> rowid,
    });
typedef $$InstitucionesTableUpdateCompanionBuilder =
    InstitucionesCompanion Function({
      Value<String> id,
      Value<String?> idUsuario,
      Value<int?> pendienteSincronizar,
      Value<String?> actualizadoEn,
      Value<String> nombre,
      Value<String> icono,
      Value<String?> fondoHex,
      Value<int> tipo,
      Value<String?> pais,
      Value<String> creadoEn,
      Value<String?> eliminadoEn,
      Value<int> rowid,
    });

class $$InstitucionesTableFilterComposer
    extends Composer<_$AppDatabase, $InstitucionesTable> {
  $$InstitucionesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idUsuario => $composableBuilder(
    column: $table.idUsuario,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pendienteSincronizar => $composableBuilder(
    column: $table.pendienteSincronizar,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get icono => $composableBuilder(
    column: $table.icono,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fondoHex => $composableBuilder(
    column: $table.fondoHex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pais => $composableBuilder(
    column: $table.pais,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get eliminadoEn => $composableBuilder(
    column: $table.eliminadoEn,
    builder: (column) => ColumnFilters(column),
  );
}

class $$InstitucionesTableOrderingComposer
    extends Composer<_$AppDatabase, $InstitucionesTable> {
  $$InstitucionesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idUsuario => $composableBuilder(
    column: $table.idUsuario,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pendienteSincronizar => $composableBuilder(
    column: $table.pendienteSincronizar,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get icono => $composableBuilder(
    column: $table.icono,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fondoHex => $composableBuilder(
    column: $table.fondoHex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pais => $composableBuilder(
    column: $table.pais,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get eliminadoEn => $composableBuilder(
    column: $table.eliminadoEn,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$InstitucionesTableAnnotationComposer
    extends Composer<_$AppDatabase, $InstitucionesTable> {
  $$InstitucionesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get idUsuario =>
      $composableBuilder(column: $table.idUsuario, builder: (column) => column);

  GeneratedColumn<int> get pendienteSincronizar => $composableBuilder(
    column: $table.pendienteSincronizar,
    builder: (column) => column,
  );

  GeneratedColumn<String> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumn<String> get icono =>
      $composableBuilder(column: $table.icono, builder: (column) => column);

  GeneratedColumn<String> get fondoHex =>
      $composableBuilder(column: $table.fondoHex, builder: (column) => column);

  GeneratedColumn<int> get tipo =>
      $composableBuilder(column: $table.tipo, builder: (column) => column);

  GeneratedColumn<String> get pais =>
      $composableBuilder(column: $table.pais, builder: (column) => column);

  GeneratedColumn<String> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  GeneratedColumn<String> get eliminadoEn => $composableBuilder(
    column: $table.eliminadoEn,
    builder: (column) => column,
  );
}

class $$InstitucionesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $InstitucionesTable,
          Institucione,
          $$InstitucionesTableFilterComposer,
          $$InstitucionesTableOrderingComposer,
          $$InstitucionesTableAnnotationComposer,
          $$InstitucionesTableCreateCompanionBuilder,
          $$InstitucionesTableUpdateCompanionBuilder,
          (
            Institucione,
            BaseReferences<_$AppDatabase, $InstitucionesTable, Institucione>,
          ),
          Institucione,
          PrefetchHooks Function()
        > {
  $$InstitucionesTableTableManager(_$AppDatabase db, $InstitucionesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InstitucionesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$InstitucionesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$InstitucionesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> idUsuario = const Value.absent(),
                Value<int?> pendienteSincronizar = const Value.absent(),
                Value<String?> actualizadoEn = const Value.absent(),
                Value<String> nombre = const Value.absent(),
                Value<String> icono = const Value.absent(),
                Value<String?> fondoHex = const Value.absent(),
                Value<int> tipo = const Value.absent(),
                Value<String?> pais = const Value.absent(),
                Value<String> creadoEn = const Value.absent(),
                Value<String?> eliminadoEn = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => InstitucionesCompanion(
                id: id,
                idUsuario: idUsuario,
                pendienteSincronizar: pendienteSincronizar,
                actualizadoEn: actualizadoEn,
                nombre: nombre,
                icono: icono,
                fondoHex: fondoHex,
                tipo: tipo,
                pais: pais,
                creadoEn: creadoEn,
                eliminadoEn: eliminadoEn,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> idUsuario = const Value.absent(),
                Value<int?> pendienteSincronizar = const Value.absent(),
                Value<String?> actualizadoEn = const Value.absent(),
                required String nombre,
                required String icono,
                Value<String?> fondoHex = const Value.absent(),
                required int tipo,
                Value<String?> pais = const Value.absent(),
                required String creadoEn,
                Value<String?> eliminadoEn = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => InstitucionesCompanion.insert(
                id: id,
                idUsuario: idUsuario,
                pendienteSincronizar: pendienteSincronizar,
                actualizadoEn: actualizadoEn,
                nombre: nombre,
                icono: icono,
                fondoHex: fondoHex,
                tipo: tipo,
                pais: pais,
                creadoEn: creadoEn,
                eliminadoEn: eliminadoEn,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$InstitucionesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $InstitucionesTable,
      Institucione,
      $$InstitucionesTableFilterComposer,
      $$InstitucionesTableOrderingComposer,
      $$InstitucionesTableAnnotationComposer,
      $$InstitucionesTableCreateCompanionBuilder,
      $$InstitucionesTableUpdateCompanionBuilder,
      (
        Institucione,
        BaseReferences<_$AppDatabase, $InstitucionesTable, Institucione>,
      ),
      Institucione,
      PrefetchHooks Function()
    >;
typedef $$CuentasTableCreateCompanionBuilder =
    CuentasCompanion Function({
      required String id,
      Value<String?> idUsuario,
      Value<int?> pendienteSincronizar,
      Value<String?> actualizadoEn,
      required String nombre,
      required String icono,
      required String moneda,
      required int tipo,
      Value<bool> archivada,
      Value<String?> idInstitucion,
      Value<String?> numeroCuenta,
      Value<String?> cci,
      required double saldoActual,
      required double saldoDisponible,
      required double lineaCredito,
      required double deudaTotal,
      required double deudaPEN,
      required double deudaUSD,
      Value<double?> tasaRendimientoAnual,
      Value<double?> limiteRetiroDiario,
      Value<int?> diaCorte,
      Value<int?> diaPago,
      Value<double?> tea,
      Value<double?> tcea,
      Value<String?> tipoSeguroDesgravamen,
      Value<double?> seguroDesgravamen,
      required String creadoEn,
      Value<String?> eliminadoEn,
      Value<int> rowid,
    });
typedef $$CuentasTableUpdateCompanionBuilder =
    CuentasCompanion Function({
      Value<String> id,
      Value<String?> idUsuario,
      Value<int?> pendienteSincronizar,
      Value<String?> actualizadoEn,
      Value<String> nombre,
      Value<String> icono,
      Value<String> moneda,
      Value<int> tipo,
      Value<bool> archivada,
      Value<String?> idInstitucion,
      Value<String?> numeroCuenta,
      Value<String?> cci,
      Value<double> saldoActual,
      Value<double> saldoDisponible,
      Value<double> lineaCredito,
      Value<double> deudaTotal,
      Value<double> deudaPEN,
      Value<double> deudaUSD,
      Value<double?> tasaRendimientoAnual,
      Value<double?> limiteRetiroDiario,
      Value<int?> diaCorte,
      Value<int?> diaPago,
      Value<double?> tea,
      Value<double?> tcea,
      Value<String?> tipoSeguroDesgravamen,
      Value<double?> seguroDesgravamen,
      Value<String> creadoEn,
      Value<String?> eliminadoEn,
      Value<int> rowid,
    });

class $$CuentasTableFilterComposer
    extends Composer<_$AppDatabase, $CuentasTable> {
  $$CuentasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idUsuario => $composableBuilder(
    column: $table.idUsuario,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pendienteSincronizar => $composableBuilder(
    column: $table.pendienteSincronizar,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get icono => $composableBuilder(
    column: $table.icono,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get moneda => $composableBuilder(
    column: $table.moneda,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get archivada => $composableBuilder(
    column: $table.archivada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idInstitucion => $composableBuilder(
    column: $table.idInstitucion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get numeroCuenta => $composableBuilder(
    column: $table.numeroCuenta,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cci => $composableBuilder(
    column: $table.cci,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get saldoActual => $composableBuilder(
    column: $table.saldoActual,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get saldoDisponible => $composableBuilder(
    column: $table.saldoDisponible,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get lineaCredito => $composableBuilder(
    column: $table.lineaCredito,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get deudaTotal => $composableBuilder(
    column: $table.deudaTotal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get deudaPEN => $composableBuilder(
    column: $table.deudaPEN,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get deudaUSD => $composableBuilder(
    column: $table.deudaUSD,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get tasaRendimientoAnual => $composableBuilder(
    column: $table.tasaRendimientoAnual,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get limiteRetiroDiario => $composableBuilder(
    column: $table.limiteRetiroDiario,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get diaCorte => $composableBuilder(
    column: $table.diaCorte,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get diaPago => $composableBuilder(
    column: $table.diaPago,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get tea => $composableBuilder(
    column: $table.tea,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get tcea => $composableBuilder(
    column: $table.tcea,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tipoSeguroDesgravamen => $composableBuilder(
    column: $table.tipoSeguroDesgravamen,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get seguroDesgravamen => $composableBuilder(
    column: $table.seguroDesgravamen,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get eliminadoEn => $composableBuilder(
    column: $table.eliminadoEn,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CuentasTableOrderingComposer
    extends Composer<_$AppDatabase, $CuentasTable> {
  $$CuentasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idUsuario => $composableBuilder(
    column: $table.idUsuario,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pendienteSincronizar => $composableBuilder(
    column: $table.pendienteSincronizar,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get icono => $composableBuilder(
    column: $table.icono,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get moneda => $composableBuilder(
    column: $table.moneda,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get archivada => $composableBuilder(
    column: $table.archivada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idInstitucion => $composableBuilder(
    column: $table.idInstitucion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get numeroCuenta => $composableBuilder(
    column: $table.numeroCuenta,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cci => $composableBuilder(
    column: $table.cci,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get saldoActual => $composableBuilder(
    column: $table.saldoActual,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get saldoDisponible => $composableBuilder(
    column: $table.saldoDisponible,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get lineaCredito => $composableBuilder(
    column: $table.lineaCredito,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get deudaTotal => $composableBuilder(
    column: $table.deudaTotal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get deudaPEN => $composableBuilder(
    column: $table.deudaPEN,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get deudaUSD => $composableBuilder(
    column: $table.deudaUSD,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get tasaRendimientoAnual => $composableBuilder(
    column: $table.tasaRendimientoAnual,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get limiteRetiroDiario => $composableBuilder(
    column: $table.limiteRetiroDiario,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get diaCorte => $composableBuilder(
    column: $table.diaCorte,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get diaPago => $composableBuilder(
    column: $table.diaPago,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get tea => $composableBuilder(
    column: $table.tea,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get tcea => $composableBuilder(
    column: $table.tcea,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tipoSeguroDesgravamen => $composableBuilder(
    column: $table.tipoSeguroDesgravamen,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get seguroDesgravamen => $composableBuilder(
    column: $table.seguroDesgravamen,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get eliminadoEn => $composableBuilder(
    column: $table.eliminadoEn,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CuentasTableAnnotationComposer
    extends Composer<_$AppDatabase, $CuentasTable> {
  $$CuentasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get idUsuario =>
      $composableBuilder(column: $table.idUsuario, builder: (column) => column);

  GeneratedColumn<int> get pendienteSincronizar => $composableBuilder(
    column: $table.pendienteSincronizar,
    builder: (column) => column,
  );

  GeneratedColumn<String> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumn<String> get icono =>
      $composableBuilder(column: $table.icono, builder: (column) => column);

  GeneratedColumn<String> get moneda =>
      $composableBuilder(column: $table.moneda, builder: (column) => column);

  GeneratedColumn<int> get tipo =>
      $composableBuilder(column: $table.tipo, builder: (column) => column);

  GeneratedColumn<bool> get archivada =>
      $composableBuilder(column: $table.archivada, builder: (column) => column);

  GeneratedColumn<String> get idInstitucion => $composableBuilder(
    column: $table.idInstitucion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get numeroCuenta => $composableBuilder(
    column: $table.numeroCuenta,
    builder: (column) => column,
  );

  GeneratedColumn<String> get cci =>
      $composableBuilder(column: $table.cci, builder: (column) => column);

  GeneratedColumn<double> get saldoActual => $composableBuilder(
    column: $table.saldoActual,
    builder: (column) => column,
  );

  GeneratedColumn<double> get saldoDisponible => $composableBuilder(
    column: $table.saldoDisponible,
    builder: (column) => column,
  );

  GeneratedColumn<double> get lineaCredito => $composableBuilder(
    column: $table.lineaCredito,
    builder: (column) => column,
  );

  GeneratedColumn<double> get deudaTotal => $composableBuilder(
    column: $table.deudaTotal,
    builder: (column) => column,
  );

  GeneratedColumn<double> get deudaPEN =>
      $composableBuilder(column: $table.deudaPEN, builder: (column) => column);

  GeneratedColumn<double> get deudaUSD =>
      $composableBuilder(column: $table.deudaUSD, builder: (column) => column);

  GeneratedColumn<double> get tasaRendimientoAnual => $composableBuilder(
    column: $table.tasaRendimientoAnual,
    builder: (column) => column,
  );

  GeneratedColumn<double> get limiteRetiroDiario => $composableBuilder(
    column: $table.limiteRetiroDiario,
    builder: (column) => column,
  );

  GeneratedColumn<int> get diaCorte =>
      $composableBuilder(column: $table.diaCorte, builder: (column) => column);

  GeneratedColumn<int> get diaPago =>
      $composableBuilder(column: $table.diaPago, builder: (column) => column);

  GeneratedColumn<double> get tea =>
      $composableBuilder(column: $table.tea, builder: (column) => column);

  GeneratedColumn<double> get tcea =>
      $composableBuilder(column: $table.tcea, builder: (column) => column);

  GeneratedColumn<String> get tipoSeguroDesgravamen => $composableBuilder(
    column: $table.tipoSeguroDesgravamen,
    builder: (column) => column,
  );

  GeneratedColumn<double> get seguroDesgravamen => $composableBuilder(
    column: $table.seguroDesgravamen,
    builder: (column) => column,
  );

  GeneratedColumn<String> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  GeneratedColumn<String> get eliminadoEn => $composableBuilder(
    column: $table.eliminadoEn,
    builder: (column) => column,
  );
}

class $$CuentasTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CuentasTable,
          Cuenta,
          $$CuentasTableFilterComposer,
          $$CuentasTableOrderingComposer,
          $$CuentasTableAnnotationComposer,
          $$CuentasTableCreateCompanionBuilder,
          $$CuentasTableUpdateCompanionBuilder,
          (Cuenta, BaseReferences<_$AppDatabase, $CuentasTable, Cuenta>),
          Cuenta,
          PrefetchHooks Function()
        > {
  $$CuentasTableTableManager(_$AppDatabase db, $CuentasTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CuentasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CuentasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CuentasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> idUsuario = const Value.absent(),
                Value<int?> pendienteSincronizar = const Value.absent(),
                Value<String?> actualizadoEn = const Value.absent(),
                Value<String> nombre = const Value.absent(),
                Value<String> icono = const Value.absent(),
                Value<String> moneda = const Value.absent(),
                Value<int> tipo = const Value.absent(),
                Value<bool> archivada = const Value.absent(),
                Value<String?> idInstitucion = const Value.absent(),
                Value<String?> numeroCuenta = const Value.absent(),
                Value<String?> cci = const Value.absent(),
                Value<double> saldoActual = const Value.absent(),
                Value<double> saldoDisponible = const Value.absent(),
                Value<double> lineaCredito = const Value.absent(),
                Value<double> deudaTotal = const Value.absent(),
                Value<double> deudaPEN = const Value.absent(),
                Value<double> deudaUSD = const Value.absent(),
                Value<double?> tasaRendimientoAnual = const Value.absent(),
                Value<double?> limiteRetiroDiario = const Value.absent(),
                Value<int?> diaCorte = const Value.absent(),
                Value<int?> diaPago = const Value.absent(),
                Value<double?> tea = const Value.absent(),
                Value<double?> tcea = const Value.absent(),
                Value<String?> tipoSeguroDesgravamen = const Value.absent(),
                Value<double?> seguroDesgravamen = const Value.absent(),
                Value<String> creadoEn = const Value.absent(),
                Value<String?> eliminadoEn = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CuentasCompanion(
                id: id,
                idUsuario: idUsuario,
                pendienteSincronizar: pendienteSincronizar,
                actualizadoEn: actualizadoEn,
                nombre: nombre,
                icono: icono,
                moneda: moneda,
                tipo: tipo,
                archivada: archivada,
                idInstitucion: idInstitucion,
                numeroCuenta: numeroCuenta,
                cci: cci,
                saldoActual: saldoActual,
                saldoDisponible: saldoDisponible,
                lineaCredito: lineaCredito,
                deudaTotal: deudaTotal,
                deudaPEN: deudaPEN,
                deudaUSD: deudaUSD,
                tasaRendimientoAnual: tasaRendimientoAnual,
                limiteRetiroDiario: limiteRetiroDiario,
                diaCorte: diaCorte,
                diaPago: diaPago,
                tea: tea,
                tcea: tcea,
                tipoSeguroDesgravamen: tipoSeguroDesgravamen,
                seguroDesgravamen: seguroDesgravamen,
                creadoEn: creadoEn,
                eliminadoEn: eliminadoEn,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> idUsuario = const Value.absent(),
                Value<int?> pendienteSincronizar = const Value.absent(),
                Value<String?> actualizadoEn = const Value.absent(),
                required String nombre,
                required String icono,
                required String moneda,
                required int tipo,
                Value<bool> archivada = const Value.absent(),
                Value<String?> idInstitucion = const Value.absent(),
                Value<String?> numeroCuenta = const Value.absent(),
                Value<String?> cci = const Value.absent(),
                required double saldoActual,
                required double saldoDisponible,
                required double lineaCredito,
                required double deudaTotal,
                required double deudaPEN,
                required double deudaUSD,
                Value<double?> tasaRendimientoAnual = const Value.absent(),
                Value<double?> limiteRetiroDiario = const Value.absent(),
                Value<int?> diaCorte = const Value.absent(),
                Value<int?> diaPago = const Value.absent(),
                Value<double?> tea = const Value.absent(),
                Value<double?> tcea = const Value.absent(),
                Value<String?> tipoSeguroDesgravamen = const Value.absent(),
                Value<double?> seguroDesgravamen = const Value.absent(),
                required String creadoEn,
                Value<String?> eliminadoEn = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CuentasCompanion.insert(
                id: id,
                idUsuario: idUsuario,
                pendienteSincronizar: pendienteSincronizar,
                actualizadoEn: actualizadoEn,
                nombre: nombre,
                icono: icono,
                moneda: moneda,
                tipo: tipo,
                archivada: archivada,
                idInstitucion: idInstitucion,
                numeroCuenta: numeroCuenta,
                cci: cci,
                saldoActual: saldoActual,
                saldoDisponible: saldoDisponible,
                lineaCredito: lineaCredito,
                deudaTotal: deudaTotal,
                deudaPEN: deudaPEN,
                deudaUSD: deudaUSD,
                tasaRendimientoAnual: tasaRendimientoAnual,
                limiteRetiroDiario: limiteRetiroDiario,
                diaCorte: diaCorte,
                diaPago: diaPago,
                tea: tea,
                tcea: tcea,
                tipoSeguroDesgravamen: tipoSeguroDesgravamen,
                seguroDesgravamen: seguroDesgravamen,
                creadoEn: creadoEn,
                eliminadoEn: eliminadoEn,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CuentasTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CuentasTable,
      Cuenta,
      $$CuentasTableFilterComposer,
      $$CuentasTableOrderingComposer,
      $$CuentasTableAnnotationComposer,
      $$CuentasTableCreateCompanionBuilder,
      $$CuentasTableUpdateCompanionBuilder,
      (Cuenta, BaseReferences<_$AppDatabase, $CuentasTable, Cuenta>),
      Cuenta,
      PrefetchHooks Function()
    >;
typedef $$TarjetasTableCreateCompanionBuilder =
    TarjetasCompanion Function({
      required String id,
      Value<String?> idUsuario,
      Value<int?> pendienteSincronizar,
      Value<String?> actualizadoEn,
      required String nombre,
      required int tipo,
      Value<String?> ultimosCuatro,
      Value<String?> fechaVencimiento,
      Value<String?> marca,
      Value<String?> nombreTitularExterior,
      Value<double?> limiteTransaccionPersonalizado,
      Value<String?> icono,
      Value<String?> fondoHex,
      required String creadoEn,
      Value<String?> eliminadoEn,
      Value<int> rowid,
    });
typedef $$TarjetasTableUpdateCompanionBuilder =
    TarjetasCompanion Function({
      Value<String> id,
      Value<String?> idUsuario,
      Value<int?> pendienteSincronizar,
      Value<String?> actualizadoEn,
      Value<String> nombre,
      Value<int> tipo,
      Value<String?> ultimosCuatro,
      Value<String?> fechaVencimiento,
      Value<String?> marca,
      Value<String?> nombreTitularExterior,
      Value<double?> limiteTransaccionPersonalizado,
      Value<String?> icono,
      Value<String?> fondoHex,
      Value<String> creadoEn,
      Value<String?> eliminadoEn,
      Value<int> rowid,
    });

class $$TarjetasTableFilterComposer
    extends Composer<_$AppDatabase, $TarjetasTable> {
  $$TarjetasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idUsuario => $composableBuilder(
    column: $table.idUsuario,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pendienteSincronizar => $composableBuilder(
    column: $table.pendienteSincronizar,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ultimosCuatro => $composableBuilder(
    column: $table.ultimosCuatro,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fechaVencimiento => $composableBuilder(
    column: $table.fechaVencimiento,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get marca => $composableBuilder(
    column: $table.marca,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombreTitularExterior => $composableBuilder(
    column: $table.nombreTitularExterior,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get limiteTransaccionPersonalizado =>
      $composableBuilder(
        column: $table.limiteTransaccionPersonalizado,
        builder: (column) => ColumnFilters(column),
      );

  ColumnFilters<String> get icono => $composableBuilder(
    column: $table.icono,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fondoHex => $composableBuilder(
    column: $table.fondoHex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get eliminadoEn => $composableBuilder(
    column: $table.eliminadoEn,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TarjetasTableOrderingComposer
    extends Composer<_$AppDatabase, $TarjetasTable> {
  $$TarjetasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idUsuario => $composableBuilder(
    column: $table.idUsuario,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pendienteSincronizar => $composableBuilder(
    column: $table.pendienteSincronizar,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ultimosCuatro => $composableBuilder(
    column: $table.ultimosCuatro,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fechaVencimiento => $composableBuilder(
    column: $table.fechaVencimiento,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get marca => $composableBuilder(
    column: $table.marca,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombreTitularExterior => $composableBuilder(
    column: $table.nombreTitularExterior,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get limiteTransaccionPersonalizado =>
      $composableBuilder(
        column: $table.limiteTransaccionPersonalizado,
        builder: (column) => ColumnOrderings(column),
      );

  ColumnOrderings<String> get icono => $composableBuilder(
    column: $table.icono,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fondoHex => $composableBuilder(
    column: $table.fondoHex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get eliminadoEn => $composableBuilder(
    column: $table.eliminadoEn,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TarjetasTableAnnotationComposer
    extends Composer<_$AppDatabase, $TarjetasTable> {
  $$TarjetasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get idUsuario =>
      $composableBuilder(column: $table.idUsuario, builder: (column) => column);

  GeneratedColumn<int> get pendienteSincronizar => $composableBuilder(
    column: $table.pendienteSincronizar,
    builder: (column) => column,
  );

  GeneratedColumn<String> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumn<int> get tipo =>
      $composableBuilder(column: $table.tipo, builder: (column) => column);

  GeneratedColumn<String> get ultimosCuatro => $composableBuilder(
    column: $table.ultimosCuatro,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fechaVencimiento => $composableBuilder(
    column: $table.fechaVencimiento,
    builder: (column) => column,
  );

  GeneratedColumn<String> get marca =>
      $composableBuilder(column: $table.marca, builder: (column) => column);

  GeneratedColumn<String> get nombreTitularExterior => $composableBuilder(
    column: $table.nombreTitularExterior,
    builder: (column) => column,
  );

  GeneratedColumn<double> get limiteTransaccionPersonalizado =>
      $composableBuilder(
        column: $table.limiteTransaccionPersonalizado,
        builder: (column) => column,
      );

  GeneratedColumn<String> get icono =>
      $composableBuilder(column: $table.icono, builder: (column) => column);

  GeneratedColumn<String> get fondoHex =>
      $composableBuilder(column: $table.fondoHex, builder: (column) => column);

  GeneratedColumn<String> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  GeneratedColumn<String> get eliminadoEn => $composableBuilder(
    column: $table.eliminadoEn,
    builder: (column) => column,
  );
}

class $$TarjetasTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TarjetasTable,
          Tarjeta,
          $$TarjetasTableFilterComposer,
          $$TarjetasTableOrderingComposer,
          $$TarjetasTableAnnotationComposer,
          $$TarjetasTableCreateCompanionBuilder,
          $$TarjetasTableUpdateCompanionBuilder,
          (Tarjeta, BaseReferences<_$AppDatabase, $TarjetasTable, Tarjeta>),
          Tarjeta,
          PrefetchHooks Function()
        > {
  $$TarjetasTableTableManager(_$AppDatabase db, $TarjetasTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TarjetasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TarjetasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TarjetasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> idUsuario = const Value.absent(),
                Value<int?> pendienteSincronizar = const Value.absent(),
                Value<String?> actualizadoEn = const Value.absent(),
                Value<String> nombre = const Value.absent(),
                Value<int> tipo = const Value.absent(),
                Value<String?> ultimosCuatro = const Value.absent(),
                Value<String?> fechaVencimiento = const Value.absent(),
                Value<String?> marca = const Value.absent(),
                Value<String?> nombreTitularExterior = const Value.absent(),
                Value<double?> limiteTransaccionPersonalizado =
                    const Value.absent(),
                Value<String?> icono = const Value.absent(),
                Value<String?> fondoHex = const Value.absent(),
                Value<String> creadoEn = const Value.absent(),
                Value<String?> eliminadoEn = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TarjetasCompanion(
                id: id,
                idUsuario: idUsuario,
                pendienteSincronizar: pendienteSincronizar,
                actualizadoEn: actualizadoEn,
                nombre: nombre,
                tipo: tipo,
                ultimosCuatro: ultimosCuatro,
                fechaVencimiento: fechaVencimiento,
                marca: marca,
                nombreTitularExterior: nombreTitularExterior,
                limiteTransaccionPersonalizado: limiteTransaccionPersonalizado,
                icono: icono,
                fondoHex: fondoHex,
                creadoEn: creadoEn,
                eliminadoEn: eliminadoEn,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> idUsuario = const Value.absent(),
                Value<int?> pendienteSincronizar = const Value.absent(),
                Value<String?> actualizadoEn = const Value.absent(),
                required String nombre,
                required int tipo,
                Value<String?> ultimosCuatro = const Value.absent(),
                Value<String?> fechaVencimiento = const Value.absent(),
                Value<String?> marca = const Value.absent(),
                Value<String?> nombreTitularExterior = const Value.absent(),
                Value<double?> limiteTransaccionPersonalizado =
                    const Value.absent(),
                Value<String?> icono = const Value.absent(),
                Value<String?> fondoHex = const Value.absent(),
                required String creadoEn,
                Value<String?> eliminadoEn = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TarjetasCompanion.insert(
                id: id,
                idUsuario: idUsuario,
                pendienteSincronizar: pendienteSincronizar,
                actualizadoEn: actualizadoEn,
                nombre: nombre,
                tipo: tipo,
                ultimosCuatro: ultimosCuatro,
                fechaVencimiento: fechaVencimiento,
                marca: marca,
                nombreTitularExterior: nombreTitularExterior,
                limiteTransaccionPersonalizado: limiteTransaccionPersonalizado,
                icono: icono,
                fondoHex: fondoHex,
                creadoEn: creadoEn,
                eliminadoEn: eliminadoEn,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TarjetasTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TarjetasTable,
      Tarjeta,
      $$TarjetasTableFilterComposer,
      $$TarjetasTableOrderingComposer,
      $$TarjetasTableAnnotationComposer,
      $$TarjetasTableCreateCompanionBuilder,
      $$TarjetasTableUpdateCompanionBuilder,
      (Tarjeta, BaseReferences<_$AppDatabase, $TarjetasTable, Tarjeta>),
      Tarjeta,
      PrefetchHooks Function()
    >;
typedef $$TarjetaCuentasTableCreateCompanionBuilder =
    TarjetaCuentasCompanion Function({
      required String id,
      Value<String?> idUsuario,
      Value<int?> pendienteSincronizar,
      Value<String?> actualizadoEn,
      required String idTarjeta,
      required String idCuenta,
      Value<bool> esPrincipal,
      Value<int> ordenPrioridad,
      Value<bool> preguntarSiempre,
      required String creadoEn,
      Value<String?> eliminadoEn,
      Value<int> rowid,
    });
typedef $$TarjetaCuentasTableUpdateCompanionBuilder =
    TarjetaCuentasCompanion Function({
      Value<String> id,
      Value<String?> idUsuario,
      Value<int?> pendienteSincronizar,
      Value<String?> actualizadoEn,
      Value<String> idTarjeta,
      Value<String> idCuenta,
      Value<bool> esPrincipal,
      Value<int> ordenPrioridad,
      Value<bool> preguntarSiempre,
      Value<String> creadoEn,
      Value<String?> eliminadoEn,
      Value<int> rowid,
    });

class $$TarjetaCuentasTableFilterComposer
    extends Composer<_$AppDatabase, $TarjetaCuentasTable> {
  $$TarjetaCuentasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idUsuario => $composableBuilder(
    column: $table.idUsuario,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pendienteSincronizar => $composableBuilder(
    column: $table.pendienteSincronizar,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idTarjeta => $composableBuilder(
    column: $table.idTarjeta,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idCuenta => $composableBuilder(
    column: $table.idCuenta,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get esPrincipal => $composableBuilder(
    column: $table.esPrincipal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ordenPrioridad => $composableBuilder(
    column: $table.ordenPrioridad,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get preguntarSiempre => $composableBuilder(
    column: $table.preguntarSiempre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get eliminadoEn => $composableBuilder(
    column: $table.eliminadoEn,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TarjetaCuentasTableOrderingComposer
    extends Composer<_$AppDatabase, $TarjetaCuentasTable> {
  $$TarjetaCuentasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idUsuario => $composableBuilder(
    column: $table.idUsuario,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pendienteSincronizar => $composableBuilder(
    column: $table.pendienteSincronizar,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idTarjeta => $composableBuilder(
    column: $table.idTarjeta,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idCuenta => $composableBuilder(
    column: $table.idCuenta,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get esPrincipal => $composableBuilder(
    column: $table.esPrincipal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ordenPrioridad => $composableBuilder(
    column: $table.ordenPrioridad,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get preguntarSiempre => $composableBuilder(
    column: $table.preguntarSiempre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get eliminadoEn => $composableBuilder(
    column: $table.eliminadoEn,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TarjetaCuentasTableAnnotationComposer
    extends Composer<_$AppDatabase, $TarjetaCuentasTable> {
  $$TarjetaCuentasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get idUsuario =>
      $composableBuilder(column: $table.idUsuario, builder: (column) => column);

  GeneratedColumn<int> get pendienteSincronizar => $composableBuilder(
    column: $table.pendienteSincronizar,
    builder: (column) => column,
  );

  GeneratedColumn<String> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => column,
  );

  GeneratedColumn<String> get idTarjeta =>
      $composableBuilder(column: $table.idTarjeta, builder: (column) => column);

  GeneratedColumn<String> get idCuenta =>
      $composableBuilder(column: $table.idCuenta, builder: (column) => column);

  GeneratedColumn<bool> get esPrincipal => $composableBuilder(
    column: $table.esPrincipal,
    builder: (column) => column,
  );

  GeneratedColumn<int> get ordenPrioridad => $composableBuilder(
    column: $table.ordenPrioridad,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get preguntarSiempre => $composableBuilder(
    column: $table.preguntarSiempre,
    builder: (column) => column,
  );

  GeneratedColumn<String> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  GeneratedColumn<String> get eliminadoEn => $composableBuilder(
    column: $table.eliminadoEn,
    builder: (column) => column,
  );
}

class $$TarjetaCuentasTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TarjetaCuentasTable,
          TarjetaCuenta,
          $$TarjetaCuentasTableFilterComposer,
          $$TarjetaCuentasTableOrderingComposer,
          $$TarjetaCuentasTableAnnotationComposer,
          $$TarjetaCuentasTableCreateCompanionBuilder,
          $$TarjetaCuentasTableUpdateCompanionBuilder,
          (
            TarjetaCuenta,
            BaseReferences<_$AppDatabase, $TarjetaCuentasTable, TarjetaCuenta>,
          ),
          TarjetaCuenta,
          PrefetchHooks Function()
        > {
  $$TarjetaCuentasTableTableManager(
    _$AppDatabase db,
    $TarjetaCuentasTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TarjetaCuentasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TarjetaCuentasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TarjetaCuentasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> idUsuario = const Value.absent(),
                Value<int?> pendienteSincronizar = const Value.absent(),
                Value<String?> actualizadoEn = const Value.absent(),
                Value<String> idTarjeta = const Value.absent(),
                Value<String> idCuenta = const Value.absent(),
                Value<bool> esPrincipal = const Value.absent(),
                Value<int> ordenPrioridad = const Value.absent(),
                Value<bool> preguntarSiempre = const Value.absent(),
                Value<String> creadoEn = const Value.absent(),
                Value<String?> eliminadoEn = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TarjetaCuentasCompanion(
                id: id,
                idUsuario: idUsuario,
                pendienteSincronizar: pendienteSincronizar,
                actualizadoEn: actualizadoEn,
                idTarjeta: idTarjeta,
                idCuenta: idCuenta,
                esPrincipal: esPrincipal,
                ordenPrioridad: ordenPrioridad,
                preguntarSiempre: preguntarSiempre,
                creadoEn: creadoEn,
                eliminadoEn: eliminadoEn,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> idUsuario = const Value.absent(),
                Value<int?> pendienteSincronizar = const Value.absent(),
                Value<String?> actualizadoEn = const Value.absent(),
                required String idTarjeta,
                required String idCuenta,
                Value<bool> esPrincipal = const Value.absent(),
                Value<int> ordenPrioridad = const Value.absent(),
                Value<bool> preguntarSiempre = const Value.absent(),
                required String creadoEn,
                Value<String?> eliminadoEn = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TarjetaCuentasCompanion.insert(
                id: id,
                idUsuario: idUsuario,
                pendienteSincronizar: pendienteSincronizar,
                actualizadoEn: actualizadoEn,
                idTarjeta: idTarjeta,
                idCuenta: idCuenta,
                esPrincipal: esPrincipal,
                ordenPrioridad: ordenPrioridad,
                preguntarSiempre: preguntarSiempre,
                creadoEn: creadoEn,
                eliminadoEn: eliminadoEn,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TarjetaCuentasTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TarjetaCuentasTable,
      TarjetaCuenta,
      $$TarjetaCuentasTableFilterComposer,
      $$TarjetaCuentasTableOrderingComposer,
      $$TarjetaCuentasTableAnnotationComposer,
      $$TarjetaCuentasTableCreateCompanionBuilder,
      $$TarjetaCuentasTableUpdateCompanionBuilder,
      (
        TarjetaCuenta,
        BaseReferences<_$AppDatabase, $TarjetaCuentasTable, TarjetaCuenta>,
      ),
      TarjetaCuenta,
      PrefetchHooks Function()
    >;
typedef $$CategoriasTableCreateCompanionBuilder =
    CategoriasCompanion Function({
      required String id,
      Value<String?> idUsuario,
      Value<int?> pendienteSincronizar,
      Value<String?> actualizadoEn,
      required String nombre,
      required int tipo,
      required String icono,
      required String moneda,
      required double montoPresupuesto,
      Value<String?> idPadre,
      required String creadoEn,
      Value<String?> eliminadoEn,
      Value<int> rowid,
    });
typedef $$CategoriasTableUpdateCompanionBuilder =
    CategoriasCompanion Function({
      Value<String> id,
      Value<String?> idUsuario,
      Value<int?> pendienteSincronizar,
      Value<String?> actualizadoEn,
      Value<String> nombre,
      Value<int> tipo,
      Value<String> icono,
      Value<String> moneda,
      Value<double> montoPresupuesto,
      Value<String?> idPadre,
      Value<String> creadoEn,
      Value<String?> eliminadoEn,
      Value<int> rowid,
    });

class $$CategoriasTableFilterComposer
    extends Composer<_$AppDatabase, $CategoriasTable> {
  $$CategoriasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idUsuario => $composableBuilder(
    column: $table.idUsuario,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pendienteSincronizar => $composableBuilder(
    column: $table.pendienteSincronizar,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get icono => $composableBuilder(
    column: $table.icono,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get moneda => $composableBuilder(
    column: $table.moneda,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get montoPresupuesto => $composableBuilder(
    column: $table.montoPresupuesto,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idPadre => $composableBuilder(
    column: $table.idPadre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get eliminadoEn => $composableBuilder(
    column: $table.eliminadoEn,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CategoriasTableOrderingComposer
    extends Composer<_$AppDatabase, $CategoriasTable> {
  $$CategoriasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idUsuario => $composableBuilder(
    column: $table.idUsuario,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pendienteSincronizar => $composableBuilder(
    column: $table.pendienteSincronizar,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get icono => $composableBuilder(
    column: $table.icono,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get moneda => $composableBuilder(
    column: $table.moneda,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get montoPresupuesto => $composableBuilder(
    column: $table.montoPresupuesto,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idPadre => $composableBuilder(
    column: $table.idPadre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get eliminadoEn => $composableBuilder(
    column: $table.eliminadoEn,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CategoriasTableAnnotationComposer
    extends Composer<_$AppDatabase, $CategoriasTable> {
  $$CategoriasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get idUsuario =>
      $composableBuilder(column: $table.idUsuario, builder: (column) => column);

  GeneratedColumn<int> get pendienteSincronizar => $composableBuilder(
    column: $table.pendienteSincronizar,
    builder: (column) => column,
  );

  GeneratedColumn<String> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumn<int> get tipo =>
      $composableBuilder(column: $table.tipo, builder: (column) => column);

  GeneratedColumn<String> get icono =>
      $composableBuilder(column: $table.icono, builder: (column) => column);

  GeneratedColumn<String> get moneda =>
      $composableBuilder(column: $table.moneda, builder: (column) => column);

  GeneratedColumn<double> get montoPresupuesto => $composableBuilder(
    column: $table.montoPresupuesto,
    builder: (column) => column,
  );

  GeneratedColumn<String> get idPadre =>
      $composableBuilder(column: $table.idPadre, builder: (column) => column);

  GeneratedColumn<String> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  GeneratedColumn<String> get eliminadoEn => $composableBuilder(
    column: $table.eliminadoEn,
    builder: (column) => column,
  );
}

class $$CategoriasTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CategoriasTable,
          Categoria,
          $$CategoriasTableFilterComposer,
          $$CategoriasTableOrderingComposer,
          $$CategoriasTableAnnotationComposer,
          $$CategoriasTableCreateCompanionBuilder,
          $$CategoriasTableUpdateCompanionBuilder,
          (
            Categoria,
            BaseReferences<_$AppDatabase, $CategoriasTable, Categoria>,
          ),
          Categoria,
          PrefetchHooks Function()
        > {
  $$CategoriasTableTableManager(_$AppDatabase db, $CategoriasTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CategoriasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CategoriasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CategoriasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> idUsuario = const Value.absent(),
                Value<int?> pendienteSincronizar = const Value.absent(),
                Value<String?> actualizadoEn = const Value.absent(),
                Value<String> nombre = const Value.absent(),
                Value<int> tipo = const Value.absent(),
                Value<String> icono = const Value.absent(),
                Value<String> moneda = const Value.absent(),
                Value<double> montoPresupuesto = const Value.absent(),
                Value<String?> idPadre = const Value.absent(),
                Value<String> creadoEn = const Value.absent(),
                Value<String?> eliminadoEn = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CategoriasCompanion(
                id: id,
                idUsuario: idUsuario,
                pendienteSincronizar: pendienteSincronizar,
                actualizadoEn: actualizadoEn,
                nombre: nombre,
                tipo: tipo,
                icono: icono,
                moneda: moneda,
                montoPresupuesto: montoPresupuesto,
                idPadre: idPadre,
                creadoEn: creadoEn,
                eliminadoEn: eliminadoEn,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> idUsuario = const Value.absent(),
                Value<int?> pendienteSincronizar = const Value.absent(),
                Value<String?> actualizadoEn = const Value.absent(),
                required String nombre,
                required int tipo,
                required String icono,
                required String moneda,
                required double montoPresupuesto,
                Value<String?> idPadre = const Value.absent(),
                required String creadoEn,
                Value<String?> eliminadoEn = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CategoriasCompanion.insert(
                id: id,
                idUsuario: idUsuario,
                pendienteSincronizar: pendienteSincronizar,
                actualizadoEn: actualizadoEn,
                nombre: nombre,
                tipo: tipo,
                icono: icono,
                moneda: moneda,
                montoPresupuesto: montoPresupuesto,
                idPadre: idPadre,
                creadoEn: creadoEn,
                eliminadoEn: eliminadoEn,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CategoriasTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CategoriasTable,
      Categoria,
      $$CategoriasTableFilterComposer,
      $$CategoriasTableOrderingComposer,
      $$CategoriasTableAnnotationComposer,
      $$CategoriasTableCreateCompanionBuilder,
      $$CategoriasTableUpdateCompanionBuilder,
      (Categoria, BaseReferences<_$AppDatabase, $CategoriasTable, Categoria>),
      Categoria,
      PrefetchHooks Function()
    >;
typedef $$TransaccionesTableCreateCompanionBuilder =
    TransaccionesCompanion Function({
      required String id,
      Value<String?> idUsuario,
      Value<int?> pendienteSincronizar,
      Value<String?> actualizadoEn,
      required int tipo,
      required double monto,
      required String moneda,
      required String descripcion,
      required String fecha,
      required int estado,
      Value<String?> idCuentaOrigen,
      Value<String?> idCuentaDestino,
      Value<String?> idTarjeta,
      Value<String?> idCategoria,
      Value<String?> creadoEn,
      Value<String?> detallesJson,
      Value<String?> colaboradoresJson,
      Value<bool> esCompraCuotas,
      Value<String?> configCuotasJson,
      Value<String?> idDeudaAsociada,
      Value<String?> comprobanteUrl,
      Value<bool> pendienteSubidaImagen,
      Value<String?> ubicacion,
      Value<String?> etiquetas,
      Value<double?> tipoCambioAplicado,
      Value<double?> feeTransferencia,
      Value<bool> conciliada,
      Value<String?> idTransaccionRed,
      Value<String?> eliminadoEn,
      Value<int> rowid,
    });
typedef $$TransaccionesTableUpdateCompanionBuilder =
    TransaccionesCompanion Function({
      Value<String> id,
      Value<String?> idUsuario,
      Value<int?> pendienteSincronizar,
      Value<String?> actualizadoEn,
      Value<int> tipo,
      Value<double> monto,
      Value<String> moneda,
      Value<String> descripcion,
      Value<String> fecha,
      Value<int> estado,
      Value<String?> idCuentaOrigen,
      Value<String?> idCuentaDestino,
      Value<String?> idTarjeta,
      Value<String?> idCategoria,
      Value<String?> creadoEn,
      Value<String?> detallesJson,
      Value<String?> colaboradoresJson,
      Value<bool> esCompraCuotas,
      Value<String?> configCuotasJson,
      Value<String?> idDeudaAsociada,
      Value<String?> comprobanteUrl,
      Value<bool> pendienteSubidaImagen,
      Value<String?> ubicacion,
      Value<String?> etiquetas,
      Value<double?> tipoCambioAplicado,
      Value<double?> feeTransferencia,
      Value<bool> conciliada,
      Value<String?> idTransaccionRed,
      Value<String?> eliminadoEn,
      Value<int> rowid,
    });

class $$TransaccionesTableFilterComposer
    extends Composer<_$AppDatabase, $TransaccionesTable> {
  $$TransaccionesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idUsuario => $composableBuilder(
    column: $table.idUsuario,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pendienteSincronizar => $composableBuilder(
    column: $table.pendienteSincronizar,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get monto => $composableBuilder(
    column: $table.monto,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get moneda => $composableBuilder(
    column: $table.moneda,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get descripcion => $composableBuilder(
    column: $table.descripcion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fecha => $composableBuilder(
    column: $table.fecha,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idCuentaOrigen => $composableBuilder(
    column: $table.idCuentaOrigen,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idCuentaDestino => $composableBuilder(
    column: $table.idCuentaDestino,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idTarjeta => $composableBuilder(
    column: $table.idTarjeta,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idCategoria => $composableBuilder(
    column: $table.idCategoria,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get detallesJson => $composableBuilder(
    column: $table.detallesJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get colaboradoresJson => $composableBuilder(
    column: $table.colaboradoresJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get esCompraCuotas => $composableBuilder(
    column: $table.esCompraCuotas,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get configCuotasJson => $composableBuilder(
    column: $table.configCuotasJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idDeudaAsociada => $composableBuilder(
    column: $table.idDeudaAsociada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get comprobanteUrl => $composableBuilder(
    column: $table.comprobanteUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get pendienteSubidaImagen => $composableBuilder(
    column: $table.pendienteSubidaImagen,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ubicacion => $composableBuilder(
    column: $table.ubicacion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get etiquetas => $composableBuilder(
    column: $table.etiquetas,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get tipoCambioAplicado => $composableBuilder(
    column: $table.tipoCambioAplicado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get feeTransferencia => $composableBuilder(
    column: $table.feeTransferencia,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get conciliada => $composableBuilder(
    column: $table.conciliada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idTransaccionRed => $composableBuilder(
    column: $table.idTransaccionRed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get eliminadoEn => $composableBuilder(
    column: $table.eliminadoEn,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TransaccionesTableOrderingComposer
    extends Composer<_$AppDatabase, $TransaccionesTable> {
  $$TransaccionesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idUsuario => $composableBuilder(
    column: $table.idUsuario,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pendienteSincronizar => $composableBuilder(
    column: $table.pendienteSincronizar,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get monto => $composableBuilder(
    column: $table.monto,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get moneda => $composableBuilder(
    column: $table.moneda,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get descripcion => $composableBuilder(
    column: $table.descripcion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fecha => $composableBuilder(
    column: $table.fecha,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idCuentaOrigen => $composableBuilder(
    column: $table.idCuentaOrigen,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idCuentaDestino => $composableBuilder(
    column: $table.idCuentaDestino,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idTarjeta => $composableBuilder(
    column: $table.idTarjeta,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idCategoria => $composableBuilder(
    column: $table.idCategoria,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get detallesJson => $composableBuilder(
    column: $table.detallesJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get colaboradoresJson => $composableBuilder(
    column: $table.colaboradoresJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get esCompraCuotas => $composableBuilder(
    column: $table.esCompraCuotas,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get configCuotasJson => $composableBuilder(
    column: $table.configCuotasJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idDeudaAsociada => $composableBuilder(
    column: $table.idDeudaAsociada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get comprobanteUrl => $composableBuilder(
    column: $table.comprobanteUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get pendienteSubidaImagen => $composableBuilder(
    column: $table.pendienteSubidaImagen,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ubicacion => $composableBuilder(
    column: $table.ubicacion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get etiquetas => $composableBuilder(
    column: $table.etiquetas,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get tipoCambioAplicado => $composableBuilder(
    column: $table.tipoCambioAplicado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get feeTransferencia => $composableBuilder(
    column: $table.feeTransferencia,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get conciliada => $composableBuilder(
    column: $table.conciliada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idTransaccionRed => $composableBuilder(
    column: $table.idTransaccionRed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get eliminadoEn => $composableBuilder(
    column: $table.eliminadoEn,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TransaccionesTableAnnotationComposer
    extends Composer<_$AppDatabase, $TransaccionesTable> {
  $$TransaccionesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get idUsuario =>
      $composableBuilder(column: $table.idUsuario, builder: (column) => column);

  GeneratedColumn<int> get pendienteSincronizar => $composableBuilder(
    column: $table.pendienteSincronizar,
    builder: (column) => column,
  );

  GeneratedColumn<String> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => column,
  );

  GeneratedColumn<int> get tipo =>
      $composableBuilder(column: $table.tipo, builder: (column) => column);

  GeneratedColumn<double> get monto =>
      $composableBuilder(column: $table.monto, builder: (column) => column);

  GeneratedColumn<String> get moneda =>
      $composableBuilder(column: $table.moneda, builder: (column) => column);

  GeneratedColumn<String> get descripcion => $composableBuilder(
    column: $table.descripcion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fecha =>
      $composableBuilder(column: $table.fecha, builder: (column) => column);

  GeneratedColumn<int> get estado =>
      $composableBuilder(column: $table.estado, builder: (column) => column);

  GeneratedColumn<String> get idCuentaOrigen => $composableBuilder(
    column: $table.idCuentaOrigen,
    builder: (column) => column,
  );

  GeneratedColumn<String> get idCuentaDestino => $composableBuilder(
    column: $table.idCuentaDestino,
    builder: (column) => column,
  );

  GeneratedColumn<String> get idTarjeta =>
      $composableBuilder(column: $table.idTarjeta, builder: (column) => column);

  GeneratedColumn<String> get idCategoria => $composableBuilder(
    column: $table.idCategoria,
    builder: (column) => column,
  );

  GeneratedColumn<String> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  GeneratedColumn<String> get detallesJson => $composableBuilder(
    column: $table.detallesJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get colaboradoresJson => $composableBuilder(
    column: $table.colaboradoresJson,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get esCompraCuotas => $composableBuilder(
    column: $table.esCompraCuotas,
    builder: (column) => column,
  );

  GeneratedColumn<String> get configCuotasJson => $composableBuilder(
    column: $table.configCuotasJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get idDeudaAsociada => $composableBuilder(
    column: $table.idDeudaAsociada,
    builder: (column) => column,
  );

  GeneratedColumn<String> get comprobanteUrl => $composableBuilder(
    column: $table.comprobanteUrl,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get pendienteSubidaImagen => $composableBuilder(
    column: $table.pendienteSubidaImagen,
    builder: (column) => column,
  );

  GeneratedColumn<String> get ubicacion =>
      $composableBuilder(column: $table.ubicacion, builder: (column) => column);

  GeneratedColumn<String> get etiquetas =>
      $composableBuilder(column: $table.etiquetas, builder: (column) => column);

  GeneratedColumn<double> get tipoCambioAplicado => $composableBuilder(
    column: $table.tipoCambioAplicado,
    builder: (column) => column,
  );

  GeneratedColumn<double> get feeTransferencia => $composableBuilder(
    column: $table.feeTransferencia,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get conciliada => $composableBuilder(
    column: $table.conciliada,
    builder: (column) => column,
  );

  GeneratedColumn<String> get idTransaccionRed => $composableBuilder(
    column: $table.idTransaccionRed,
    builder: (column) => column,
  );

  GeneratedColumn<String> get eliminadoEn => $composableBuilder(
    column: $table.eliminadoEn,
    builder: (column) => column,
  );
}

class $$TransaccionesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TransaccionesTable,
          Transaccione,
          $$TransaccionesTableFilterComposer,
          $$TransaccionesTableOrderingComposer,
          $$TransaccionesTableAnnotationComposer,
          $$TransaccionesTableCreateCompanionBuilder,
          $$TransaccionesTableUpdateCompanionBuilder,
          (
            Transaccione,
            BaseReferences<_$AppDatabase, $TransaccionesTable, Transaccione>,
          ),
          Transaccione,
          PrefetchHooks Function()
        > {
  $$TransaccionesTableTableManager(_$AppDatabase db, $TransaccionesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TransaccionesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TransaccionesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TransaccionesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> idUsuario = const Value.absent(),
                Value<int?> pendienteSincronizar = const Value.absent(),
                Value<String?> actualizadoEn = const Value.absent(),
                Value<int> tipo = const Value.absent(),
                Value<double> monto = const Value.absent(),
                Value<String> moneda = const Value.absent(),
                Value<String> descripcion = const Value.absent(),
                Value<String> fecha = const Value.absent(),
                Value<int> estado = const Value.absent(),
                Value<String?> idCuentaOrigen = const Value.absent(),
                Value<String?> idCuentaDestino = const Value.absent(),
                Value<String?> idTarjeta = const Value.absent(),
                Value<String?> idCategoria = const Value.absent(),
                Value<String?> creadoEn = const Value.absent(),
                Value<String?> detallesJson = const Value.absent(),
                Value<String?> colaboradoresJson = const Value.absent(),
                Value<bool> esCompraCuotas = const Value.absent(),
                Value<String?> configCuotasJson = const Value.absent(),
                Value<String?> idDeudaAsociada = const Value.absent(),
                Value<String?> comprobanteUrl = const Value.absent(),
                Value<bool> pendienteSubidaImagen = const Value.absent(),
                Value<String?> ubicacion = const Value.absent(),
                Value<String?> etiquetas = const Value.absent(),
                Value<double?> tipoCambioAplicado = const Value.absent(),
                Value<double?> feeTransferencia = const Value.absent(),
                Value<bool> conciliada = const Value.absent(),
                Value<String?> idTransaccionRed = const Value.absent(),
                Value<String?> eliminadoEn = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TransaccionesCompanion(
                id: id,
                idUsuario: idUsuario,
                pendienteSincronizar: pendienteSincronizar,
                actualizadoEn: actualizadoEn,
                tipo: tipo,
                monto: monto,
                moneda: moneda,
                descripcion: descripcion,
                fecha: fecha,
                estado: estado,
                idCuentaOrigen: idCuentaOrigen,
                idCuentaDestino: idCuentaDestino,
                idTarjeta: idTarjeta,
                idCategoria: idCategoria,
                creadoEn: creadoEn,
                detallesJson: detallesJson,
                colaboradoresJson: colaboradoresJson,
                esCompraCuotas: esCompraCuotas,
                configCuotasJson: configCuotasJson,
                idDeudaAsociada: idDeudaAsociada,
                comprobanteUrl: comprobanteUrl,
                pendienteSubidaImagen: pendienteSubidaImagen,
                ubicacion: ubicacion,
                etiquetas: etiquetas,
                tipoCambioAplicado: tipoCambioAplicado,
                feeTransferencia: feeTransferencia,
                conciliada: conciliada,
                idTransaccionRed: idTransaccionRed,
                eliminadoEn: eliminadoEn,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> idUsuario = const Value.absent(),
                Value<int?> pendienteSincronizar = const Value.absent(),
                Value<String?> actualizadoEn = const Value.absent(),
                required int tipo,
                required double monto,
                required String moneda,
                required String descripcion,
                required String fecha,
                required int estado,
                Value<String?> idCuentaOrigen = const Value.absent(),
                Value<String?> idCuentaDestino = const Value.absent(),
                Value<String?> idTarjeta = const Value.absent(),
                Value<String?> idCategoria = const Value.absent(),
                Value<String?> creadoEn = const Value.absent(),
                Value<String?> detallesJson = const Value.absent(),
                Value<String?> colaboradoresJson = const Value.absent(),
                Value<bool> esCompraCuotas = const Value.absent(),
                Value<String?> configCuotasJson = const Value.absent(),
                Value<String?> idDeudaAsociada = const Value.absent(),
                Value<String?> comprobanteUrl = const Value.absent(),
                Value<bool> pendienteSubidaImagen = const Value.absent(),
                Value<String?> ubicacion = const Value.absent(),
                Value<String?> etiquetas = const Value.absent(),
                Value<double?> tipoCambioAplicado = const Value.absent(),
                Value<double?> feeTransferencia = const Value.absent(),
                Value<bool> conciliada = const Value.absent(),
                Value<String?> idTransaccionRed = const Value.absent(),
                Value<String?> eliminadoEn = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TransaccionesCompanion.insert(
                id: id,
                idUsuario: idUsuario,
                pendienteSincronizar: pendienteSincronizar,
                actualizadoEn: actualizadoEn,
                tipo: tipo,
                monto: monto,
                moneda: moneda,
                descripcion: descripcion,
                fecha: fecha,
                estado: estado,
                idCuentaOrigen: idCuentaOrigen,
                idCuentaDestino: idCuentaDestino,
                idTarjeta: idTarjeta,
                idCategoria: idCategoria,
                creadoEn: creadoEn,
                detallesJson: detallesJson,
                colaboradoresJson: colaboradoresJson,
                esCompraCuotas: esCompraCuotas,
                configCuotasJson: configCuotasJson,
                idDeudaAsociada: idDeudaAsociada,
                comprobanteUrl: comprobanteUrl,
                pendienteSubidaImagen: pendienteSubidaImagen,
                ubicacion: ubicacion,
                etiquetas: etiquetas,
                tipoCambioAplicado: tipoCambioAplicado,
                feeTransferencia: feeTransferencia,
                conciliada: conciliada,
                idTransaccionRed: idTransaccionRed,
                eliminadoEn: eliminadoEn,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TransaccionesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TransaccionesTable,
      Transaccione,
      $$TransaccionesTableFilterComposer,
      $$TransaccionesTableOrderingComposer,
      $$TransaccionesTableAnnotationComposer,
      $$TransaccionesTableCreateCompanionBuilder,
      $$TransaccionesTableUpdateCompanionBuilder,
      (
        Transaccione,
        BaseReferences<_$AppDatabase, $TransaccionesTable, Transaccione>,
      ),
      Transaccione,
      PrefetchHooks Function()
    >;
typedef $$PrestamosTableCreateCompanionBuilder =
    PrestamosCompanion Function({
      required String id,
      Value<String?> idUsuario,
      Value<int?> pendienteSincronizar,
      Value<String?> actualizadoEn,
      required bool dado,
      Value<String?> idUsuarioContraparte,
      required String nombrePersona,
      required String descripcion,
      required double montoOriginal,
      required double saldoPendiente,
      Value<double?> interesesAcumulados,
      required String moneda,
      required String fechaPrestamo,
      Value<String?> fechaVencimientoEsperada,
      Value<double?> tasaInteres,
      Value<int?> tipoTasa,
      required String creadoEn,
      Value<String?> idTransaccionOrigen,
      required int estado,
      Value<String?> eliminadoEn,
      Value<int> rowid,
    });
typedef $$PrestamosTableUpdateCompanionBuilder =
    PrestamosCompanion Function({
      Value<String> id,
      Value<String?> idUsuario,
      Value<int?> pendienteSincronizar,
      Value<String?> actualizadoEn,
      Value<bool> dado,
      Value<String?> idUsuarioContraparte,
      Value<String> nombrePersona,
      Value<String> descripcion,
      Value<double> montoOriginal,
      Value<double> saldoPendiente,
      Value<double?> interesesAcumulados,
      Value<String> moneda,
      Value<String> fechaPrestamo,
      Value<String?> fechaVencimientoEsperada,
      Value<double?> tasaInteres,
      Value<int?> tipoTasa,
      Value<String> creadoEn,
      Value<String?> idTransaccionOrigen,
      Value<int> estado,
      Value<String?> eliminadoEn,
      Value<int> rowid,
    });

class $$PrestamosTableFilterComposer
    extends Composer<_$AppDatabase, $PrestamosTable> {
  $$PrestamosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idUsuario => $composableBuilder(
    column: $table.idUsuario,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pendienteSincronizar => $composableBuilder(
    column: $table.pendienteSincronizar,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get dado => $composableBuilder(
    column: $table.dado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idUsuarioContraparte => $composableBuilder(
    column: $table.idUsuarioContraparte,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombrePersona => $composableBuilder(
    column: $table.nombrePersona,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get descripcion => $composableBuilder(
    column: $table.descripcion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get montoOriginal => $composableBuilder(
    column: $table.montoOriginal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get saldoPendiente => $composableBuilder(
    column: $table.saldoPendiente,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get interesesAcumulados => $composableBuilder(
    column: $table.interesesAcumulados,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get moneda => $composableBuilder(
    column: $table.moneda,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fechaPrestamo => $composableBuilder(
    column: $table.fechaPrestamo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fechaVencimientoEsperada => $composableBuilder(
    column: $table.fechaVencimientoEsperada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get tasaInteres => $composableBuilder(
    column: $table.tasaInteres,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get tipoTasa => $composableBuilder(
    column: $table.tipoTasa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idTransaccionOrigen => $composableBuilder(
    column: $table.idTransaccionOrigen,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get eliminadoEn => $composableBuilder(
    column: $table.eliminadoEn,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PrestamosTableOrderingComposer
    extends Composer<_$AppDatabase, $PrestamosTable> {
  $$PrestamosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idUsuario => $composableBuilder(
    column: $table.idUsuario,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pendienteSincronizar => $composableBuilder(
    column: $table.pendienteSincronizar,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get dado => $composableBuilder(
    column: $table.dado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idUsuarioContraparte => $composableBuilder(
    column: $table.idUsuarioContraparte,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombrePersona => $composableBuilder(
    column: $table.nombrePersona,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get descripcion => $composableBuilder(
    column: $table.descripcion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get montoOriginal => $composableBuilder(
    column: $table.montoOriginal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get saldoPendiente => $composableBuilder(
    column: $table.saldoPendiente,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get interesesAcumulados => $composableBuilder(
    column: $table.interesesAcumulados,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get moneda => $composableBuilder(
    column: $table.moneda,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fechaPrestamo => $composableBuilder(
    column: $table.fechaPrestamo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fechaVencimientoEsperada => $composableBuilder(
    column: $table.fechaVencimientoEsperada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get tasaInteres => $composableBuilder(
    column: $table.tasaInteres,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get tipoTasa => $composableBuilder(
    column: $table.tipoTasa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idTransaccionOrigen => $composableBuilder(
    column: $table.idTransaccionOrigen,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get eliminadoEn => $composableBuilder(
    column: $table.eliminadoEn,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PrestamosTableAnnotationComposer
    extends Composer<_$AppDatabase, $PrestamosTable> {
  $$PrestamosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get idUsuario =>
      $composableBuilder(column: $table.idUsuario, builder: (column) => column);

  GeneratedColumn<int> get pendienteSincronizar => $composableBuilder(
    column: $table.pendienteSincronizar,
    builder: (column) => column,
  );

  GeneratedColumn<String> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get dado =>
      $composableBuilder(column: $table.dado, builder: (column) => column);

  GeneratedColumn<String> get idUsuarioContraparte => $composableBuilder(
    column: $table.idUsuarioContraparte,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nombrePersona => $composableBuilder(
    column: $table.nombrePersona,
    builder: (column) => column,
  );

  GeneratedColumn<String> get descripcion => $composableBuilder(
    column: $table.descripcion,
    builder: (column) => column,
  );

  GeneratedColumn<double> get montoOriginal => $composableBuilder(
    column: $table.montoOriginal,
    builder: (column) => column,
  );

  GeneratedColumn<double> get saldoPendiente => $composableBuilder(
    column: $table.saldoPendiente,
    builder: (column) => column,
  );

  GeneratedColumn<double> get interesesAcumulados => $composableBuilder(
    column: $table.interesesAcumulados,
    builder: (column) => column,
  );

  GeneratedColumn<String> get moneda =>
      $composableBuilder(column: $table.moneda, builder: (column) => column);

  GeneratedColumn<String> get fechaPrestamo => $composableBuilder(
    column: $table.fechaPrestamo,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fechaVencimientoEsperada => $composableBuilder(
    column: $table.fechaVencimientoEsperada,
    builder: (column) => column,
  );

  GeneratedColumn<double> get tasaInteres => $composableBuilder(
    column: $table.tasaInteres,
    builder: (column) => column,
  );

  GeneratedColumn<int> get tipoTasa =>
      $composableBuilder(column: $table.tipoTasa, builder: (column) => column);

  GeneratedColumn<String> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  GeneratedColumn<String> get idTransaccionOrigen => $composableBuilder(
    column: $table.idTransaccionOrigen,
    builder: (column) => column,
  );

  GeneratedColumn<int> get estado =>
      $composableBuilder(column: $table.estado, builder: (column) => column);

  GeneratedColumn<String> get eliminadoEn => $composableBuilder(
    column: $table.eliminadoEn,
    builder: (column) => column,
  );
}

class $$PrestamosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PrestamosTable,
          Prestamo,
          $$PrestamosTableFilterComposer,
          $$PrestamosTableOrderingComposer,
          $$PrestamosTableAnnotationComposer,
          $$PrestamosTableCreateCompanionBuilder,
          $$PrestamosTableUpdateCompanionBuilder,
          (Prestamo, BaseReferences<_$AppDatabase, $PrestamosTable, Prestamo>),
          Prestamo,
          PrefetchHooks Function()
        > {
  $$PrestamosTableTableManager(_$AppDatabase db, $PrestamosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PrestamosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PrestamosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PrestamosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> idUsuario = const Value.absent(),
                Value<int?> pendienteSincronizar = const Value.absent(),
                Value<String?> actualizadoEn = const Value.absent(),
                Value<bool> dado = const Value.absent(),
                Value<String?> idUsuarioContraparte = const Value.absent(),
                Value<String> nombrePersona = const Value.absent(),
                Value<String> descripcion = const Value.absent(),
                Value<double> montoOriginal = const Value.absent(),
                Value<double> saldoPendiente = const Value.absent(),
                Value<double?> interesesAcumulados = const Value.absent(),
                Value<String> moneda = const Value.absent(),
                Value<String> fechaPrestamo = const Value.absent(),
                Value<String?> fechaVencimientoEsperada = const Value.absent(),
                Value<double?> tasaInteres = const Value.absent(),
                Value<int?> tipoTasa = const Value.absent(),
                Value<String> creadoEn = const Value.absent(),
                Value<String?> idTransaccionOrigen = const Value.absent(),
                Value<int> estado = const Value.absent(),
                Value<String?> eliminadoEn = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PrestamosCompanion(
                id: id,
                idUsuario: idUsuario,
                pendienteSincronizar: pendienteSincronizar,
                actualizadoEn: actualizadoEn,
                dado: dado,
                idUsuarioContraparte: idUsuarioContraparte,
                nombrePersona: nombrePersona,
                descripcion: descripcion,
                montoOriginal: montoOriginal,
                saldoPendiente: saldoPendiente,
                interesesAcumulados: interesesAcumulados,
                moneda: moneda,
                fechaPrestamo: fechaPrestamo,
                fechaVencimientoEsperada: fechaVencimientoEsperada,
                tasaInteres: tasaInteres,
                tipoTasa: tipoTasa,
                creadoEn: creadoEn,
                idTransaccionOrigen: idTransaccionOrigen,
                estado: estado,
                eliminadoEn: eliminadoEn,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> idUsuario = const Value.absent(),
                Value<int?> pendienteSincronizar = const Value.absent(),
                Value<String?> actualizadoEn = const Value.absent(),
                required bool dado,
                Value<String?> idUsuarioContraparte = const Value.absent(),
                required String nombrePersona,
                required String descripcion,
                required double montoOriginal,
                required double saldoPendiente,
                Value<double?> interesesAcumulados = const Value.absent(),
                required String moneda,
                required String fechaPrestamo,
                Value<String?> fechaVencimientoEsperada = const Value.absent(),
                Value<double?> tasaInteres = const Value.absent(),
                Value<int?> tipoTasa = const Value.absent(),
                required String creadoEn,
                Value<String?> idTransaccionOrigen = const Value.absent(),
                required int estado,
                Value<String?> eliminadoEn = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PrestamosCompanion.insert(
                id: id,
                idUsuario: idUsuario,
                pendienteSincronizar: pendienteSincronizar,
                actualizadoEn: actualizadoEn,
                dado: dado,
                idUsuarioContraparte: idUsuarioContraparte,
                nombrePersona: nombrePersona,
                descripcion: descripcion,
                montoOriginal: montoOriginal,
                saldoPendiente: saldoPendiente,
                interesesAcumulados: interesesAcumulados,
                moneda: moneda,
                fechaPrestamo: fechaPrestamo,
                fechaVencimientoEsperada: fechaVencimientoEsperada,
                tasaInteres: tasaInteres,
                tipoTasa: tipoTasa,
                creadoEn: creadoEn,
                idTransaccionOrigen: idTransaccionOrigen,
                estado: estado,
                eliminadoEn: eliminadoEn,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PrestamosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PrestamosTable,
      Prestamo,
      $$PrestamosTableFilterComposer,
      $$PrestamosTableOrderingComposer,
      $$PrestamosTableAnnotationComposer,
      $$PrestamosTableCreateCompanionBuilder,
      $$PrestamosTableUpdateCompanionBuilder,
      (Prestamo, BaseReferences<_$AppDatabase, $PrestamosTable, Prestamo>),
      Prestamo,
      PrefetchHooks Function()
    >;
typedef $$RecurrentesTableCreateCompanionBuilder =
    RecurrentesCompanion Function({
      required String id,
      Value<String?> idUsuario,
      Value<int?> pendienteSincronizar,
      Value<String?> actualizadoEn,
      required String nombre,
      required int tipo,
      required double montoEstimado,
      Value<double?> montoUltimoRecibo,
      required String moneda,
      required int frecuenciaTipo,
      Value<int?> frecuenciaIntervalo,
      Value<int?> diaCobroEstimado,
      required String fechaInicio,
      Value<String?> fechaFin,
      required String fechaProximoPago,
      required int estado,
      required String idCategoria,
      Value<String?> idCuentaCargoAuto,
      Value<int?> diasAvisoPrevio,
      required String icono,
      Value<bool> esAutomatico,
      Value<bool> activo,
      required String creadoEn,
      Value<String?> eliminadoEn,
      Value<int> rowid,
    });
typedef $$RecurrentesTableUpdateCompanionBuilder =
    RecurrentesCompanion Function({
      Value<String> id,
      Value<String?> idUsuario,
      Value<int?> pendienteSincronizar,
      Value<String?> actualizadoEn,
      Value<String> nombre,
      Value<int> tipo,
      Value<double> montoEstimado,
      Value<double?> montoUltimoRecibo,
      Value<String> moneda,
      Value<int> frecuenciaTipo,
      Value<int?> frecuenciaIntervalo,
      Value<int?> diaCobroEstimado,
      Value<String> fechaInicio,
      Value<String?> fechaFin,
      Value<String> fechaProximoPago,
      Value<int> estado,
      Value<String> idCategoria,
      Value<String?> idCuentaCargoAuto,
      Value<int?> diasAvisoPrevio,
      Value<String> icono,
      Value<bool> esAutomatico,
      Value<bool> activo,
      Value<String> creadoEn,
      Value<String?> eliminadoEn,
      Value<int> rowid,
    });

class $$RecurrentesTableFilterComposer
    extends Composer<_$AppDatabase, $RecurrentesTable> {
  $$RecurrentesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idUsuario => $composableBuilder(
    column: $table.idUsuario,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pendienteSincronizar => $composableBuilder(
    column: $table.pendienteSincronizar,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get montoEstimado => $composableBuilder(
    column: $table.montoEstimado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get montoUltimoRecibo => $composableBuilder(
    column: $table.montoUltimoRecibo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get moneda => $composableBuilder(
    column: $table.moneda,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get frecuenciaTipo => $composableBuilder(
    column: $table.frecuenciaTipo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get frecuenciaIntervalo => $composableBuilder(
    column: $table.frecuenciaIntervalo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get diaCobroEstimado => $composableBuilder(
    column: $table.diaCobroEstimado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fechaInicio => $composableBuilder(
    column: $table.fechaInicio,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fechaFin => $composableBuilder(
    column: $table.fechaFin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fechaProximoPago => $composableBuilder(
    column: $table.fechaProximoPago,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idCategoria => $composableBuilder(
    column: $table.idCategoria,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idCuentaCargoAuto => $composableBuilder(
    column: $table.idCuentaCargoAuto,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get diasAvisoPrevio => $composableBuilder(
    column: $table.diasAvisoPrevio,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get icono => $composableBuilder(
    column: $table.icono,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get esAutomatico => $composableBuilder(
    column: $table.esAutomatico,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get activo => $composableBuilder(
    column: $table.activo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get eliminadoEn => $composableBuilder(
    column: $table.eliminadoEn,
    builder: (column) => ColumnFilters(column),
  );
}

class $$RecurrentesTableOrderingComposer
    extends Composer<_$AppDatabase, $RecurrentesTable> {
  $$RecurrentesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idUsuario => $composableBuilder(
    column: $table.idUsuario,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pendienteSincronizar => $composableBuilder(
    column: $table.pendienteSincronizar,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get montoEstimado => $composableBuilder(
    column: $table.montoEstimado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get montoUltimoRecibo => $composableBuilder(
    column: $table.montoUltimoRecibo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get moneda => $composableBuilder(
    column: $table.moneda,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get frecuenciaTipo => $composableBuilder(
    column: $table.frecuenciaTipo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get frecuenciaIntervalo => $composableBuilder(
    column: $table.frecuenciaIntervalo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get diaCobroEstimado => $composableBuilder(
    column: $table.diaCobroEstimado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fechaInicio => $composableBuilder(
    column: $table.fechaInicio,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fechaFin => $composableBuilder(
    column: $table.fechaFin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fechaProximoPago => $composableBuilder(
    column: $table.fechaProximoPago,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idCategoria => $composableBuilder(
    column: $table.idCategoria,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idCuentaCargoAuto => $composableBuilder(
    column: $table.idCuentaCargoAuto,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get diasAvisoPrevio => $composableBuilder(
    column: $table.diasAvisoPrevio,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get icono => $composableBuilder(
    column: $table.icono,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get esAutomatico => $composableBuilder(
    column: $table.esAutomatico,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get activo => $composableBuilder(
    column: $table.activo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get eliminadoEn => $composableBuilder(
    column: $table.eliminadoEn,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RecurrentesTableAnnotationComposer
    extends Composer<_$AppDatabase, $RecurrentesTable> {
  $$RecurrentesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get idUsuario =>
      $composableBuilder(column: $table.idUsuario, builder: (column) => column);

  GeneratedColumn<int> get pendienteSincronizar => $composableBuilder(
    column: $table.pendienteSincronizar,
    builder: (column) => column,
  );

  GeneratedColumn<String> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumn<int> get tipo =>
      $composableBuilder(column: $table.tipo, builder: (column) => column);

  GeneratedColumn<double> get montoEstimado => $composableBuilder(
    column: $table.montoEstimado,
    builder: (column) => column,
  );

  GeneratedColumn<double> get montoUltimoRecibo => $composableBuilder(
    column: $table.montoUltimoRecibo,
    builder: (column) => column,
  );

  GeneratedColumn<String> get moneda =>
      $composableBuilder(column: $table.moneda, builder: (column) => column);

  GeneratedColumn<int> get frecuenciaTipo => $composableBuilder(
    column: $table.frecuenciaTipo,
    builder: (column) => column,
  );

  GeneratedColumn<int> get frecuenciaIntervalo => $composableBuilder(
    column: $table.frecuenciaIntervalo,
    builder: (column) => column,
  );

  GeneratedColumn<int> get diaCobroEstimado => $composableBuilder(
    column: $table.diaCobroEstimado,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fechaInicio => $composableBuilder(
    column: $table.fechaInicio,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fechaFin =>
      $composableBuilder(column: $table.fechaFin, builder: (column) => column);

  GeneratedColumn<String> get fechaProximoPago => $composableBuilder(
    column: $table.fechaProximoPago,
    builder: (column) => column,
  );

  GeneratedColumn<int> get estado =>
      $composableBuilder(column: $table.estado, builder: (column) => column);

  GeneratedColumn<String> get idCategoria => $composableBuilder(
    column: $table.idCategoria,
    builder: (column) => column,
  );

  GeneratedColumn<String> get idCuentaCargoAuto => $composableBuilder(
    column: $table.idCuentaCargoAuto,
    builder: (column) => column,
  );

  GeneratedColumn<int> get diasAvisoPrevio => $composableBuilder(
    column: $table.diasAvisoPrevio,
    builder: (column) => column,
  );

  GeneratedColumn<String> get icono =>
      $composableBuilder(column: $table.icono, builder: (column) => column);

  GeneratedColumn<bool> get esAutomatico => $composableBuilder(
    column: $table.esAutomatico,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get activo =>
      $composableBuilder(column: $table.activo, builder: (column) => column);

  GeneratedColumn<String> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  GeneratedColumn<String> get eliminadoEn => $composableBuilder(
    column: $table.eliminadoEn,
    builder: (column) => column,
  );
}

class $$RecurrentesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RecurrentesTable,
          Recurrente,
          $$RecurrentesTableFilterComposer,
          $$RecurrentesTableOrderingComposer,
          $$RecurrentesTableAnnotationComposer,
          $$RecurrentesTableCreateCompanionBuilder,
          $$RecurrentesTableUpdateCompanionBuilder,
          (
            Recurrente,
            BaseReferences<_$AppDatabase, $RecurrentesTable, Recurrente>,
          ),
          Recurrente,
          PrefetchHooks Function()
        > {
  $$RecurrentesTableTableManager(_$AppDatabase db, $RecurrentesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RecurrentesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RecurrentesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RecurrentesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> idUsuario = const Value.absent(),
                Value<int?> pendienteSincronizar = const Value.absent(),
                Value<String?> actualizadoEn = const Value.absent(),
                Value<String> nombre = const Value.absent(),
                Value<int> tipo = const Value.absent(),
                Value<double> montoEstimado = const Value.absent(),
                Value<double?> montoUltimoRecibo = const Value.absent(),
                Value<String> moneda = const Value.absent(),
                Value<int> frecuenciaTipo = const Value.absent(),
                Value<int?> frecuenciaIntervalo = const Value.absent(),
                Value<int?> diaCobroEstimado = const Value.absent(),
                Value<String> fechaInicio = const Value.absent(),
                Value<String?> fechaFin = const Value.absent(),
                Value<String> fechaProximoPago = const Value.absent(),
                Value<int> estado = const Value.absent(),
                Value<String> idCategoria = const Value.absent(),
                Value<String?> idCuentaCargoAuto = const Value.absent(),
                Value<int?> diasAvisoPrevio = const Value.absent(),
                Value<String> icono = const Value.absent(),
                Value<bool> esAutomatico = const Value.absent(),
                Value<bool> activo = const Value.absent(),
                Value<String> creadoEn = const Value.absent(),
                Value<String?> eliminadoEn = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RecurrentesCompanion(
                id: id,
                idUsuario: idUsuario,
                pendienteSincronizar: pendienteSincronizar,
                actualizadoEn: actualizadoEn,
                nombre: nombre,
                tipo: tipo,
                montoEstimado: montoEstimado,
                montoUltimoRecibo: montoUltimoRecibo,
                moneda: moneda,
                frecuenciaTipo: frecuenciaTipo,
                frecuenciaIntervalo: frecuenciaIntervalo,
                diaCobroEstimado: diaCobroEstimado,
                fechaInicio: fechaInicio,
                fechaFin: fechaFin,
                fechaProximoPago: fechaProximoPago,
                estado: estado,
                idCategoria: idCategoria,
                idCuentaCargoAuto: idCuentaCargoAuto,
                diasAvisoPrevio: diasAvisoPrevio,
                icono: icono,
                esAutomatico: esAutomatico,
                activo: activo,
                creadoEn: creadoEn,
                eliminadoEn: eliminadoEn,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> idUsuario = const Value.absent(),
                Value<int?> pendienteSincronizar = const Value.absent(),
                Value<String?> actualizadoEn = const Value.absent(),
                required String nombre,
                required int tipo,
                required double montoEstimado,
                Value<double?> montoUltimoRecibo = const Value.absent(),
                required String moneda,
                required int frecuenciaTipo,
                Value<int?> frecuenciaIntervalo = const Value.absent(),
                Value<int?> diaCobroEstimado = const Value.absent(),
                required String fechaInicio,
                Value<String?> fechaFin = const Value.absent(),
                required String fechaProximoPago,
                required int estado,
                required String idCategoria,
                Value<String?> idCuentaCargoAuto = const Value.absent(),
                Value<int?> diasAvisoPrevio = const Value.absent(),
                required String icono,
                Value<bool> esAutomatico = const Value.absent(),
                Value<bool> activo = const Value.absent(),
                required String creadoEn,
                Value<String?> eliminadoEn = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RecurrentesCompanion.insert(
                id: id,
                idUsuario: idUsuario,
                pendienteSincronizar: pendienteSincronizar,
                actualizadoEn: actualizadoEn,
                nombre: nombre,
                tipo: tipo,
                montoEstimado: montoEstimado,
                montoUltimoRecibo: montoUltimoRecibo,
                moneda: moneda,
                frecuenciaTipo: frecuenciaTipo,
                frecuenciaIntervalo: frecuenciaIntervalo,
                diaCobroEstimado: diaCobroEstimado,
                fechaInicio: fechaInicio,
                fechaFin: fechaFin,
                fechaProximoPago: fechaProximoPago,
                estado: estado,
                idCategoria: idCategoria,
                idCuentaCargoAuto: idCuentaCargoAuto,
                diasAvisoPrevio: diasAvisoPrevio,
                icono: icono,
                esAutomatico: esAutomatico,
                activo: activo,
                creadoEn: creadoEn,
                eliminadoEn: eliminadoEn,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$RecurrentesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RecurrentesTable,
      Recurrente,
      $$RecurrentesTableFilterComposer,
      $$RecurrentesTableOrderingComposer,
      $$RecurrentesTableAnnotationComposer,
      $$RecurrentesTableCreateCompanionBuilder,
      $$RecurrentesTableUpdateCompanionBuilder,
      (
        Recurrente,
        BaseReferences<_$AppDatabase, $RecurrentesTable, Recurrente>,
      ),
      Recurrente,
      PrefetchHooks Function()
    >;
typedef $$MetasTableCreateCompanionBuilder =
    MetasCompanion Function({
      required String id,
      Value<String?> idUsuario,
      Value<int?> pendienteSincronizar,
      Value<String?> actualizadoEn,
      required String nombre,
      required double montoObjetivo,
      required double montoActual,
      required String moneda,
      required String fechaLimite,
      required String icono,
      required String creadoEn,
      Value<String?> eliminadoEn,
      Value<int> rowid,
    });
typedef $$MetasTableUpdateCompanionBuilder =
    MetasCompanion Function({
      Value<String> id,
      Value<String?> idUsuario,
      Value<int?> pendienteSincronizar,
      Value<String?> actualizadoEn,
      Value<String> nombre,
      Value<double> montoObjetivo,
      Value<double> montoActual,
      Value<String> moneda,
      Value<String> fechaLimite,
      Value<String> icono,
      Value<String> creadoEn,
      Value<String?> eliminadoEn,
      Value<int> rowid,
    });

class $$MetasTableFilterComposer extends Composer<_$AppDatabase, $MetasTable> {
  $$MetasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idUsuario => $composableBuilder(
    column: $table.idUsuario,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pendienteSincronizar => $composableBuilder(
    column: $table.pendienteSincronizar,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get montoObjetivo => $composableBuilder(
    column: $table.montoObjetivo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get montoActual => $composableBuilder(
    column: $table.montoActual,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get moneda => $composableBuilder(
    column: $table.moneda,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fechaLimite => $composableBuilder(
    column: $table.fechaLimite,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get icono => $composableBuilder(
    column: $table.icono,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get eliminadoEn => $composableBuilder(
    column: $table.eliminadoEn,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MetasTableOrderingComposer
    extends Composer<_$AppDatabase, $MetasTable> {
  $$MetasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idUsuario => $composableBuilder(
    column: $table.idUsuario,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pendienteSincronizar => $composableBuilder(
    column: $table.pendienteSincronizar,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get montoObjetivo => $composableBuilder(
    column: $table.montoObjetivo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get montoActual => $composableBuilder(
    column: $table.montoActual,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get moneda => $composableBuilder(
    column: $table.moneda,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fechaLimite => $composableBuilder(
    column: $table.fechaLimite,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get icono => $composableBuilder(
    column: $table.icono,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get eliminadoEn => $composableBuilder(
    column: $table.eliminadoEn,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MetasTableAnnotationComposer
    extends Composer<_$AppDatabase, $MetasTable> {
  $$MetasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get idUsuario =>
      $composableBuilder(column: $table.idUsuario, builder: (column) => column);

  GeneratedColumn<int> get pendienteSincronizar => $composableBuilder(
    column: $table.pendienteSincronizar,
    builder: (column) => column,
  );

  GeneratedColumn<String> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumn<double> get montoObjetivo => $composableBuilder(
    column: $table.montoObjetivo,
    builder: (column) => column,
  );

  GeneratedColumn<double> get montoActual => $composableBuilder(
    column: $table.montoActual,
    builder: (column) => column,
  );

  GeneratedColumn<String> get moneda =>
      $composableBuilder(column: $table.moneda, builder: (column) => column);

  GeneratedColumn<String> get fechaLimite => $composableBuilder(
    column: $table.fechaLimite,
    builder: (column) => column,
  );

  GeneratedColumn<String> get icono =>
      $composableBuilder(column: $table.icono, builder: (column) => column);

  GeneratedColumn<String> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  GeneratedColumn<String> get eliminadoEn => $composableBuilder(
    column: $table.eliminadoEn,
    builder: (column) => column,
  );
}

class $$MetasTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MetasTable,
          Meta,
          $$MetasTableFilterComposer,
          $$MetasTableOrderingComposer,
          $$MetasTableAnnotationComposer,
          $$MetasTableCreateCompanionBuilder,
          $$MetasTableUpdateCompanionBuilder,
          (Meta, BaseReferences<_$AppDatabase, $MetasTable, Meta>),
          Meta,
          PrefetchHooks Function()
        > {
  $$MetasTableTableManager(_$AppDatabase db, $MetasTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MetasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MetasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MetasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> idUsuario = const Value.absent(),
                Value<int?> pendienteSincronizar = const Value.absent(),
                Value<String?> actualizadoEn = const Value.absent(),
                Value<String> nombre = const Value.absent(),
                Value<double> montoObjetivo = const Value.absent(),
                Value<double> montoActual = const Value.absent(),
                Value<String> moneda = const Value.absent(),
                Value<String> fechaLimite = const Value.absent(),
                Value<String> icono = const Value.absent(),
                Value<String> creadoEn = const Value.absent(),
                Value<String?> eliminadoEn = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MetasCompanion(
                id: id,
                idUsuario: idUsuario,
                pendienteSincronizar: pendienteSincronizar,
                actualizadoEn: actualizadoEn,
                nombre: nombre,
                montoObjetivo: montoObjetivo,
                montoActual: montoActual,
                moneda: moneda,
                fechaLimite: fechaLimite,
                icono: icono,
                creadoEn: creadoEn,
                eliminadoEn: eliminadoEn,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> idUsuario = const Value.absent(),
                Value<int?> pendienteSincronizar = const Value.absent(),
                Value<String?> actualizadoEn = const Value.absent(),
                required String nombre,
                required double montoObjetivo,
                required double montoActual,
                required String moneda,
                required String fechaLimite,
                required String icono,
                required String creadoEn,
                Value<String?> eliminadoEn = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MetasCompanion.insert(
                id: id,
                idUsuario: idUsuario,
                pendienteSincronizar: pendienteSincronizar,
                actualizadoEn: actualizadoEn,
                nombre: nombre,
                montoObjetivo: montoObjetivo,
                montoActual: montoActual,
                moneda: moneda,
                fechaLimite: fechaLimite,
                icono: icono,
                creadoEn: creadoEn,
                eliminadoEn: eliminadoEn,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MetasTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MetasTable,
      Meta,
      $$MetasTableFilterComposer,
      $$MetasTableOrderingComposer,
      $$MetasTableAnnotationComposer,
      $$MetasTableCreateCompanionBuilder,
      $$MetasTableUpdateCompanionBuilder,
      (Meta, BaseReferences<_$AppDatabase, $MetasTable, Meta>),
      Meta,
      PrefetchHooks Function()
    >;
typedef $$CotizacionesTableCreateCompanionBuilder =
    CotizacionesCompanion Function({
      required String id,
      Value<String?> idUsuario,
      Value<int?> pendienteSincronizar,
      Value<String?> actualizadoEn,
      required String tipo,
      required double compra,
      required double venta,
      required String fuente,
      required String fecha,
      Value<int> rowid,
    });
typedef $$CotizacionesTableUpdateCompanionBuilder =
    CotizacionesCompanion Function({
      Value<String> id,
      Value<String?> idUsuario,
      Value<int?> pendienteSincronizar,
      Value<String?> actualizadoEn,
      Value<String> tipo,
      Value<double> compra,
      Value<double> venta,
      Value<String> fuente,
      Value<String> fecha,
      Value<int> rowid,
    });

class $$CotizacionesTableFilterComposer
    extends Composer<_$AppDatabase, $CotizacionesTable> {
  $$CotizacionesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idUsuario => $composableBuilder(
    column: $table.idUsuario,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pendienteSincronizar => $composableBuilder(
    column: $table.pendienteSincronizar,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get compra => $composableBuilder(
    column: $table.compra,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get venta => $composableBuilder(
    column: $table.venta,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fuente => $composableBuilder(
    column: $table.fuente,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fecha => $composableBuilder(
    column: $table.fecha,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CotizacionesTableOrderingComposer
    extends Composer<_$AppDatabase, $CotizacionesTable> {
  $$CotizacionesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idUsuario => $composableBuilder(
    column: $table.idUsuario,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pendienteSincronizar => $composableBuilder(
    column: $table.pendienteSincronizar,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get compra => $composableBuilder(
    column: $table.compra,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get venta => $composableBuilder(
    column: $table.venta,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fuente => $composableBuilder(
    column: $table.fuente,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fecha => $composableBuilder(
    column: $table.fecha,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CotizacionesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CotizacionesTable> {
  $$CotizacionesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get idUsuario =>
      $composableBuilder(column: $table.idUsuario, builder: (column) => column);

  GeneratedColumn<int> get pendienteSincronizar => $composableBuilder(
    column: $table.pendienteSincronizar,
    builder: (column) => column,
  );

  GeneratedColumn<String> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tipo =>
      $composableBuilder(column: $table.tipo, builder: (column) => column);

  GeneratedColumn<double> get compra =>
      $composableBuilder(column: $table.compra, builder: (column) => column);

  GeneratedColumn<double> get venta =>
      $composableBuilder(column: $table.venta, builder: (column) => column);

  GeneratedColumn<String> get fuente =>
      $composableBuilder(column: $table.fuente, builder: (column) => column);

  GeneratedColumn<String> get fecha =>
      $composableBuilder(column: $table.fecha, builder: (column) => column);
}

class $$CotizacionesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CotizacionesTable,
          Cotizacione,
          $$CotizacionesTableFilterComposer,
          $$CotizacionesTableOrderingComposer,
          $$CotizacionesTableAnnotationComposer,
          $$CotizacionesTableCreateCompanionBuilder,
          $$CotizacionesTableUpdateCompanionBuilder,
          (
            Cotizacione,
            BaseReferences<_$AppDatabase, $CotizacionesTable, Cotizacione>,
          ),
          Cotizacione,
          PrefetchHooks Function()
        > {
  $$CotizacionesTableTableManager(_$AppDatabase db, $CotizacionesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CotizacionesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CotizacionesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CotizacionesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> idUsuario = const Value.absent(),
                Value<int?> pendienteSincronizar = const Value.absent(),
                Value<String?> actualizadoEn = const Value.absent(),
                Value<String> tipo = const Value.absent(),
                Value<double> compra = const Value.absent(),
                Value<double> venta = const Value.absent(),
                Value<String> fuente = const Value.absent(),
                Value<String> fecha = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CotizacionesCompanion(
                id: id,
                idUsuario: idUsuario,
                pendienteSincronizar: pendienteSincronizar,
                actualizadoEn: actualizadoEn,
                tipo: tipo,
                compra: compra,
                venta: venta,
                fuente: fuente,
                fecha: fecha,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> idUsuario = const Value.absent(),
                Value<int?> pendienteSincronizar = const Value.absent(),
                Value<String?> actualizadoEn = const Value.absent(),
                required String tipo,
                required double compra,
                required double venta,
                required String fuente,
                required String fecha,
                Value<int> rowid = const Value.absent(),
              }) => CotizacionesCompanion.insert(
                id: id,
                idUsuario: idUsuario,
                pendienteSincronizar: pendienteSincronizar,
                actualizadoEn: actualizadoEn,
                tipo: tipo,
                compra: compra,
                venta: venta,
                fuente: fuente,
                fecha: fecha,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CotizacionesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CotizacionesTable,
      Cotizacione,
      $$CotizacionesTableFilterComposer,
      $$CotizacionesTableOrderingComposer,
      $$CotizacionesTableAnnotationComposer,
      $$CotizacionesTableCreateCompanionBuilder,
      $$CotizacionesTableUpdateCompanionBuilder,
      (
        Cotizacione,
        BaseReferences<_$AppDatabase, $CotizacionesTable, Cotizacione>,
      ),
      Cotizacione,
      PrefetchHooks Function()
    >;
typedef $$PresetsTableCreateCompanionBuilder =
    PresetsCompanion Function({
      required String id,
      Value<String?> idUsuario,
      Value<int?> pendienteSincronizar,
      Value<String?> actualizadoEn,
      required String nombre,
      required String icono,
      required String color,
      required int tipo,
      required String moneda,
      Value<double?> montoBase,
      Value<String?> descripcionBase,
      Value<String?> idCategoria,
      Value<String?> idCuentaOrigen,
      Value<String?> idCuentaDestino,
      Value<String?> idTarjeta,
      Value<int> rowid,
    });
typedef $$PresetsTableUpdateCompanionBuilder =
    PresetsCompanion Function({
      Value<String> id,
      Value<String?> idUsuario,
      Value<int?> pendienteSincronizar,
      Value<String?> actualizadoEn,
      Value<String> nombre,
      Value<String> icono,
      Value<String> color,
      Value<int> tipo,
      Value<String> moneda,
      Value<double?> montoBase,
      Value<String?> descripcionBase,
      Value<String?> idCategoria,
      Value<String?> idCuentaOrigen,
      Value<String?> idCuentaDestino,
      Value<String?> idTarjeta,
      Value<int> rowid,
    });

class $$PresetsTableFilterComposer
    extends Composer<_$AppDatabase, $PresetsTable> {
  $$PresetsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idUsuario => $composableBuilder(
    column: $table.idUsuario,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pendienteSincronizar => $composableBuilder(
    column: $table.pendienteSincronizar,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get icono => $composableBuilder(
    column: $table.icono,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get moneda => $composableBuilder(
    column: $table.moneda,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get montoBase => $composableBuilder(
    column: $table.montoBase,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get descripcionBase => $composableBuilder(
    column: $table.descripcionBase,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idCategoria => $composableBuilder(
    column: $table.idCategoria,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idCuentaOrigen => $composableBuilder(
    column: $table.idCuentaOrigen,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idCuentaDestino => $composableBuilder(
    column: $table.idCuentaDestino,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idTarjeta => $composableBuilder(
    column: $table.idTarjeta,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PresetsTableOrderingComposer
    extends Composer<_$AppDatabase, $PresetsTable> {
  $$PresetsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idUsuario => $composableBuilder(
    column: $table.idUsuario,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pendienteSincronizar => $composableBuilder(
    column: $table.pendienteSincronizar,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get icono => $composableBuilder(
    column: $table.icono,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get moneda => $composableBuilder(
    column: $table.moneda,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get montoBase => $composableBuilder(
    column: $table.montoBase,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get descripcionBase => $composableBuilder(
    column: $table.descripcionBase,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idCategoria => $composableBuilder(
    column: $table.idCategoria,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idCuentaOrigen => $composableBuilder(
    column: $table.idCuentaOrigen,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idCuentaDestino => $composableBuilder(
    column: $table.idCuentaDestino,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idTarjeta => $composableBuilder(
    column: $table.idTarjeta,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PresetsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PresetsTable> {
  $$PresetsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get idUsuario =>
      $composableBuilder(column: $table.idUsuario, builder: (column) => column);

  GeneratedColumn<int> get pendienteSincronizar => $composableBuilder(
    column: $table.pendienteSincronizar,
    builder: (column) => column,
  );

  GeneratedColumn<String> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumn<String> get icono =>
      $composableBuilder(column: $table.icono, builder: (column) => column);

  GeneratedColumn<String> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);

  GeneratedColumn<int> get tipo =>
      $composableBuilder(column: $table.tipo, builder: (column) => column);

  GeneratedColumn<String> get moneda =>
      $composableBuilder(column: $table.moneda, builder: (column) => column);

  GeneratedColumn<double> get montoBase =>
      $composableBuilder(column: $table.montoBase, builder: (column) => column);

  GeneratedColumn<String> get descripcionBase => $composableBuilder(
    column: $table.descripcionBase,
    builder: (column) => column,
  );

  GeneratedColumn<String> get idCategoria => $composableBuilder(
    column: $table.idCategoria,
    builder: (column) => column,
  );

  GeneratedColumn<String> get idCuentaOrigen => $composableBuilder(
    column: $table.idCuentaOrigen,
    builder: (column) => column,
  );

  GeneratedColumn<String> get idCuentaDestino => $composableBuilder(
    column: $table.idCuentaDestino,
    builder: (column) => column,
  );

  GeneratedColumn<String> get idTarjeta =>
      $composableBuilder(column: $table.idTarjeta, builder: (column) => column);
}

class $$PresetsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PresetsTable,
          Preset,
          $$PresetsTableFilterComposer,
          $$PresetsTableOrderingComposer,
          $$PresetsTableAnnotationComposer,
          $$PresetsTableCreateCompanionBuilder,
          $$PresetsTableUpdateCompanionBuilder,
          (Preset, BaseReferences<_$AppDatabase, $PresetsTable, Preset>),
          Preset,
          PrefetchHooks Function()
        > {
  $$PresetsTableTableManager(_$AppDatabase db, $PresetsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PresetsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PresetsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PresetsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> idUsuario = const Value.absent(),
                Value<int?> pendienteSincronizar = const Value.absent(),
                Value<String?> actualizadoEn = const Value.absent(),
                Value<String> nombre = const Value.absent(),
                Value<String> icono = const Value.absent(),
                Value<String> color = const Value.absent(),
                Value<int> tipo = const Value.absent(),
                Value<String> moneda = const Value.absent(),
                Value<double?> montoBase = const Value.absent(),
                Value<String?> descripcionBase = const Value.absent(),
                Value<String?> idCategoria = const Value.absent(),
                Value<String?> idCuentaOrigen = const Value.absent(),
                Value<String?> idCuentaDestino = const Value.absent(),
                Value<String?> idTarjeta = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PresetsCompanion(
                id: id,
                idUsuario: idUsuario,
                pendienteSincronizar: pendienteSincronizar,
                actualizadoEn: actualizadoEn,
                nombre: nombre,
                icono: icono,
                color: color,
                tipo: tipo,
                moneda: moneda,
                montoBase: montoBase,
                descripcionBase: descripcionBase,
                idCategoria: idCategoria,
                idCuentaOrigen: idCuentaOrigen,
                idCuentaDestino: idCuentaDestino,
                idTarjeta: idTarjeta,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> idUsuario = const Value.absent(),
                Value<int?> pendienteSincronizar = const Value.absent(),
                Value<String?> actualizadoEn = const Value.absent(),
                required String nombre,
                required String icono,
                required String color,
                required int tipo,
                required String moneda,
                Value<double?> montoBase = const Value.absent(),
                Value<String?> descripcionBase = const Value.absent(),
                Value<String?> idCategoria = const Value.absent(),
                Value<String?> idCuentaOrigen = const Value.absent(),
                Value<String?> idCuentaDestino = const Value.absent(),
                Value<String?> idTarjeta = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PresetsCompanion.insert(
                id: id,
                idUsuario: idUsuario,
                pendienteSincronizar: pendienteSincronizar,
                actualizadoEn: actualizadoEn,
                nombre: nombre,
                icono: icono,
                color: color,
                tipo: tipo,
                moneda: moneda,
                montoBase: montoBase,
                descripcionBase: descripcionBase,
                idCategoria: idCategoria,
                idCuentaOrigen: idCuentaOrigen,
                idCuentaDestino: idCuentaDestino,
                idTarjeta: idTarjeta,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PresetsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PresetsTable,
      Preset,
      $$PresetsTableFilterComposer,
      $$PresetsTableOrderingComposer,
      $$PresetsTableAnnotationComposer,
      $$PresetsTableCreateCompanionBuilder,
      $$PresetsTableUpdateCompanionBuilder,
      (Preset, BaseReferences<_$AppDatabase, $PresetsTable, Preset>),
      Preset,
      PrefetchHooks Function()
    >;
typedef $$SyncMetadataTableCreateCompanionBuilder =
    SyncMetadataCompanion Function({
      required String id,
      required String valor,
      Value<int> rowid,
    });
typedef $$SyncMetadataTableUpdateCompanionBuilder =
    SyncMetadataCompanion Function({
      Value<String> id,
      Value<String> valor,
      Value<int> rowid,
    });

class $$SyncMetadataTableFilterComposer
    extends Composer<_$AppDatabase, $SyncMetadataTable> {
  $$SyncMetadataTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get valor => $composableBuilder(
    column: $table.valor,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SyncMetadataTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncMetadataTable> {
  $$SyncMetadataTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get valor => $composableBuilder(
    column: $table.valor,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SyncMetadataTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncMetadataTable> {
  $$SyncMetadataTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get valor =>
      $composableBuilder(column: $table.valor, builder: (column) => column);
}

class $$SyncMetadataTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SyncMetadataTable,
          SyncMetadataData,
          $$SyncMetadataTableFilterComposer,
          $$SyncMetadataTableOrderingComposer,
          $$SyncMetadataTableAnnotationComposer,
          $$SyncMetadataTableCreateCompanionBuilder,
          $$SyncMetadataTableUpdateCompanionBuilder,
          (
            SyncMetadataData,
            BaseReferences<_$AppDatabase, $SyncMetadataTable, SyncMetadataData>,
          ),
          SyncMetadataData,
          PrefetchHooks Function()
        > {
  $$SyncMetadataTableTableManager(_$AppDatabase db, $SyncMetadataTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncMetadataTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncMetadataTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncMetadataTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> valor = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SyncMetadataCompanion(id: id, valor: valor, rowid: rowid),
          createCompanionCallback:
              ({
                required String id,
                required String valor,
                Value<int> rowid = const Value.absent(),
              }) => SyncMetadataCompanion.insert(
                id: id,
                valor: valor,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SyncMetadataTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SyncMetadataTable,
      SyncMetadataData,
      $$SyncMetadataTableFilterComposer,
      $$SyncMetadataTableOrderingComposer,
      $$SyncMetadataTableAnnotationComposer,
      $$SyncMetadataTableCreateCompanionBuilder,
      $$SyncMetadataTableUpdateCompanionBuilder,
      (
        SyncMetadataData,
        BaseReferences<_$AppDatabase, $SyncMetadataTable, SyncMetadataData>,
      ),
      SyncMetadataData,
      PrefetchHooks Function()
    >;
typedef $$CatalogoCategoriasTableCreateCompanionBuilder =
    CatalogoCategoriasCompanion Function({
      required String id,
      required String nombre,
      required int tipo,
      required String icono,
      required String creadoEn,
      Value<String?> actualizadoEn,
      Value<String?> eliminadoEn,
      Value<int> rowid,
    });
typedef $$CatalogoCategoriasTableUpdateCompanionBuilder =
    CatalogoCategoriasCompanion Function({
      Value<String> id,
      Value<String> nombre,
      Value<int> tipo,
      Value<String> icono,
      Value<String> creadoEn,
      Value<String?> actualizadoEn,
      Value<String?> eliminadoEn,
      Value<int> rowid,
    });

class $$CatalogoCategoriasTableFilterComposer
    extends Composer<_$AppDatabase, $CatalogoCategoriasTable> {
  $$CatalogoCategoriasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get icono => $composableBuilder(
    column: $table.icono,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get eliminadoEn => $composableBuilder(
    column: $table.eliminadoEn,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CatalogoCategoriasTableOrderingComposer
    extends Composer<_$AppDatabase, $CatalogoCategoriasTable> {
  $$CatalogoCategoriasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get icono => $composableBuilder(
    column: $table.icono,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get eliminadoEn => $composableBuilder(
    column: $table.eliminadoEn,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CatalogoCategoriasTableAnnotationComposer
    extends Composer<_$AppDatabase, $CatalogoCategoriasTable> {
  $$CatalogoCategoriasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumn<int> get tipo =>
      $composableBuilder(column: $table.tipo, builder: (column) => column);

  GeneratedColumn<String> get icono =>
      $composableBuilder(column: $table.icono, builder: (column) => column);

  GeneratedColumn<String> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  GeneratedColumn<String> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => column,
  );

  GeneratedColumn<String> get eliminadoEn => $composableBuilder(
    column: $table.eliminadoEn,
    builder: (column) => column,
  );
}

class $$CatalogoCategoriasTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CatalogoCategoriasTable,
          CatalogoCategoria,
          $$CatalogoCategoriasTableFilterComposer,
          $$CatalogoCategoriasTableOrderingComposer,
          $$CatalogoCategoriasTableAnnotationComposer,
          $$CatalogoCategoriasTableCreateCompanionBuilder,
          $$CatalogoCategoriasTableUpdateCompanionBuilder,
          (
            CatalogoCategoria,
            BaseReferences<
              _$AppDatabase,
              $CatalogoCategoriasTable,
              CatalogoCategoria
            >,
          ),
          CatalogoCategoria,
          PrefetchHooks Function()
        > {
  $$CatalogoCategoriasTableTableManager(
    _$AppDatabase db,
    $CatalogoCategoriasTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CatalogoCategoriasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CatalogoCategoriasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CatalogoCategoriasTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> nombre = const Value.absent(),
                Value<int> tipo = const Value.absent(),
                Value<String> icono = const Value.absent(),
                Value<String> creadoEn = const Value.absent(),
                Value<String?> actualizadoEn = const Value.absent(),
                Value<String?> eliminadoEn = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CatalogoCategoriasCompanion(
                id: id,
                nombre: nombre,
                tipo: tipo,
                icono: icono,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
                eliminadoEn: eliminadoEn,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String nombre,
                required int tipo,
                required String icono,
                required String creadoEn,
                Value<String?> actualizadoEn = const Value.absent(),
                Value<String?> eliminadoEn = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CatalogoCategoriasCompanion.insert(
                id: id,
                nombre: nombre,
                tipo: tipo,
                icono: icono,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
                eliminadoEn: eliminadoEn,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CatalogoCategoriasTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CatalogoCategoriasTable,
      CatalogoCategoria,
      $$CatalogoCategoriasTableFilterComposer,
      $$CatalogoCategoriasTableOrderingComposer,
      $$CatalogoCategoriasTableAnnotationComposer,
      $$CatalogoCategoriasTableCreateCompanionBuilder,
      $$CatalogoCategoriasTableUpdateCompanionBuilder,
      (
        CatalogoCategoria,
        BaseReferences<
          _$AppDatabase,
          $CatalogoCategoriasTable,
          CatalogoCategoria
        >,
      ),
      CatalogoCategoria,
      PrefetchHooks Function()
    >;
typedef $$EtiquetasTableCreateCompanionBuilder =
    EtiquetasCompanion Function({
      required String id,
      required String idUsuario,
      required String nombre,
      required String color,
      required String creadoEn,
      Value<String?> eliminadoEn,
      Value<int> rowid,
    });
typedef $$EtiquetasTableUpdateCompanionBuilder =
    EtiquetasCompanion Function({
      Value<String> id,
      Value<String> idUsuario,
      Value<String> nombre,
      Value<String> color,
      Value<String> creadoEn,
      Value<String?> eliminadoEn,
      Value<int> rowid,
    });

class $$EtiquetasTableFilterComposer
    extends Composer<_$AppDatabase, $EtiquetasTable> {
  $$EtiquetasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idUsuario => $composableBuilder(
    column: $table.idUsuario,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get eliminadoEn => $composableBuilder(
    column: $table.eliminadoEn,
    builder: (column) => ColumnFilters(column),
  );
}

class $$EtiquetasTableOrderingComposer
    extends Composer<_$AppDatabase, $EtiquetasTable> {
  $$EtiquetasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idUsuario => $composableBuilder(
    column: $table.idUsuario,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get eliminadoEn => $composableBuilder(
    column: $table.eliminadoEn,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$EtiquetasTableAnnotationComposer
    extends Composer<_$AppDatabase, $EtiquetasTable> {
  $$EtiquetasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get idUsuario =>
      $composableBuilder(column: $table.idUsuario, builder: (column) => column);

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumn<String> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);

  GeneratedColumn<String> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  GeneratedColumn<String> get eliminadoEn => $composableBuilder(
    column: $table.eliminadoEn,
    builder: (column) => column,
  );
}

class $$EtiquetasTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EtiquetasTable,
          Etiqueta,
          $$EtiquetasTableFilterComposer,
          $$EtiquetasTableOrderingComposer,
          $$EtiquetasTableAnnotationComposer,
          $$EtiquetasTableCreateCompanionBuilder,
          $$EtiquetasTableUpdateCompanionBuilder,
          (Etiqueta, BaseReferences<_$AppDatabase, $EtiquetasTable, Etiqueta>),
          Etiqueta,
          PrefetchHooks Function()
        > {
  $$EtiquetasTableTableManager(_$AppDatabase db, $EtiquetasTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EtiquetasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EtiquetasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EtiquetasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> idUsuario = const Value.absent(),
                Value<String> nombre = const Value.absent(),
                Value<String> color = const Value.absent(),
                Value<String> creadoEn = const Value.absent(),
                Value<String?> eliminadoEn = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => EtiquetasCompanion(
                id: id,
                idUsuario: idUsuario,
                nombre: nombre,
                color: color,
                creadoEn: creadoEn,
                eliminadoEn: eliminadoEn,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String idUsuario,
                required String nombre,
                required String color,
                required String creadoEn,
                Value<String?> eliminadoEn = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => EtiquetasCompanion.insert(
                id: id,
                idUsuario: idUsuario,
                nombre: nombre,
                color: color,
                creadoEn: creadoEn,
                eliminadoEn: eliminadoEn,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$EtiquetasTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EtiquetasTable,
      Etiqueta,
      $$EtiquetasTableFilterComposer,
      $$EtiquetasTableOrderingComposer,
      $$EtiquetasTableAnnotationComposer,
      $$EtiquetasTableCreateCompanionBuilder,
      $$EtiquetasTableUpdateCompanionBuilder,
      (Etiqueta, BaseReferences<_$AppDatabase, $EtiquetasTable, Etiqueta>),
      Etiqueta,
      PrefetchHooks Function()
    >;
typedef $$TransaccionColaboradoresTableCreateCompanionBuilder =
    TransaccionColaboradoresCompanion Function({
      required String id,
      required String idUsuario,
      required String idTransaccion,
      Value<String?> idUsuarioColaborador,
      Value<String?> nombreExterno,
      required double montoParticipacion,
      required int estadoPago,
      Value<String?> idPrestamoGenerado,
      required String creadoEn,
      Value<String?> actualizadoEn,
      Value<String?> eliminadoEn,
      Value<int> rowid,
    });
typedef $$TransaccionColaboradoresTableUpdateCompanionBuilder =
    TransaccionColaboradoresCompanion Function({
      Value<String> id,
      Value<String> idUsuario,
      Value<String> idTransaccion,
      Value<String?> idUsuarioColaborador,
      Value<String?> nombreExterno,
      Value<double> montoParticipacion,
      Value<int> estadoPago,
      Value<String?> idPrestamoGenerado,
      Value<String> creadoEn,
      Value<String?> actualizadoEn,
      Value<String?> eliminadoEn,
      Value<int> rowid,
    });

class $$TransaccionColaboradoresTableFilterComposer
    extends Composer<_$AppDatabase, $TransaccionColaboradoresTable> {
  $$TransaccionColaboradoresTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idUsuario => $composableBuilder(
    column: $table.idUsuario,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idTransaccion => $composableBuilder(
    column: $table.idTransaccion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idUsuarioColaborador => $composableBuilder(
    column: $table.idUsuarioColaborador,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombreExterno => $composableBuilder(
    column: $table.nombreExterno,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get montoParticipacion => $composableBuilder(
    column: $table.montoParticipacion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get estadoPago => $composableBuilder(
    column: $table.estadoPago,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idPrestamoGenerado => $composableBuilder(
    column: $table.idPrestamoGenerado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get eliminadoEn => $composableBuilder(
    column: $table.eliminadoEn,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TransaccionColaboradoresTableOrderingComposer
    extends Composer<_$AppDatabase, $TransaccionColaboradoresTable> {
  $$TransaccionColaboradoresTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idUsuario => $composableBuilder(
    column: $table.idUsuario,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idTransaccion => $composableBuilder(
    column: $table.idTransaccion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idUsuarioColaborador => $composableBuilder(
    column: $table.idUsuarioColaborador,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombreExterno => $composableBuilder(
    column: $table.nombreExterno,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get montoParticipacion => $composableBuilder(
    column: $table.montoParticipacion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get estadoPago => $composableBuilder(
    column: $table.estadoPago,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idPrestamoGenerado => $composableBuilder(
    column: $table.idPrestamoGenerado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get eliminadoEn => $composableBuilder(
    column: $table.eliminadoEn,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TransaccionColaboradoresTableAnnotationComposer
    extends Composer<_$AppDatabase, $TransaccionColaboradoresTable> {
  $$TransaccionColaboradoresTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get idUsuario =>
      $composableBuilder(column: $table.idUsuario, builder: (column) => column);

  GeneratedColumn<String> get idTransaccion => $composableBuilder(
    column: $table.idTransaccion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get idUsuarioColaborador => $composableBuilder(
    column: $table.idUsuarioColaborador,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nombreExterno => $composableBuilder(
    column: $table.nombreExterno,
    builder: (column) => column,
  );

  GeneratedColumn<double> get montoParticipacion => $composableBuilder(
    column: $table.montoParticipacion,
    builder: (column) => column,
  );

  GeneratedColumn<int> get estadoPago => $composableBuilder(
    column: $table.estadoPago,
    builder: (column) => column,
  );

  GeneratedColumn<String> get idPrestamoGenerado => $composableBuilder(
    column: $table.idPrestamoGenerado,
    builder: (column) => column,
  );

  GeneratedColumn<String> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  GeneratedColumn<String> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => column,
  );

  GeneratedColumn<String> get eliminadoEn => $composableBuilder(
    column: $table.eliminadoEn,
    builder: (column) => column,
  );
}

class $$TransaccionColaboradoresTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TransaccionColaboradoresTable,
          TransaccionColaboradore,
          $$TransaccionColaboradoresTableFilterComposer,
          $$TransaccionColaboradoresTableOrderingComposer,
          $$TransaccionColaboradoresTableAnnotationComposer,
          $$TransaccionColaboradoresTableCreateCompanionBuilder,
          $$TransaccionColaboradoresTableUpdateCompanionBuilder,
          (
            TransaccionColaboradore,
            BaseReferences<
              _$AppDatabase,
              $TransaccionColaboradoresTable,
              TransaccionColaboradore
            >,
          ),
          TransaccionColaboradore,
          PrefetchHooks Function()
        > {
  $$TransaccionColaboradoresTableTableManager(
    _$AppDatabase db,
    $TransaccionColaboradoresTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TransaccionColaboradoresTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$TransaccionColaboradoresTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$TransaccionColaboradoresTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> idUsuario = const Value.absent(),
                Value<String> idTransaccion = const Value.absent(),
                Value<String?> idUsuarioColaborador = const Value.absent(),
                Value<String?> nombreExterno = const Value.absent(),
                Value<double> montoParticipacion = const Value.absent(),
                Value<int> estadoPago = const Value.absent(),
                Value<String?> idPrestamoGenerado = const Value.absent(),
                Value<String> creadoEn = const Value.absent(),
                Value<String?> actualizadoEn = const Value.absent(),
                Value<String?> eliminadoEn = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TransaccionColaboradoresCompanion(
                id: id,
                idUsuario: idUsuario,
                idTransaccion: idTransaccion,
                idUsuarioColaborador: idUsuarioColaborador,
                nombreExterno: nombreExterno,
                montoParticipacion: montoParticipacion,
                estadoPago: estadoPago,
                idPrestamoGenerado: idPrestamoGenerado,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
                eliminadoEn: eliminadoEn,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String idUsuario,
                required String idTransaccion,
                Value<String?> idUsuarioColaborador = const Value.absent(),
                Value<String?> nombreExterno = const Value.absent(),
                required double montoParticipacion,
                required int estadoPago,
                Value<String?> idPrestamoGenerado = const Value.absent(),
                required String creadoEn,
                Value<String?> actualizadoEn = const Value.absent(),
                Value<String?> eliminadoEn = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TransaccionColaboradoresCompanion.insert(
                id: id,
                idUsuario: idUsuario,
                idTransaccion: idTransaccion,
                idUsuarioColaborador: idUsuarioColaborador,
                nombreExterno: nombreExterno,
                montoParticipacion: montoParticipacion,
                estadoPago: estadoPago,
                idPrestamoGenerado: idPrestamoGenerado,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
                eliminadoEn: eliminadoEn,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TransaccionColaboradoresTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TransaccionColaboradoresTable,
      TransaccionColaboradore,
      $$TransaccionColaboradoresTableFilterComposer,
      $$TransaccionColaboradoresTableOrderingComposer,
      $$TransaccionColaboradoresTableAnnotationComposer,
      $$TransaccionColaboradoresTableCreateCompanionBuilder,
      $$TransaccionColaboradoresTableUpdateCompanionBuilder,
      (
        TransaccionColaboradore,
        BaseReferences<
          _$AppDatabase,
          $TransaccionColaboradoresTable,
          TransaccionColaboradore
        >,
      ),
      TransaccionColaboradore,
      PrefetchHooks Function()
    >;
typedef $$TransaccionDetallesTableCreateCompanionBuilder =
    TransaccionDetallesCompanion Function({
      required String id,
      required String idUsuario,
      required String idTransaccion,
      required String descripcion,
      Value<int> cantidad,
      required double precioUnitario,
      required double precioTotal,
      required String creadoEn,
      Value<String?> actualizadoEn,
      Value<String?> eliminadoEn,
      Value<int> rowid,
    });
typedef $$TransaccionDetallesTableUpdateCompanionBuilder =
    TransaccionDetallesCompanion Function({
      Value<String> id,
      Value<String> idUsuario,
      Value<String> idTransaccion,
      Value<String> descripcion,
      Value<int> cantidad,
      Value<double> precioUnitario,
      Value<double> precioTotal,
      Value<String> creadoEn,
      Value<String?> actualizadoEn,
      Value<String?> eliminadoEn,
      Value<int> rowid,
    });

class $$TransaccionDetallesTableFilterComposer
    extends Composer<_$AppDatabase, $TransaccionDetallesTable> {
  $$TransaccionDetallesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idUsuario => $composableBuilder(
    column: $table.idUsuario,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idTransaccion => $composableBuilder(
    column: $table.idTransaccion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get descripcion => $composableBuilder(
    column: $table.descripcion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cantidad => $composableBuilder(
    column: $table.cantidad,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get precioUnitario => $composableBuilder(
    column: $table.precioUnitario,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get precioTotal => $composableBuilder(
    column: $table.precioTotal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get eliminadoEn => $composableBuilder(
    column: $table.eliminadoEn,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TransaccionDetallesTableOrderingComposer
    extends Composer<_$AppDatabase, $TransaccionDetallesTable> {
  $$TransaccionDetallesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idUsuario => $composableBuilder(
    column: $table.idUsuario,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idTransaccion => $composableBuilder(
    column: $table.idTransaccion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get descripcion => $composableBuilder(
    column: $table.descripcion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cantidad => $composableBuilder(
    column: $table.cantidad,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get precioUnitario => $composableBuilder(
    column: $table.precioUnitario,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get precioTotal => $composableBuilder(
    column: $table.precioTotal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get eliminadoEn => $composableBuilder(
    column: $table.eliminadoEn,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TransaccionDetallesTableAnnotationComposer
    extends Composer<_$AppDatabase, $TransaccionDetallesTable> {
  $$TransaccionDetallesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get idUsuario =>
      $composableBuilder(column: $table.idUsuario, builder: (column) => column);

  GeneratedColumn<String> get idTransaccion => $composableBuilder(
    column: $table.idTransaccion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get descripcion => $composableBuilder(
    column: $table.descripcion,
    builder: (column) => column,
  );

  GeneratedColumn<int> get cantidad =>
      $composableBuilder(column: $table.cantidad, builder: (column) => column);

  GeneratedColumn<double> get precioUnitario => $composableBuilder(
    column: $table.precioUnitario,
    builder: (column) => column,
  );

  GeneratedColumn<double> get precioTotal => $composableBuilder(
    column: $table.precioTotal,
    builder: (column) => column,
  );

  GeneratedColumn<String> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  GeneratedColumn<String> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => column,
  );

  GeneratedColumn<String> get eliminadoEn => $composableBuilder(
    column: $table.eliminadoEn,
    builder: (column) => column,
  );
}

class $$TransaccionDetallesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TransaccionDetallesTable,
          TransaccionDetalle,
          $$TransaccionDetallesTableFilterComposer,
          $$TransaccionDetallesTableOrderingComposer,
          $$TransaccionDetallesTableAnnotationComposer,
          $$TransaccionDetallesTableCreateCompanionBuilder,
          $$TransaccionDetallesTableUpdateCompanionBuilder,
          (
            TransaccionDetalle,
            BaseReferences<
              _$AppDatabase,
              $TransaccionDetallesTable,
              TransaccionDetalle
            >,
          ),
          TransaccionDetalle,
          PrefetchHooks Function()
        > {
  $$TransaccionDetallesTableTableManager(
    _$AppDatabase db,
    $TransaccionDetallesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TransaccionDetallesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TransaccionDetallesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$TransaccionDetallesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> idUsuario = const Value.absent(),
                Value<String> idTransaccion = const Value.absent(),
                Value<String> descripcion = const Value.absent(),
                Value<int> cantidad = const Value.absent(),
                Value<double> precioUnitario = const Value.absent(),
                Value<double> precioTotal = const Value.absent(),
                Value<String> creadoEn = const Value.absent(),
                Value<String?> actualizadoEn = const Value.absent(),
                Value<String?> eliminadoEn = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TransaccionDetallesCompanion(
                id: id,
                idUsuario: idUsuario,
                idTransaccion: idTransaccion,
                descripcion: descripcion,
                cantidad: cantidad,
                precioUnitario: precioUnitario,
                precioTotal: precioTotal,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
                eliminadoEn: eliminadoEn,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String idUsuario,
                required String idTransaccion,
                required String descripcion,
                Value<int> cantidad = const Value.absent(),
                required double precioUnitario,
                required double precioTotal,
                required String creadoEn,
                Value<String?> actualizadoEn = const Value.absent(),
                Value<String?> eliminadoEn = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TransaccionDetallesCompanion.insert(
                id: id,
                idUsuario: idUsuario,
                idTransaccion: idTransaccion,
                descripcion: descripcion,
                cantidad: cantidad,
                precioUnitario: precioUnitario,
                precioTotal: precioTotal,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
                eliminadoEn: eliminadoEn,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TransaccionDetallesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TransaccionDetallesTable,
      TransaccionDetalle,
      $$TransaccionDetallesTableFilterComposer,
      $$TransaccionDetallesTableOrderingComposer,
      $$TransaccionDetallesTableAnnotationComposer,
      $$TransaccionDetallesTableCreateCompanionBuilder,
      $$TransaccionDetallesTableUpdateCompanionBuilder,
      (
        TransaccionDetalle,
        BaseReferences<
          _$AppDatabase,
          $TransaccionDetallesTable,
          TransaccionDetalle
        >,
      ),
      TransaccionDetalle,
      PrefetchHooks Function()
    >;
typedef $$TransaccionCuotasTableCreateCompanionBuilder =
    TransaccionCuotasCompanion Function({
      required String id,
      required String idUsuario,
      required String idTransaccionMadre,
      required int numeroCuota,
      required double cuotaBase,
      required double interes,
      required double amortizacionPrincipal,
      required double seguro,
      required double totalCuota,
      required double saldoRestante,
      required String fechaCobroEstimada,
      required int estadoPago,
      Value<String?> idTransaccionPago,
      required String creadoEn,
      Value<String?> actualizadoEn,
      Value<String?> eliminadoEn,
      Value<int> rowid,
    });
typedef $$TransaccionCuotasTableUpdateCompanionBuilder =
    TransaccionCuotasCompanion Function({
      Value<String> id,
      Value<String> idUsuario,
      Value<String> idTransaccionMadre,
      Value<int> numeroCuota,
      Value<double> cuotaBase,
      Value<double> interes,
      Value<double> amortizacionPrincipal,
      Value<double> seguro,
      Value<double> totalCuota,
      Value<double> saldoRestante,
      Value<String> fechaCobroEstimada,
      Value<int> estadoPago,
      Value<String?> idTransaccionPago,
      Value<String> creadoEn,
      Value<String?> actualizadoEn,
      Value<String?> eliminadoEn,
      Value<int> rowid,
    });

class $$TransaccionCuotasTableFilterComposer
    extends Composer<_$AppDatabase, $TransaccionCuotasTable> {
  $$TransaccionCuotasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idUsuario => $composableBuilder(
    column: $table.idUsuario,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idTransaccionMadre => $composableBuilder(
    column: $table.idTransaccionMadre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get numeroCuota => $composableBuilder(
    column: $table.numeroCuota,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get cuotaBase => $composableBuilder(
    column: $table.cuotaBase,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get interes => $composableBuilder(
    column: $table.interes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get amortizacionPrincipal => $composableBuilder(
    column: $table.amortizacionPrincipal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get seguro => $composableBuilder(
    column: $table.seguro,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get totalCuota => $composableBuilder(
    column: $table.totalCuota,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get saldoRestante => $composableBuilder(
    column: $table.saldoRestante,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fechaCobroEstimada => $composableBuilder(
    column: $table.fechaCobroEstimada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get estadoPago => $composableBuilder(
    column: $table.estadoPago,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idTransaccionPago => $composableBuilder(
    column: $table.idTransaccionPago,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get eliminadoEn => $composableBuilder(
    column: $table.eliminadoEn,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TransaccionCuotasTableOrderingComposer
    extends Composer<_$AppDatabase, $TransaccionCuotasTable> {
  $$TransaccionCuotasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idUsuario => $composableBuilder(
    column: $table.idUsuario,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idTransaccionMadre => $composableBuilder(
    column: $table.idTransaccionMadre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get numeroCuota => $composableBuilder(
    column: $table.numeroCuota,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get cuotaBase => $composableBuilder(
    column: $table.cuotaBase,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get interes => $composableBuilder(
    column: $table.interes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get amortizacionPrincipal => $composableBuilder(
    column: $table.amortizacionPrincipal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get seguro => $composableBuilder(
    column: $table.seguro,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get totalCuota => $composableBuilder(
    column: $table.totalCuota,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get saldoRestante => $composableBuilder(
    column: $table.saldoRestante,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fechaCobroEstimada => $composableBuilder(
    column: $table.fechaCobroEstimada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get estadoPago => $composableBuilder(
    column: $table.estadoPago,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idTransaccionPago => $composableBuilder(
    column: $table.idTransaccionPago,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get eliminadoEn => $composableBuilder(
    column: $table.eliminadoEn,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TransaccionCuotasTableAnnotationComposer
    extends Composer<_$AppDatabase, $TransaccionCuotasTable> {
  $$TransaccionCuotasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get idUsuario =>
      $composableBuilder(column: $table.idUsuario, builder: (column) => column);

  GeneratedColumn<String> get idTransaccionMadre => $composableBuilder(
    column: $table.idTransaccionMadre,
    builder: (column) => column,
  );

  GeneratedColumn<int> get numeroCuota => $composableBuilder(
    column: $table.numeroCuota,
    builder: (column) => column,
  );

  GeneratedColumn<double> get cuotaBase =>
      $composableBuilder(column: $table.cuotaBase, builder: (column) => column);

  GeneratedColumn<double> get interes =>
      $composableBuilder(column: $table.interes, builder: (column) => column);

  GeneratedColumn<double> get amortizacionPrincipal => $composableBuilder(
    column: $table.amortizacionPrincipal,
    builder: (column) => column,
  );

  GeneratedColumn<double> get seguro =>
      $composableBuilder(column: $table.seguro, builder: (column) => column);

  GeneratedColumn<double> get totalCuota => $composableBuilder(
    column: $table.totalCuota,
    builder: (column) => column,
  );

  GeneratedColumn<double> get saldoRestante => $composableBuilder(
    column: $table.saldoRestante,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fechaCobroEstimada => $composableBuilder(
    column: $table.fechaCobroEstimada,
    builder: (column) => column,
  );

  GeneratedColumn<int> get estadoPago => $composableBuilder(
    column: $table.estadoPago,
    builder: (column) => column,
  );

  GeneratedColumn<String> get idTransaccionPago => $composableBuilder(
    column: $table.idTransaccionPago,
    builder: (column) => column,
  );

  GeneratedColumn<String> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);

  GeneratedColumn<String> get actualizadoEn => $composableBuilder(
    column: $table.actualizadoEn,
    builder: (column) => column,
  );

  GeneratedColumn<String> get eliminadoEn => $composableBuilder(
    column: $table.eliminadoEn,
    builder: (column) => column,
  );
}

class $$TransaccionCuotasTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TransaccionCuotasTable,
          TransaccionCuota,
          $$TransaccionCuotasTableFilterComposer,
          $$TransaccionCuotasTableOrderingComposer,
          $$TransaccionCuotasTableAnnotationComposer,
          $$TransaccionCuotasTableCreateCompanionBuilder,
          $$TransaccionCuotasTableUpdateCompanionBuilder,
          (
            TransaccionCuota,
            BaseReferences<
              _$AppDatabase,
              $TransaccionCuotasTable,
              TransaccionCuota
            >,
          ),
          TransaccionCuota,
          PrefetchHooks Function()
        > {
  $$TransaccionCuotasTableTableManager(
    _$AppDatabase db,
    $TransaccionCuotasTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TransaccionCuotasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TransaccionCuotasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TransaccionCuotasTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> idUsuario = const Value.absent(),
                Value<String> idTransaccionMadre = const Value.absent(),
                Value<int> numeroCuota = const Value.absent(),
                Value<double> cuotaBase = const Value.absent(),
                Value<double> interes = const Value.absent(),
                Value<double> amortizacionPrincipal = const Value.absent(),
                Value<double> seguro = const Value.absent(),
                Value<double> totalCuota = const Value.absent(),
                Value<double> saldoRestante = const Value.absent(),
                Value<String> fechaCobroEstimada = const Value.absent(),
                Value<int> estadoPago = const Value.absent(),
                Value<String?> idTransaccionPago = const Value.absent(),
                Value<String> creadoEn = const Value.absent(),
                Value<String?> actualizadoEn = const Value.absent(),
                Value<String?> eliminadoEn = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TransaccionCuotasCompanion(
                id: id,
                idUsuario: idUsuario,
                idTransaccionMadre: idTransaccionMadre,
                numeroCuota: numeroCuota,
                cuotaBase: cuotaBase,
                interes: interes,
                amortizacionPrincipal: amortizacionPrincipal,
                seguro: seguro,
                totalCuota: totalCuota,
                saldoRestante: saldoRestante,
                fechaCobroEstimada: fechaCobroEstimada,
                estadoPago: estadoPago,
                idTransaccionPago: idTransaccionPago,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
                eliminadoEn: eliminadoEn,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String idUsuario,
                required String idTransaccionMadre,
                required int numeroCuota,
                required double cuotaBase,
                required double interes,
                required double amortizacionPrincipal,
                required double seguro,
                required double totalCuota,
                required double saldoRestante,
                required String fechaCobroEstimada,
                required int estadoPago,
                Value<String?> idTransaccionPago = const Value.absent(),
                required String creadoEn,
                Value<String?> actualizadoEn = const Value.absent(),
                Value<String?> eliminadoEn = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TransaccionCuotasCompanion.insert(
                id: id,
                idUsuario: idUsuario,
                idTransaccionMadre: idTransaccionMadre,
                numeroCuota: numeroCuota,
                cuotaBase: cuotaBase,
                interes: interes,
                amortizacionPrincipal: amortizacionPrincipal,
                seguro: seguro,
                totalCuota: totalCuota,
                saldoRestante: saldoRestante,
                fechaCobroEstimada: fechaCobroEstimada,
                estadoPago: estadoPago,
                idTransaccionPago: idTransaccionPago,
                creadoEn: creadoEn,
                actualizadoEn: actualizadoEn,
                eliminadoEn: eliminadoEn,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TransaccionCuotasTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TransaccionCuotasTable,
      TransaccionCuota,
      $$TransaccionCuotasTableFilterComposer,
      $$TransaccionCuotasTableOrderingComposer,
      $$TransaccionCuotasTableAnnotationComposer,
      $$TransaccionCuotasTableCreateCompanionBuilder,
      $$TransaccionCuotasTableUpdateCompanionBuilder,
      (
        TransaccionCuota,
        BaseReferences<
          _$AppDatabase,
          $TransaccionCuotasTable,
          TransaccionCuota
        >,
      ),
      TransaccionCuota,
      PrefetchHooks Function()
    >;
typedef $$CierresMensualesTableCreateCompanionBuilder =
    CierresMensualesCompanion Function({
      required String id,
      required String idUsuario,
      required int periodoAnio,
      required int periodoMes,
      required double patrimonioLiquidoCierre,
      required double deudaTcCierre,
      required double totalIngresos,
      required double totalEgresos,
      required double ahorroNeto,
      required int estado,
      required String timestampCierre,
      Value<int> rowid,
    });
typedef $$CierresMensualesTableUpdateCompanionBuilder =
    CierresMensualesCompanion Function({
      Value<String> id,
      Value<String> idUsuario,
      Value<int> periodoAnio,
      Value<int> periodoMes,
      Value<double> patrimonioLiquidoCierre,
      Value<double> deudaTcCierre,
      Value<double> totalIngresos,
      Value<double> totalEgresos,
      Value<double> ahorroNeto,
      Value<int> estado,
      Value<String> timestampCierre,
      Value<int> rowid,
    });

class $$CierresMensualesTableFilterComposer
    extends Composer<_$AppDatabase, $CierresMensualesTable> {
  $$CierresMensualesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idUsuario => $composableBuilder(
    column: $table.idUsuario,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get periodoAnio => $composableBuilder(
    column: $table.periodoAnio,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get periodoMes => $composableBuilder(
    column: $table.periodoMes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get patrimonioLiquidoCierre => $composableBuilder(
    column: $table.patrimonioLiquidoCierre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get deudaTcCierre => $composableBuilder(
    column: $table.deudaTcCierre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get totalIngresos => $composableBuilder(
    column: $table.totalIngresos,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get totalEgresos => $composableBuilder(
    column: $table.totalEgresos,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get ahorroNeto => $composableBuilder(
    column: $table.ahorroNeto,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get timestampCierre => $composableBuilder(
    column: $table.timestampCierre,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CierresMensualesTableOrderingComposer
    extends Composer<_$AppDatabase, $CierresMensualesTable> {
  $$CierresMensualesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idUsuario => $composableBuilder(
    column: $table.idUsuario,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get periodoAnio => $composableBuilder(
    column: $table.periodoAnio,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get periodoMes => $composableBuilder(
    column: $table.periodoMes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get patrimonioLiquidoCierre => $composableBuilder(
    column: $table.patrimonioLiquidoCierre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get deudaTcCierre => $composableBuilder(
    column: $table.deudaTcCierre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get totalIngresos => $composableBuilder(
    column: $table.totalIngresos,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get totalEgresos => $composableBuilder(
    column: $table.totalEgresos,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get ahorroNeto => $composableBuilder(
    column: $table.ahorroNeto,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get timestampCierre => $composableBuilder(
    column: $table.timestampCierre,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CierresMensualesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CierresMensualesTable> {
  $$CierresMensualesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get idUsuario =>
      $composableBuilder(column: $table.idUsuario, builder: (column) => column);

  GeneratedColumn<int> get periodoAnio => $composableBuilder(
    column: $table.periodoAnio,
    builder: (column) => column,
  );

  GeneratedColumn<int> get periodoMes => $composableBuilder(
    column: $table.periodoMes,
    builder: (column) => column,
  );

  GeneratedColumn<double> get patrimonioLiquidoCierre => $composableBuilder(
    column: $table.patrimonioLiquidoCierre,
    builder: (column) => column,
  );

  GeneratedColumn<double> get deudaTcCierre => $composableBuilder(
    column: $table.deudaTcCierre,
    builder: (column) => column,
  );

  GeneratedColumn<double> get totalIngresos => $composableBuilder(
    column: $table.totalIngresos,
    builder: (column) => column,
  );

  GeneratedColumn<double> get totalEgresos => $composableBuilder(
    column: $table.totalEgresos,
    builder: (column) => column,
  );

  GeneratedColumn<double> get ahorroNeto => $composableBuilder(
    column: $table.ahorroNeto,
    builder: (column) => column,
  );

  GeneratedColumn<int> get estado =>
      $composableBuilder(column: $table.estado, builder: (column) => column);

  GeneratedColumn<String> get timestampCierre => $composableBuilder(
    column: $table.timestampCierre,
    builder: (column) => column,
  );
}

class $$CierresMensualesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CierresMensualesTable,
          CierresMensuale,
          $$CierresMensualesTableFilterComposer,
          $$CierresMensualesTableOrderingComposer,
          $$CierresMensualesTableAnnotationComposer,
          $$CierresMensualesTableCreateCompanionBuilder,
          $$CierresMensualesTableUpdateCompanionBuilder,
          (
            CierresMensuale,
            BaseReferences<
              _$AppDatabase,
              $CierresMensualesTable,
              CierresMensuale
            >,
          ),
          CierresMensuale,
          PrefetchHooks Function()
        > {
  $$CierresMensualesTableTableManager(
    _$AppDatabase db,
    $CierresMensualesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CierresMensualesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CierresMensualesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CierresMensualesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> idUsuario = const Value.absent(),
                Value<int> periodoAnio = const Value.absent(),
                Value<int> periodoMes = const Value.absent(),
                Value<double> patrimonioLiquidoCierre = const Value.absent(),
                Value<double> deudaTcCierre = const Value.absent(),
                Value<double> totalIngresos = const Value.absent(),
                Value<double> totalEgresos = const Value.absent(),
                Value<double> ahorroNeto = const Value.absent(),
                Value<int> estado = const Value.absent(),
                Value<String> timestampCierre = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CierresMensualesCompanion(
                id: id,
                idUsuario: idUsuario,
                periodoAnio: periodoAnio,
                periodoMes: periodoMes,
                patrimonioLiquidoCierre: patrimonioLiquidoCierre,
                deudaTcCierre: deudaTcCierre,
                totalIngresos: totalIngresos,
                totalEgresos: totalEgresos,
                ahorroNeto: ahorroNeto,
                estado: estado,
                timestampCierre: timestampCierre,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String idUsuario,
                required int periodoAnio,
                required int periodoMes,
                required double patrimonioLiquidoCierre,
                required double deudaTcCierre,
                required double totalIngresos,
                required double totalEgresos,
                required double ahorroNeto,
                required int estado,
                required String timestampCierre,
                Value<int> rowid = const Value.absent(),
              }) => CierresMensualesCompanion.insert(
                id: id,
                idUsuario: idUsuario,
                periodoAnio: periodoAnio,
                periodoMes: periodoMes,
                patrimonioLiquidoCierre: patrimonioLiquidoCierre,
                deudaTcCierre: deudaTcCierre,
                totalIngresos: totalIngresos,
                totalEgresos: totalEgresos,
                ahorroNeto: ahorroNeto,
                estado: estado,
                timestampCierre: timestampCierre,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CierresMensualesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CierresMensualesTable,
      CierresMensuale,
      $$CierresMensualesTableFilterComposer,
      $$CierresMensualesTableOrderingComposer,
      $$CierresMensualesTableAnnotationComposer,
      $$CierresMensualesTableCreateCompanionBuilder,
      $$CierresMensualesTableUpdateCompanionBuilder,
      (
        CierresMensuale,
        BaseReferences<_$AppDatabase, $CierresMensualesTable, CierresMensuale>,
      ),
      CierresMensuale,
      PrefetchHooks Function()
    >;
typedef $$HistorialPresupuestosCategoriasTableCreateCompanionBuilder =
    HistorialPresupuestosCategoriasCompanion Function({
      required String id,
      required String idUsuario,
      required String idCategoria,
      required int periodoAnio,
      required int periodoMes,
      required double montoPresupuesto,
      Value<double> montoEjecutado,
      required String creadoEn,
      Value<int> rowid,
    });
typedef $$HistorialPresupuestosCategoriasTableUpdateCompanionBuilder =
    HistorialPresupuestosCategoriasCompanion Function({
      Value<String> id,
      Value<String> idUsuario,
      Value<String> idCategoria,
      Value<int> periodoAnio,
      Value<int> periodoMes,
      Value<double> montoPresupuesto,
      Value<double> montoEjecutado,
      Value<String> creadoEn,
      Value<int> rowid,
    });

class $$HistorialPresupuestosCategoriasTableFilterComposer
    extends Composer<_$AppDatabase, $HistorialPresupuestosCategoriasTable> {
  $$HistorialPresupuestosCategoriasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idUsuario => $composableBuilder(
    column: $table.idUsuario,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idCategoria => $composableBuilder(
    column: $table.idCategoria,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get periodoAnio => $composableBuilder(
    column: $table.periodoAnio,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get periodoMes => $composableBuilder(
    column: $table.periodoMes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get montoPresupuesto => $composableBuilder(
    column: $table.montoPresupuesto,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get montoEjecutado => $composableBuilder(
    column: $table.montoEjecutado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnFilters(column),
  );
}

class $$HistorialPresupuestosCategoriasTableOrderingComposer
    extends Composer<_$AppDatabase, $HistorialPresupuestosCategoriasTable> {
  $$HistorialPresupuestosCategoriasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idUsuario => $composableBuilder(
    column: $table.idUsuario,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idCategoria => $composableBuilder(
    column: $table.idCategoria,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get periodoAnio => $composableBuilder(
    column: $table.periodoAnio,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get periodoMes => $composableBuilder(
    column: $table.periodoMes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get montoPresupuesto => $composableBuilder(
    column: $table.montoPresupuesto,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get montoEjecutado => $composableBuilder(
    column: $table.montoEjecutado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$HistorialPresupuestosCategoriasTableAnnotationComposer
    extends Composer<_$AppDatabase, $HistorialPresupuestosCategoriasTable> {
  $$HistorialPresupuestosCategoriasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get idUsuario =>
      $composableBuilder(column: $table.idUsuario, builder: (column) => column);

  GeneratedColumn<String> get idCategoria => $composableBuilder(
    column: $table.idCategoria,
    builder: (column) => column,
  );

  GeneratedColumn<int> get periodoAnio => $composableBuilder(
    column: $table.periodoAnio,
    builder: (column) => column,
  );

  GeneratedColumn<int> get periodoMes => $composableBuilder(
    column: $table.periodoMes,
    builder: (column) => column,
  );

  GeneratedColumn<double> get montoPresupuesto => $composableBuilder(
    column: $table.montoPresupuesto,
    builder: (column) => column,
  );

  GeneratedColumn<double> get montoEjecutado => $composableBuilder(
    column: $table.montoEjecutado,
    builder: (column) => column,
  );

  GeneratedColumn<String> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);
}

class $$HistorialPresupuestosCategoriasTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $HistorialPresupuestosCategoriasTable,
          HistorialPresupuestosCategoria,
          $$HistorialPresupuestosCategoriasTableFilterComposer,
          $$HistorialPresupuestosCategoriasTableOrderingComposer,
          $$HistorialPresupuestosCategoriasTableAnnotationComposer,
          $$HistorialPresupuestosCategoriasTableCreateCompanionBuilder,
          $$HistorialPresupuestosCategoriasTableUpdateCompanionBuilder,
          (
            HistorialPresupuestosCategoria,
            BaseReferences<
              _$AppDatabase,
              $HistorialPresupuestosCategoriasTable,
              HistorialPresupuestosCategoria
            >,
          ),
          HistorialPresupuestosCategoria,
          PrefetchHooks Function()
        > {
  $$HistorialPresupuestosCategoriasTableTableManager(
    _$AppDatabase db,
    $HistorialPresupuestosCategoriasTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HistorialPresupuestosCategoriasTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$HistorialPresupuestosCategoriasTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$HistorialPresupuestosCategoriasTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> idUsuario = const Value.absent(),
                Value<String> idCategoria = const Value.absent(),
                Value<int> periodoAnio = const Value.absent(),
                Value<int> periodoMes = const Value.absent(),
                Value<double> montoPresupuesto = const Value.absent(),
                Value<double> montoEjecutado = const Value.absent(),
                Value<String> creadoEn = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HistorialPresupuestosCategoriasCompanion(
                id: id,
                idUsuario: idUsuario,
                idCategoria: idCategoria,
                periodoAnio: periodoAnio,
                periodoMes: periodoMes,
                montoPresupuesto: montoPresupuesto,
                montoEjecutado: montoEjecutado,
                creadoEn: creadoEn,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String idUsuario,
                required String idCategoria,
                required int periodoAnio,
                required int periodoMes,
                required double montoPresupuesto,
                Value<double> montoEjecutado = const Value.absent(),
                required String creadoEn,
                Value<int> rowid = const Value.absent(),
              }) => HistorialPresupuestosCategoriasCompanion.insert(
                id: id,
                idUsuario: idUsuario,
                idCategoria: idCategoria,
                periodoAnio: periodoAnio,
                periodoMes: periodoMes,
                montoPresupuesto: montoPresupuesto,
                montoEjecutado: montoEjecutado,
                creadoEn: creadoEn,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$HistorialPresupuestosCategoriasTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $HistorialPresupuestosCategoriasTable,
      HistorialPresupuestosCategoria,
      $$HistorialPresupuestosCategoriasTableFilterComposer,
      $$HistorialPresupuestosCategoriasTableOrderingComposer,
      $$HistorialPresupuestosCategoriasTableAnnotationComposer,
      $$HistorialPresupuestosCategoriasTableCreateCompanionBuilder,
      $$HistorialPresupuestosCategoriasTableUpdateCompanionBuilder,
      (
        HistorialPresupuestosCategoria,
        BaseReferences<
          _$AppDatabase,
          $HistorialPresupuestosCategoriasTable,
          HistorialPresupuestosCategoria
        >,
      ),
      HistorialPresupuestosCategoria,
      PrefetchHooks Function()
    >;
typedef $$HistorialMetasTableCreateCompanionBuilder =
    HistorialMetasCompanion Function({
      required String id,
      required String idUsuario,
      required String idMeta,
      required int periodoAnio,
      required int periodoMes,
      required double montoObjetivo,
      required double montoActualCierre,
      required String creadoEn,
      Value<int> rowid,
    });
typedef $$HistorialMetasTableUpdateCompanionBuilder =
    HistorialMetasCompanion Function({
      Value<String> id,
      Value<String> idUsuario,
      Value<String> idMeta,
      Value<int> periodoAnio,
      Value<int> periodoMes,
      Value<double> montoObjetivo,
      Value<double> montoActualCierre,
      Value<String> creadoEn,
      Value<int> rowid,
    });

class $$HistorialMetasTableFilterComposer
    extends Composer<_$AppDatabase, $HistorialMetasTable> {
  $$HistorialMetasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idUsuario => $composableBuilder(
    column: $table.idUsuario,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idMeta => $composableBuilder(
    column: $table.idMeta,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get periodoAnio => $composableBuilder(
    column: $table.periodoAnio,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get periodoMes => $composableBuilder(
    column: $table.periodoMes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get montoObjetivo => $composableBuilder(
    column: $table.montoObjetivo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get montoActualCierre => $composableBuilder(
    column: $table.montoActualCierre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnFilters(column),
  );
}

class $$HistorialMetasTableOrderingComposer
    extends Composer<_$AppDatabase, $HistorialMetasTable> {
  $$HistorialMetasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idUsuario => $composableBuilder(
    column: $table.idUsuario,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idMeta => $composableBuilder(
    column: $table.idMeta,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get periodoAnio => $composableBuilder(
    column: $table.periodoAnio,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get periodoMes => $composableBuilder(
    column: $table.periodoMes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get montoObjetivo => $composableBuilder(
    column: $table.montoObjetivo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get montoActualCierre => $composableBuilder(
    column: $table.montoActualCierre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$HistorialMetasTableAnnotationComposer
    extends Composer<_$AppDatabase, $HistorialMetasTable> {
  $$HistorialMetasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get idUsuario =>
      $composableBuilder(column: $table.idUsuario, builder: (column) => column);

  GeneratedColumn<String> get idMeta =>
      $composableBuilder(column: $table.idMeta, builder: (column) => column);

  GeneratedColumn<int> get periodoAnio => $composableBuilder(
    column: $table.periodoAnio,
    builder: (column) => column,
  );

  GeneratedColumn<int> get periodoMes => $composableBuilder(
    column: $table.periodoMes,
    builder: (column) => column,
  );

  GeneratedColumn<double> get montoObjetivo => $composableBuilder(
    column: $table.montoObjetivo,
    builder: (column) => column,
  );

  GeneratedColumn<double> get montoActualCierre => $composableBuilder(
    column: $table.montoActualCierre,
    builder: (column) => column,
  );

  GeneratedColumn<String> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);
}

class $$HistorialMetasTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $HistorialMetasTable,
          HistorialMeta,
          $$HistorialMetasTableFilterComposer,
          $$HistorialMetasTableOrderingComposer,
          $$HistorialMetasTableAnnotationComposer,
          $$HistorialMetasTableCreateCompanionBuilder,
          $$HistorialMetasTableUpdateCompanionBuilder,
          (
            HistorialMeta,
            BaseReferences<_$AppDatabase, $HistorialMetasTable, HistorialMeta>,
          ),
          HistorialMeta,
          PrefetchHooks Function()
        > {
  $$HistorialMetasTableTableManager(
    _$AppDatabase db,
    $HistorialMetasTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HistorialMetasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HistorialMetasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HistorialMetasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> idUsuario = const Value.absent(),
                Value<String> idMeta = const Value.absent(),
                Value<int> periodoAnio = const Value.absent(),
                Value<int> periodoMes = const Value.absent(),
                Value<double> montoObjetivo = const Value.absent(),
                Value<double> montoActualCierre = const Value.absent(),
                Value<String> creadoEn = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HistorialMetasCompanion(
                id: id,
                idUsuario: idUsuario,
                idMeta: idMeta,
                periodoAnio: periodoAnio,
                periodoMes: periodoMes,
                montoObjetivo: montoObjetivo,
                montoActualCierre: montoActualCierre,
                creadoEn: creadoEn,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String idUsuario,
                required String idMeta,
                required int periodoAnio,
                required int periodoMes,
                required double montoObjetivo,
                required double montoActualCierre,
                required String creadoEn,
                Value<int> rowid = const Value.absent(),
              }) => HistorialMetasCompanion.insert(
                id: id,
                idUsuario: idUsuario,
                idMeta: idMeta,
                periodoAnio: periodoAnio,
                periodoMes: periodoMes,
                montoObjetivo: montoObjetivo,
                montoActualCierre: montoActualCierre,
                creadoEn: creadoEn,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$HistorialMetasTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $HistorialMetasTable,
      HistorialMeta,
      $$HistorialMetasTableFilterComposer,
      $$HistorialMetasTableOrderingComposer,
      $$HistorialMetasTableAnnotationComposer,
      $$HistorialMetasTableCreateCompanionBuilder,
      $$HistorialMetasTableUpdateCompanionBuilder,
      (
        HistorialMeta,
        BaseReferences<_$AppDatabase, $HistorialMetasTable, HistorialMeta>,
      ),
      HistorialMeta,
      PrefetchHooks Function()
    >;
typedef $$HistorialPagosRecurrentesTableCreateCompanionBuilder =
    HistorialPagosRecurrentesCompanion Function({
      required String id,
      required String idUsuario,
      required String idRecurrente,
      required int periodoAnio,
      required int periodoMes,
      required double montoPagado,
      Value<String?> idTransaccionPago,
      required String creadoEn,
      Value<int> rowid,
    });
typedef $$HistorialPagosRecurrentesTableUpdateCompanionBuilder =
    HistorialPagosRecurrentesCompanion Function({
      Value<String> id,
      Value<String> idUsuario,
      Value<String> idRecurrente,
      Value<int> periodoAnio,
      Value<int> periodoMes,
      Value<double> montoPagado,
      Value<String?> idTransaccionPago,
      Value<String> creadoEn,
      Value<int> rowid,
    });

class $$HistorialPagosRecurrentesTableFilterComposer
    extends Composer<_$AppDatabase, $HistorialPagosRecurrentesTable> {
  $$HistorialPagosRecurrentesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idUsuario => $composableBuilder(
    column: $table.idUsuario,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idRecurrente => $composableBuilder(
    column: $table.idRecurrente,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get periodoAnio => $composableBuilder(
    column: $table.periodoAnio,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get periodoMes => $composableBuilder(
    column: $table.periodoMes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get montoPagado => $composableBuilder(
    column: $table.montoPagado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idTransaccionPago => $composableBuilder(
    column: $table.idTransaccionPago,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnFilters(column),
  );
}

class $$HistorialPagosRecurrentesTableOrderingComposer
    extends Composer<_$AppDatabase, $HistorialPagosRecurrentesTable> {
  $$HistorialPagosRecurrentesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idUsuario => $composableBuilder(
    column: $table.idUsuario,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idRecurrente => $composableBuilder(
    column: $table.idRecurrente,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get periodoAnio => $composableBuilder(
    column: $table.periodoAnio,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get periodoMes => $composableBuilder(
    column: $table.periodoMes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get montoPagado => $composableBuilder(
    column: $table.montoPagado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idTransaccionPago => $composableBuilder(
    column: $table.idTransaccionPago,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get creadoEn => $composableBuilder(
    column: $table.creadoEn,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$HistorialPagosRecurrentesTableAnnotationComposer
    extends Composer<_$AppDatabase, $HistorialPagosRecurrentesTable> {
  $$HistorialPagosRecurrentesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get idUsuario =>
      $composableBuilder(column: $table.idUsuario, builder: (column) => column);

  GeneratedColumn<String> get idRecurrente => $composableBuilder(
    column: $table.idRecurrente,
    builder: (column) => column,
  );

  GeneratedColumn<int> get periodoAnio => $composableBuilder(
    column: $table.periodoAnio,
    builder: (column) => column,
  );

  GeneratedColumn<int> get periodoMes => $composableBuilder(
    column: $table.periodoMes,
    builder: (column) => column,
  );

  GeneratedColumn<double> get montoPagado => $composableBuilder(
    column: $table.montoPagado,
    builder: (column) => column,
  );

  GeneratedColumn<String> get idTransaccionPago => $composableBuilder(
    column: $table.idTransaccionPago,
    builder: (column) => column,
  );

  GeneratedColumn<String> get creadoEn =>
      $composableBuilder(column: $table.creadoEn, builder: (column) => column);
}

class $$HistorialPagosRecurrentesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $HistorialPagosRecurrentesTable,
          HistorialPagosRecurrente,
          $$HistorialPagosRecurrentesTableFilterComposer,
          $$HistorialPagosRecurrentesTableOrderingComposer,
          $$HistorialPagosRecurrentesTableAnnotationComposer,
          $$HistorialPagosRecurrentesTableCreateCompanionBuilder,
          $$HistorialPagosRecurrentesTableUpdateCompanionBuilder,
          (
            HistorialPagosRecurrente,
            BaseReferences<
              _$AppDatabase,
              $HistorialPagosRecurrentesTable,
              HistorialPagosRecurrente
            >,
          ),
          HistorialPagosRecurrente,
          PrefetchHooks Function()
        > {
  $$HistorialPagosRecurrentesTableTableManager(
    _$AppDatabase db,
    $HistorialPagosRecurrentesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HistorialPagosRecurrentesTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$HistorialPagosRecurrentesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$HistorialPagosRecurrentesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> idUsuario = const Value.absent(),
                Value<String> idRecurrente = const Value.absent(),
                Value<int> periodoAnio = const Value.absent(),
                Value<int> periodoMes = const Value.absent(),
                Value<double> montoPagado = const Value.absent(),
                Value<String?> idTransaccionPago = const Value.absent(),
                Value<String> creadoEn = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HistorialPagosRecurrentesCompanion(
                id: id,
                idUsuario: idUsuario,
                idRecurrente: idRecurrente,
                periodoAnio: periodoAnio,
                periodoMes: periodoMes,
                montoPagado: montoPagado,
                idTransaccionPago: idTransaccionPago,
                creadoEn: creadoEn,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String idUsuario,
                required String idRecurrente,
                required int periodoAnio,
                required int periodoMes,
                required double montoPagado,
                Value<String?> idTransaccionPago = const Value.absent(),
                required String creadoEn,
                Value<int> rowid = const Value.absent(),
              }) => HistorialPagosRecurrentesCompanion.insert(
                id: id,
                idUsuario: idUsuario,
                idRecurrente: idRecurrente,
                periodoAnio: periodoAnio,
                periodoMes: periodoMes,
                montoPagado: montoPagado,
                idTransaccionPago: idTransaccionPago,
                creadoEn: creadoEn,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$HistorialPagosRecurrentesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $HistorialPagosRecurrentesTable,
      HistorialPagosRecurrente,
      $$HistorialPagosRecurrentesTableFilterComposer,
      $$HistorialPagosRecurrentesTableOrderingComposer,
      $$HistorialPagosRecurrentesTableAnnotationComposer,
      $$HistorialPagosRecurrentesTableCreateCompanionBuilder,
      $$HistorialPagosRecurrentesTableUpdateCompanionBuilder,
      (
        HistorialPagosRecurrente,
        BaseReferences<
          _$AppDatabase,
          $HistorialPagosRecurrentesTable,
          HistorialPagosRecurrente
        >,
      ),
      HistorialPagosRecurrente,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$UsuariosTableTableManager get usuarios =>
      $$UsuariosTableTableManager(_db, _db.usuarios);
  $$InstitucionesTableTableManager get instituciones =>
      $$InstitucionesTableTableManager(_db, _db.instituciones);
  $$CuentasTableTableManager get cuentas =>
      $$CuentasTableTableManager(_db, _db.cuentas);
  $$TarjetasTableTableManager get tarjetas =>
      $$TarjetasTableTableManager(_db, _db.tarjetas);
  $$TarjetaCuentasTableTableManager get tarjetaCuentas =>
      $$TarjetaCuentasTableTableManager(_db, _db.tarjetaCuentas);
  $$CategoriasTableTableManager get categorias =>
      $$CategoriasTableTableManager(_db, _db.categorias);
  $$TransaccionesTableTableManager get transacciones =>
      $$TransaccionesTableTableManager(_db, _db.transacciones);
  $$PrestamosTableTableManager get prestamos =>
      $$PrestamosTableTableManager(_db, _db.prestamos);
  $$RecurrentesTableTableManager get recurrentes =>
      $$RecurrentesTableTableManager(_db, _db.recurrentes);
  $$MetasTableTableManager get metas =>
      $$MetasTableTableManager(_db, _db.metas);
  $$CotizacionesTableTableManager get cotizaciones =>
      $$CotizacionesTableTableManager(_db, _db.cotizaciones);
  $$PresetsTableTableManager get presets =>
      $$PresetsTableTableManager(_db, _db.presets);
  $$SyncMetadataTableTableManager get syncMetadata =>
      $$SyncMetadataTableTableManager(_db, _db.syncMetadata);
  $$CatalogoCategoriasTableTableManager get catalogoCategorias =>
      $$CatalogoCategoriasTableTableManager(_db, _db.catalogoCategorias);
  $$EtiquetasTableTableManager get etiquetas =>
      $$EtiquetasTableTableManager(_db, _db.etiquetas);
  $$TransaccionColaboradoresTableTableManager get transaccionColaboradores =>
      $$TransaccionColaboradoresTableTableManager(
        _db,
        _db.transaccionColaboradores,
      );
  $$TransaccionDetallesTableTableManager get transaccionDetalles =>
      $$TransaccionDetallesTableTableManager(_db, _db.transaccionDetalles);
  $$TransaccionCuotasTableTableManager get transaccionCuotas =>
      $$TransaccionCuotasTableTableManager(_db, _db.transaccionCuotas);
  $$CierresMensualesTableTableManager get cierresMensuales =>
      $$CierresMensualesTableTableManager(_db, _db.cierresMensuales);
  $$HistorialPresupuestosCategoriasTableTableManager
  get historialPresupuestosCategorias =>
      $$HistorialPresupuestosCategoriasTableTableManager(
        _db,
        _db.historialPresupuestosCategorias,
      );
  $$HistorialMetasTableTableManager get historialMetas =>
      $$HistorialMetasTableTableManager(_db, _db.historialMetas);
  $$HistorialPagosRecurrentesTableTableManager get historialPagosRecurrentes =>
      $$HistorialPagosRecurrentesTableTableManager(
        _db,
        _db.historialPagosRecurrentes,
      );
}
