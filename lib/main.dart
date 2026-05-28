import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:dart_finanzas/theme/zenith_theme.dart';
import 'package:dart_finanzas/services/data_service.dart';
import 'package:dart_finanzas/services/financial_engine.dart';
import 'package:dart_finanzas/screens/dashboard_screen.dart';
import 'package:dart_finanzas/screens/login_screen.dart';
import 'package:dart_finanzas/db/database.dart';
import 'package:dart_finanzas/db/conexion.dart';
import 'package:dart_finanzas/services/api_client.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  
  final apiClient = ApiClient(
    workerUrl: 'https://mi-worker.rufernecall.workers.dev',
    clientId: 'zenith-mobile-client',
  );

  final database = AppDatabase(abrirConexion());
  final dataService = DataService(database: database, apiClient: apiClient);
  final financialEngine = FinancialEngine(data: dataService);

  runApp(
    MultiProvider(
      providers: [
        Provider<DataService>.value(value: dataService),
        Provider<FinancialEngine>.value(value: financialEngine),
      ],
      // Reemplazamos la llamada síncrona por un Bootstrapper
      child: const ZenithBootstrapper(), 
    ),
  );
}

class ZenithBootstrapper extends StatefulWidget {
  const ZenithBootstrapper({super.key});

  @override
  State<ZenithBootstrapper> createState() => _ZenithBootstrapperState();
}

class _ZenithBootstrapperState extends State<ZenithBootstrapper> {
  late Future<void> _initProcess;

  @override
  void initState() {
    super.initState();
    // 1. Delegamos toda la lógica asíncrona aquí.
    // 2. Flutter puede renderizar la UI mientras esto se ejecuta en segundo plano.
    _initProcess = _arrancarSistema();
  }

  Future<void> _arrancarSistema() async {
    final dataService = context.read<DataService>();
    
    // EXIGENCIA TÉCNICA: DataService.inicializar() DEBE ser asíncrono y contener 
    // la lectura a Drift que sacaste de su constructor.
    await dataService.inicializar(); 

    // Solo inyectamos semillas reales a la DB si está completamente vacía.
    // Nada de mutar la memoria en falso.
    if (dataService.cuentasList.value.isEmpty) {
      await _inyectarSemillasEnBaseDeDatos(dataService);
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Zenith Ledger',
      debugShowCheckedModeBanner: false,
      theme: ZenithTheme.themeData,
      home: FutureBuilder<void>(
        future: _initProcess,
        builder: (context, snapshot) {
          // Mientras SQLite WASM compila y carga, no bloqueamos la UI.
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Scaffold(
              backgroundColor: Colors.black, // O tu color de fondo principal
              body: Center(
                child: CircularProgressIndicator(color: Colors.white),
              ),
            );
          }

          if (snapshot.hasError) {
            return Scaffold(
              body: Center(child: Text('Error crítico en persistencia: ${snapshot.error}')),
            );
          }

          // SQLite cargó, memoria reactiva sincronizada. Presentamos el Login Screen.
          return const LoginScreen();
        },
      ),
    );
  }
}

