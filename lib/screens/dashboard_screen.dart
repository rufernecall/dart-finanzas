import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:dart_finanzas/theme/zenith_theme.dart';
import 'package:dart_finanzas/services/data_service.dart';
import 'package:dart_finanzas/services/financial_engine.dart';
import 'package:dart_finanzas/models/modelos.dart' as m;

// Importar pantallas individuales
import 'package:dart_finanzas/screens/vault_screen.dart';
import 'package:dart_finanzas/screens/debt_simulator_screen.dart';
import 'package:dart_finanzas/screens/ledger_screen.dart';
import 'package:dart_finanzas/screens/transaction_drawer.dart';

// Importar sub-componentes modulares del Dashboard
import 'package:dart_finanzas/components/header_hud.dart';
import 'package:dart_finanzas/components/net_worth_hud.dart';
import 'package:dart_finanzas/components/reserves_sidebar.dart';
import 'package:dart_finanzas/components/cash_flow_trend.dart';
import 'package:dart_finanzas/components/installments_amortization.dart';
import 'package:dart_finanzas/components/budgets_panel.dart';
import 'package:dart_finanzas/components/upcoming_payments.dart';

/// SCREEN: ZENITH LEDGER NAVIGATION SHELL
/// Responsive structural shell.
/// Desktop: Left Navigation Sidebar + Active Screen Viewport (cohesive single-page experience).
/// Mobile: Seamless BottomNavigationBar to toggle between functional modules.
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  late Future<void> _initProcess;

  @override
  void initState() {
    super.initState();
    _initProcess = _arrancarSistema();
  }

  Future<void> _arrancarSistema() async {
    final dataService = context.read<DataService>();
    await dataService.inicializar();
    
    // Si hay sesión guardada en memoria, disparamos una sincronización asíncrona en caliente
    if (dataService.estaLogueado) {
      await dataService.descargarDeltasDesdeWorker();
    }
  }

  int _activeScreenIndex = 0; // 0: Dashboard, 1: Bóveda, 2: Deudas, 3: Transacciones, 4: Nuevo
  int _selectedMonthIndex = 1; // Mayo
  final List<String> _months = ['Abril', 'Mayo', 'Junio'];

  @override
  Widget build(BuildContext context) {
    final dataService = Provider.of<DataService>(context);
    final engine = Provider.of<FinancialEngine>(context);

    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final double width = constraints.maxWidth;
            final bool isDesktop = width >= 1024;

            // Retornar pantalla activa en base al índice
            Widget activeScreenContent;
            switch (_activeScreenIndex) {
              case 0:
                activeScreenContent = _buildCohesiveDashboard(width, dataService, engine);
                break;
              case 1:
                activeScreenContent = const VaultScreen();
                break;
              case 2:
                activeScreenContent = const DebtSimulatorScreen();
                break;
              case 3:
                activeScreenContent = const LedgerScreen(isPanel: true);
                break;
              case 4:
                activeScreenContent = const TransactionDrawer(isPanel: true);
                break;
              default:
                activeScreenContent = _buildCohesiveDashboard(width, dataService, engine);
            }            // Envolver la pantalla activa en una transición suave acelerada por GPU
            final animatedViewport = AnimatedSwitcher(
              duration: const Duration(milliseconds: 320),
              switchInCurve: Curves.easeOutCubic,
              switchOutCurve: Curves.easeInCubic,
              transitionBuilder: (Widget child, Animation<double> animation) {
                final slideIn = Tween<Offset>(
                  begin: const Offset(0.08, 0.0),
                  end: Offset.zero,
                ).animate(animation);
                return FadeTransition(
                  opacity: animation,
                  child: SlideTransition(
                    position: slideIn,
                    child: child,
                  ),
                );
              },
              child: KeyedSubtree(
                key: ValueKey<int>(_activeScreenIndex),
                child: activeScreenContent,
              ),
            );

            if (isDesktop) {
              // DESKTOP RESPONSIVE LAYOUT: Fixed Left Sidebar + Main Content Viewport
              return Row(
                children: [
                  // FIXED LEFT NAVIGATION SIDEBAR
                  _buildLeftNavigationSidebar(),
                  Container(width: 1.2, color: ZenithTheme.border),
                  // MAIN CONTENT VIEWPORT
                  Expanded(
                    child: Container(
                      color: ZenithTheme.background,
                      child: animatedViewport,
                    ),
                  ),
                ],
              );
            } else {
              // MOBILE RESPONSIVE LAYOUT: Screen Content + Premium Floating Dock
              return Scaffold(
                extendBody: true, // Permite que el cuerpo fluya bajo el dock flotante translúcido
                body: animatedViewport,
                bottomNavigationBar: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16.0, 0.0, 16.0, 12.0),
                    child: Container(
                      height: 72,
                      decoration: BoxDecoration(
                        color: ZenithTheme.cardBg.withValues(alpha: 0.85),
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: ZenithTheme.border.withValues(alpha: 0.15)),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.35),
                            blurRadius: 20,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(24),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            _buildDockItem(0, Icons.dashboard_rounded, 'Resumen'),
                            _buildDockItem(1, Icons.account_balance_wallet_rounded, 'Bóveda'),
                            _buildDockItem(2, Icons.calculate_rounded, 'Deudas'),
                            _buildDockItem(3, Icons.receipt_long_rounded, 'Ledger'),
                            _buildDockItem(4, Icons.add_circle_outline_rounded, 'Nuevo'),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }
          },
        ),
      ),
    );
  }

  Widget _buildDockItem(int index, IconData icon, String label) {
    final bool isSelected = _activeScreenIndex == index;
    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          setState(() {
            _activeScreenIndex = index;
          });
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedScale(
              scale: isSelected ? 1.15 : 1.0,
              duration: const Duration(milliseconds: 250),
              curve: Curves.elasticOut,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeInOut,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                decoration: BoxDecoration(
                  color: isSelected ? ZenithTheme.primary.withValues(alpha: 0.15) : Colors.transparent,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(
                  icon,
                  color: isSelected ? ZenithTheme.primary : ZenithTheme.textSecondary.withValues(alpha: 0.7),
                  size: 24,
                ),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: ZenithTheme.labelSmall.copyWith(
                fontSize: 10,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                color: isSelected ? ZenithTheme.primary : ZenithTheme.textSecondary.withValues(alpha: 0.7),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- WIDGET: FIXED LEFT NAVIGATION SIDEBAR ---

  Widget _buildLeftNavigationSidebar() {
    return Container(
      width: 280,
      color: ZenithTheme.cardBg,
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Logo & Name
          Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: const BoxDecoration(
                  gradient: ZenithTheme.primaryGradient,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.account_balance_rounded, color: Colors.white, size: 18),
              ),
              const SizedBox(width: 12),
              Text(
                'Zenith Ledger',
                style: ZenithTheme.titleLarge.copyWith(fontSize: 18, fontWeight: FontWeight.w900),
              ),
            ],
          ),
          const SizedBox(height: 48),

          // Navigation Links
          _buildSidebarNavItem('Dashboard', Icons.dashboard_rounded, 0),
          const SizedBox(height: 12),
          _buildSidebarNavItem('Mi Bóveda', Icons.account_balance_wallet_rounded, 1),
          const SizedBox(height: 12),
          _buildSidebarNavItem('Simulador de Deudas', Icons.calculate_rounded, 2),
          const SizedBox(height: 12),
          _buildSidebarNavItem('Historial Ledger', Icons.receipt_long_rounded, 3),
          const SizedBox(height: 12),
          _buildSidebarNavItem('Nueva Transacción', Icons.add_circle_outline_rounded, 4),

          const Spacer(),

          // Connection status
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: ZenithTheme.cardBgLight,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: ZenithTheme.border),
            ),
            child: Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(color: ZenithTheme.success, shape: BoxShape.circle),
                ),
                const SizedBox(width: 10),
                Text(
                  'Cloudflare D1 En Línea',
                  style: ZenithTheme.labelSmall.copyWith(fontSize: 10, color: ZenithTheme.success),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSidebarNavItem(String label, IconData icon, int targetIndex) {
    final bool isSelected = _activeScreenIndex == targetIndex;
    return GestureDetector(
      onTap: () {
        setState(() {
          _activeScreenIndex = targetIndex;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: isSelected ? ZenithTheme.primary.withValues(alpha: 0.12) : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
          border: isSelected ? Border.all(color: ZenithTheme.primary.withValues(alpha: 0.25)) : null,
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: isSelected ? ZenithTheme.primary : ZenithTheme.textSecondary,
              size: 20,
            ),
            const SizedBox(width: 14),
            Text(
              label,
              style: ZenithTheme.bodyLarge.copyWith(
                color: isSelected ? ZenithTheme.textPrimary : ZenithTheme.textSecondary,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- WIDGET: COHESIVE SINGLE-PAGE DASHBOARD VIEW ---

  Widget _buildCohesiveDashboard(double width, DataService dataService, FinancialEngine engine) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1440),
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.all(32.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // 1. HEADER HUD
                HeaderHUD(
                  selectedMonthIndex: _selectedMonthIndex,
                  months: _months,
                  onMonthChanged: (index) {
                    setState(() {
                      _selectedMonthIndex = index;
                    });
                  },
                ),
                const SizedBox(height: 28),

                // 2. PANÓPTICO PATRIMONIAL GRID (Networth HUD + reserves sidebar)
                _buildPanopticoGrid(width, dataService, engine),
                const SizedBox(height: 28),

                // 3. TENDENCIA LINEAL: Spline component
                CashFlowTrend(width: width),
                const SizedBox(height: 28),

                // 4. BLOQUE OPERATIVO INFERIOR: modularized subdivisions
                _buildBottomOperationsGrid(width, dataService, engine),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // --- PANÓPTICO PATRIMONIAL GRID FOR COHESIVE VIEW ---

  Widget _buildPanopticoGrid(double width, DataService dataService, FinancialEngine engine) {
    final bool isDesktop = width >= 1200;

    return ValueListenableBuilder<List<m.Transaccion>>(
      valueListenable: dataService.transaccionesList,
      builder: (context, transacciones, _) {
        return ValueListenableBuilder<List<m.Cuenta>>(
          valueListenable: dataService.cuentasList,
          builder: (context, cuentas, _) {
            final netWorth = engine.netWorth;
            final liquidez = dataService.totalLiquidezPEN();
            final deuda = dataService.totalDeudaTCPEN();

            // Calcular gastos reales del mes
            double gastosMes = 0.0;
            for (final tx in transacciones) {
              if (tx.tipo == 2 && tx.estado == 1) {
                gastosMes += tx.monto;
              }
            }

            if (isDesktop) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 8,
                    child: NetWorthHUD(
                      netWorth: netWorth,
                      liquidez: liquidez,
                      deuda: deuda,
                      gastosMes: gastosMes,
                      width: width,
                    ),
                  ),
                  const SizedBox(width: 24),
                  Expanded(
                    flex: 4,
                    child: ReservesSidebar(cuentas: cuentas),
                  ),
                ],
              );
            } else {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  NetWorthHUD(
                    netWorth: netWorth,
                    liquidez: liquidez,
                    deuda: deuda,
                    gastosMes: gastosMes,
                    width: width,
                  ),
                  const SizedBox(height: 24),
                  ReservesSidebar(cuentas: cuentas),
                ],
              );
            }
          },
        );
      },
    );
  }

  // --- BLOQUE OPERATIVO INFERIOR GRID FOR COHESIVE VIEW ---

  Widget _buildBottomOperationsGrid(double width, DataService dataService, FinancialEngine engine) {
    final bool isDesktop = width >= 1024;
    final activeCuotas = engine.comprasEnCuotas;
    final liquidAccounts = dataService.cuentas().where((c) => c.tipo != 5 && c.eliminadoEn == null && !c.archivada).toList();

    final cuotasSection = InstallmentsAmortization(
      activeCuotas: activeCuotas,
      liquidAccounts: liquidAccounts,
      engine: engine,
    );

    const budgetsSection = BudgetsPanel();
    const upcomingSection = UpcomingPayments();

    if (isDesktop) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: cuotasSection),
          const SizedBox(width: 24),
          Expanded(child: budgetsSection),
          const SizedBox(width: 24),
          Expanded(child: upcomingSection),
        ],
      );
    } else {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          cuotasSection,
          const SizedBox(height: 28),
          budgetsSection,
          const SizedBox(height: 28),
          upcomingSection,
        ],
      );
    }
  }
}
