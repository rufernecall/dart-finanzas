import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:dart_finanzas/theme/zenith_theme.dart';
import 'package:dart_finanzas/services/data_service.dart';
import 'package:dart_finanzas/models/modelos.dart' as m;

/// SCREEN: SIMULADOR DE DEUDAS
/// Permite visualizar límites de tarjetas de crédito, deudas consolidadas
/// y simular cuotas de financiamiento bajo el método de amortización francés.
class DebtSimulatorScreen extends StatefulWidget {
  const DebtSimulatorScreen({super.key});

  @override
  State<DebtSimulatorScreen> createState() => _DebtSimulatorScreenState();
}

class _DebtSimulatorScreenState extends State<DebtSimulatorScreen> {
  // Parámetros de Simulación de Cuotas
  double _montoSimulacion = 1500.0;
  int _cuotasSimulacion = 6;
  final double _tasaSimulacion = 45.2; // TCEA promedio predeterminada

  @override
  Widget build(BuildContext context) {
    final dataService = Provider.of<DataService>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('Simulador de Deudas', style: ZenithTheme.titleMedium),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: ZenithTheme.textPrimary, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: ValueListenableBuilder<List<m.Cuenta>>(
          valueListenable: dataService.cuentasList,
          builder: (context, cuentas, _) {
            // Filtrar cuentas de crédito (tipo 5)
            final tcList = cuentas.where((c) => c.tipo == 5 && c.eliminadoEn == null).toList();

            double deudaConsolidada = 0.0;
            for (final c in tcList) {
              deudaConsolidada += c.deudaPEN;
            }

            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // 1. CARD KPI CONSOLIDADO
                    _buildKPIHeader(deudaConsolidada),
                    const SizedBox(height: 24),

                    // 2. SIMULADOR INTERACTIVO
                    _buildInteractiveSimulator(),
                    const SizedBox(height: 24),

                    // 3. SECCIÓN DE TARJETAS DE CRÉDITO
                    Text('Tus Tarjetas de Crédito', style: ZenithTheme.titleMedium.copyWith(fontSize: 18)),
                    const SizedBox(height: 16),

                    if (tcList.isEmpty)
                      Container(
                        padding: const EdgeInsets.symmetric(vertical: 32),
                        alignment: Alignment.center,
                        decoration: ZenithTheme.cardDecoration,
                        child: Text('No tienes tarjetas de crédito registradas', style: ZenithTheme.bodyMedium),
                      )
                    else
                      ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: tcList.length,
                        separatorBuilder: (context, index) => const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          final tc = tcList[index];
                          return _buildCreditCardItem(tc);
                        },
                      ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  // --- SECCIONES WIDGETS ---

  Widget _buildKPIHeader(double deuda) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: ZenithTheme.cardDecoration,
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Deuda Consolidada', style: ZenithTheme.bodyMedium),
                const SizedBox(height: 8),
                Text(
                  'S/ ${deuda.toStringAsFixed(2)}',
                  style: ZenithTheme.titleLarge.copyWith(color: ZenithTheme.danger),
                ),
              ],
            ),
          ),
          Container(width: 1.2, height: 40, color: ZenithTheme.border),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(left: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('TCEA Promedio', style: ZenithTheme.bodyMedium),
                  const SizedBox(height: 8),
                  Text(
                    '45.2%',
                    style: ZenithTheme.titleLarge.copyWith(color: ZenithTheme.purple),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInteractiveSimulator() {
    // Cálculo de cuota mensual amortizada francesa básica:
    // R = P * [i * (1 + i)^n] / [(1 + i)^n - 1]
    final double tasaMensual = (_tasaSimulacion / 100) / 12;
    double cuotaMensual = 0.0;
    if (tasaMensual > 0) {
      cuotaMensual = _montoSimulacion * (tasaMensual * (MathUtils.pow(1 + tasaMensual, _cuotasSimulacion))) /
          (MathUtils.pow(1 + tasaMensual, _cuotasSimulacion) - 1);
    } else {
      cuotaMensual = _montoSimulacion / _cuotasSimulacion;
    }

    final totalPagar = cuotaMensual * _cuotasSimulacion;
    final intereses = totalPagar - _montoSimulacion;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: ZenithTheme.cardDecoration.copyWith(
        color: ZenithTheme.cardBgLight.withValues(alpha: 0.3),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.calculate_rounded, color: ZenithTheme.primary, size: 20),
              const SizedBox(width: 8),
              Text('Simulador de Compra a Cuotas', style: ZenithTheme.titleMedium.copyWith(fontSize: 16)),
            ],
          ),
          const SizedBox(height: 20),

          // Slider de Monto
          Text('Monto a financiar: S/ ${_montoSimulacion.toStringAsFixed(0)}', style: ZenithTheme.bodyLarge),
          Slider(
            value: _montoSimulacion,
            min: 500,
            max: 10000,
            divisions: 19,
            activeColor: ZenithTheme.primary,
            inactiveColor: ZenithTheme.border,
            onChanged: (val) {
              setState(() {
                _montoSimulacion = val;
              });
            },
          ),

          // Slider de Cuotas
          Text('Número de cuotas: $_cuotasSimulacion meses', style: ZenithTheme.bodyLarge),
          Slider(
            value: _cuotasSimulacion.toDouble(),
            min: 3,
            max: 24,
            divisions: 7,
            activeColor: ZenithTheme.purple,
            inactiveColor: ZenithTheme.border,
            onChanged: (val) {
              setState(() {
                _cuotasSimulacion = val.round();
              });
            },
          ),
          const SizedBox(height: 16),

          // Resultados de Simulación
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: ZenithTheme.background,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: ZenithTheme.border),
            ),
            child: Column(
              children: [
                _buildSimulationResultRow('Cuota Estimada', 'S/ ${cuotaMensual.toStringAsFixed(2)}', ZenithTheme.success),
                const SizedBox(height: 8),
                _buildSimulationResultRow('Intereses Totales', 'S/ ${intereses.toStringAsFixed(2)}', ZenithTheme.danger),
                const SizedBox(height: 8),
                _buildSimulationResultRow('Total a Pagar', 'S/ ${totalPagar.toStringAsFixed(2)}', ZenithTheme.textPrimary),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSimulationResultRow(String label, String value, Color valueColor) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: ZenithTheme.bodyMedium),
        Text(
          value,
          style: ZenithTheme.bodyLarge.copyWith(fontWeight: FontWeight.bold, color: valueColor),
        ),
      ],
    );
  }

  Widget _buildCreditCardItem(m.Cuenta tc) {
    final double usoPorcentaje = tc.lineaCredito > 0 ? (tc.deudaPEN / tc.lineaCredito) : 0.0;
    final int usoInt = (usoPorcentaje * 100).round();

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: ZenithTheme.cardDecoration.copyWith(
        color: ZenithTheme.cardBg.withValues(alpha: 0.6),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(tc.nombre, style: ZenithTheme.bodyLarge.copyWith(fontWeight: FontWeight.bold)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: ZenithTheme.danger.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '$usoInt% Utilizado',
                  style: ZenithTheme.labelSmall.copyWith(color: ZenithTheme.danger, fontSize: 10),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Barra de Progreso de límite de crédito
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: usoPorcentaje,
              minHeight: 8,
              backgroundColor: ZenithTheme.border,
              valueColor: const AlwaysStoppedAnimation<Color>(ZenithTheme.danger),
            ),
          ),
          const SizedBox(height: 12),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Deuda: S/ ${tc.deudaPEN.toStringAsFixed(2)}',
                style: ZenithTheme.bodyMedium.copyWith(color: ZenithTheme.danger),
              ),
              Text(
                'Límite: S/ ${tc.lineaCredito.toStringAsFixed(2)}',
                style: ZenithTheme.bodyMedium,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Helper matemático rápido para evitar agregar dependencias complejas
class MathUtils {
  static double pow(double base, int exponent) {
    double result = 1.0;
    for (int i = 0; i < exponent; i++) {
      result *= base;
    }
    return result;
  }
}