Future<void> _inyectarSemillasEnBaseDeDatos(DataService data) async {
  // Aquí debes usar tus métodos reales de persistencia (ej. data.procesarOperacion) 
  // en lugar de mutar .value directamente. Si solo mutas la memoria, al recargar 
  // la app web perderás las semillas y el OPFS no estará haciendo nada.
  
  // Ejemplo estructural:
  // await data.guardarCuenta(ctaSemilla1);
  // await data.procesarOperacion(txSemilla1);
  

  // final cuentasSemilla = [
  //   m.Cuenta(
  //     id: 'cta-bcp-ahorros',
  //     nombre: 'Ahorros BCP',
  //     icono: 'wallet',
  //     moneda: 'PEN',
  //     tipo: 2, // AHORROS
  //     saldoActual: 10450.00,
  //     saldoDisponible: 10450.00,
  //     lineaCredito: 0.0,
  //     deudaTotal: 0.0,
  //     deudaPEN: 0.0,
  //     deudaUSD: 0.0,
  //     creadoEn: DateTime.now().toUtc().toIso8601String(),
  //   ),
  //   m.Cuenta(
  //     id: 'cta-bcp-credito',
  //     nombre: 'Visa Signature',
  //     icono: 'credit_card',
  //     moneda: 'PEN',
  //     tipo: 5, // PASIVO / CREDITO
  //     saldoActual: 0.0,
  //     saldoDisponible: 15000.0,
  //     lineaCredito: 15000.0,
  //     deudaTotal: 2000.00, // Deuda inicial en soles
  //     deudaPEN: 2000.00,
  //     deudaUSD: 0.0,
  //     creadoEn: DateTime.now().toUtc().toIso8601String(),
  //   ),
  // ];

  // // Transacciones semilla exactas a la captura y cuotas de alto impacto
  // final transaccionesSemilla = [
  //   m.Transaccion(
  //     id: 'tx-semilla-1',
  //     tipo: 2, // GASTO
  //     monto: 245.50,
  //     moneda: 'PEN',
  //     descripcion: 'Supermercado Wong',
  //     fecha: 'Hoy, 24 de Octubre',
  //     estado: 1,
  //     idCuentaOrigen: 'cta-bcp-ahorros',
  //     idCategoria: 'Alimentación',
  //     creadoEn: DateTime.now().toUtc().toIso8601String(),
  //   ),
  //   m.Transaccion(
  //     id: 'tx-semilla-2',
  //     tipo: 1, // INGRESO
  //     monto: 1200.00,
  //     moneda: 'PEN',
  //     descripcion: 'Transferencia recibida',
  //     fecha: 'Hoy, 24 de Octubre',
  //     estado: 1,
  //     idCuentaOrigen: 'cta-bcp-ahorros',
  //     idCategoria: 'Ingresos',
  //     creadoEn: DateTime.now().toUtc().toIso8601String(),
  //   ),
  //   m.Transaccion(
  //     id: 'tx-semilla-3',
  //     tipo: 2, // GASTO
  //     monto: 45.90,
  //     moneda: 'PEN',
  //     descripcion: 'Suscripción Netflix',
  //     fecha: 'Ayer, 23 de Octubre',
  //     estado: 1,
  //     idCuentaOrigen: 'cta-bcp-ahorros',
  //     idCategoria: 'Suscripciones',
  //     creadoEn: DateTime.now().toUtc().toIso8601String(),
  //   ),
  //   m.Transaccion(
  //     id: 'tx-cuota-1',
  //     tipo: 2, // GASTO
  //     monto: 1500.00,
  //     moneda: 'PEN',
  //     descripcion: 'Refrigeradora LG',
  //     fecha: 'Hace 3 meses',
  //     estado: 1,
  //     idCuentaOrigen: 'cta-bcp-credito',
  //     idCategoria: 'Hogar',
  //     esCompraCuotas: true,
  //     configCuotas: m.PlanCuotas(
  //       cuotasTotales: 12,
  //       cuotasPagadas: 3,
  //       montoCuota: 125.00,
  //     ),
  //     creadoEn: DateTime.now().toUtc().toIso8601String(),
  //   ),
  //   m.Transaccion(
  //     id: 'tx-cuota-2',
  //     tipo: 2, // GASTO
  //     monto: 1584.00,
  //     moneda: 'PEN',
  //     descripcion: 'Televisor Samsung 4K',
  //     fecha: 'Hace 8 meses',
  //     estado: 1,
  //     idCuentaOrigen: 'cta-bcp-credito',
  //     idCategoria: 'Tecnología',
  //     esCompraCuotas: true,
  //     configCuotas: m.PlanCuotas(
  //       cuotasTotales: 18,
  //       cuotasPagadas: 8,
  //       montoCuota: 88.00,
  //     ),
  //     creadoEn: DateTime.now().toUtc().toIso8601String(),
  //   ),
  // ];

  // // Inyectar a los flujos reactivos locales de DataService
  // data.cuentasList.value = cuentasSemilla;
  // data.transaccionesList.value = transaccionesSemilla;
}
