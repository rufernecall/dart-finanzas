import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:dart_finanzas/theme/zenith_theme.dart';
import 'package:dart_finanzas/services/data_service.dart';
import 'package:dart_finanzas/models/modelos.dart' as m;

/// SCREEN: BOVEDA (ACCOUNTS VAULT)
/// Muestra saldos liquidos, lineas de credito consolidadas, deudas de tarjetas y cuentas
/// en formato Bento Grid de alta fidelidad visual Zenith.
class VaultScreen extends StatelessWidget {
  const VaultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dataService = Provider.of<DataService>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('Mi Bóveda', style: ZenithTheme.titleMedium),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: ZenithTheme.textPrimary, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_rounded, color: ZenithTheme.textPrimary, size: 28),
            onPressed: () => _mostrarModalNuevaCuenta(context, dataService),
          ),
        ],
      ),
      body: SafeArea(
        child: ValueListenableBuilder<List<m.Cuenta>>(
          valueListenable: dataService.cuentasList,
          builder: (context, cuentas, _) {
            // Filtrar cuentas activas
            final activeCuentas = cuentas.where((c) => c.eliminadoEn == null && !c.archivada).toList();

            // Calcular agregados de lineas de credito y deudas
            double lineaTotal = 0.0;
            double deudaConsolidadaPEN = 0.0;
            double deudaConsolidadaUSD = 0.0;

            for (final c in activeCuentas) {
              if (c.tipo == 5) { // Tarjeta / Préstamo Pasivo
                lineaTotal += c.lineaCredito;
                deudaConsolidadaPEN += c.deudaPEN;
                deudaConsolidadaUSD += c.deudaUSD;
              }
            }

            final double usoPorcentaje = lineaTotal > 0 ? (deudaConsolidadaPEN / lineaTotal) : 0.0;

            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // 1. KPI CARD: LÍNEA DE CRÉDITO TOTAL & USO
                    _buildCreditLimitCard(lineaTotal, usoPorcentaje),
                    const SizedBox(height: 16),

                    // 2. DETALLE DE DEUDAS PEN/USD
                    _buildDeudaDetalleCard(deudaConsolidadaPEN, deudaConsolidadaUSD),
                    const SizedBox(height: 24),

                    // 3. TUS TARJETAS Y CUENTAS
                    Text('Tus Cuentas & Tarjetas', style: ZenithTheme.titleMedium.copyWith(fontSize: 18)),
                    const SizedBox(height: 16),

                    if (activeCuentas.isEmpty)
                      Container(
                        padding: const EdgeInsets.symmetric(vertical: 32),
                        alignment: Alignment.center,
                        decoration: ZenithTheme.cardDecoration,
                        child: Text('No tienes cuentas registradas', style: ZenithTheme.bodyMedium),
                      )
                    else
                      ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: activeCuentas.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          final c = activeCuentas[index];
                          return _buildAccountItem(c);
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

  // --- COMPONENTES VISUALES ---

  Widget _buildCreditLimitCard(double total, double usoPorcentaje) {
    final usoVal = (usoPorcentaje * 100).toStringAsFixed(0);
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: ZenithTheme.cardDecoration.copyWith(
        gradient: LinearGradient(
          colors: [ZenithTheme.cardBg, ZenithTheme.cardBgLight.withOpacity(0.5)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Línea de Crédito Total', style: ZenithTheme.bodyMedium),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: ZenithTheme.primary.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '$usoVal% Uso',
                  style: ZenithTheme.labelSmall.copyWith(color: ZenithTheme.primary),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'S/ ${total.toStringAsFixed(2)}',
            style: ZenithTheme.amountBig,
          ),
        ],
      ),
    );
  }

  Widget _buildDeudaDetalleCard(double pen, double usd) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: ZenithTheme.cardDecoration,
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Total Deuda PEN', style: ZenithTheme.bodyMedium),
                const SizedBox(height: 6),
                Text(
                  'S/ ${pen.toStringAsFixed(2)}',
                  style: ZenithTheme.titleMedium.copyWith(color: ZenithTheme.danger),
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
                  Text('Total Deuda USD', style: ZenithTheme.bodyMedium),
                  const SizedBox(height: 6),
                  Text(
                    '\$ ${usd.toStringAsFixed(2)}',
                    style: ZenithTheme.titleMedium.copyWith(color: ZenithTheme.danger),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAccountItem(m.Cuenta c) {
    final isCredit = c.tipo == 5;
    final accentColor = isCredit ? ZenithTheme.danger : ZenithTheme.success;
    
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: ZenithTheme.cardDecoration.copyWith(
        color: ZenithTheme.cardBg.withOpacity(0.7),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: accentColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              isCredit ? Icons.credit_card_rounded : Icons.account_balance_wallet_rounded,
              color: accentColor,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(c.nombre, style: ZenithTheme.bodyLarge.copyWith(fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(
                  isCredit ? 'Línea: S/ ${c.lineaCredito.toStringAsFixed(2)}' : 'Cuenta de Débito',
                  style: ZenithTheme.bodyMedium.copyWith(fontSize: 12),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${c.moneda} ${isCredit ? c.deudaTotal.toStringAsFixed(2) : c.saldoActual.toStringAsFixed(2)}',
                style: ZenithTheme.bodyLarge.copyWith(
                  fontWeight: FontWeight.w900,
                  color: isCredit ? ZenithTheme.textPrimary : ZenithTheme.success,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                isCredit ? 'Deuda' : 'Saldo',
                style: ZenithTheme.labelSmall.copyWith(fontSize: 10),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // --- MODAL DE NUEVA CUENTA ---

  void _mostrarModalNuevaCuenta(BuildContext context, DataService data) {
    final nombreCtrl = TextEditingController();
    final lineaCtrl = TextEditingController();
    final deudaCtrl = TextEditingController();
    final saldoCtrl = TextEditingController();
    int activeTipo = 2; // Default Ahorros (2)

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: ZenithTheme.background,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: EdgeInsets.only(
                left: 24,
                right: 24,
                top: 24,
                bottom: MediaQuery.of(context).viewInsets.bottom + 24,
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Center(
                      child: Container(
                        width: 40,
                        height: 5,
                        decoration: BoxDecoration(
                          color: ZenithTheme.border,
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text('Agregar Cuenta o Tarjeta', style: ZenithTheme.titleMedium),
                    const SizedBox(height: 20),

                    // Tipo Selector
                    Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () => setModalState(() => activeTipo = 2),
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              decoration: BoxDecoration(
                                color: activeTipo == 2 ? ZenithTheme.success.withOpacity(0.15) : Colors.transparent,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: activeTipo == 2 ? ZenithTheme.success : ZenithTheme.border,
                                  width: 1,
                                ),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                'Ahorros / Débito',
                                style: ZenithTheme.bodyMedium.copyWith(
                                  color: activeTipo == 2 ? ZenithTheme.textPrimary : ZenithTheme.textSecondary,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: GestureDetector(
                            onTap: () => setModalState(() => activeTipo = 5),
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              decoration: BoxDecoration(
                                color: activeTipo == 5 ? ZenithTheme.danger.withOpacity(0.15) : Colors.transparent,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: activeTipo == 5 ? ZenithTheme.danger : ZenithTheme.border,
                                  width: 1,
                                ),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                'Crédito',
                                style: ZenithTheme.bodyMedium.copyWith(
                                  color: activeTipo == 5 ? ZenithTheme.textPrimary : ZenithTheme.textSecondary,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Nombre
                    TextField(
                      controller: nombreCtrl,
                      style: ZenithTheme.bodyLarge,
                      decoration: InputDecoration(
                        hintText: 'Ej. Sueldo Interbank o Visa Signature',
                        hintStyle: ZenithTheme.bodyMedium,
                        labelText: 'Nombre de la Cuenta',
                        labelStyle: ZenithTheme.bodyMedium,
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: const BorderSide(color: ZenithTheme.border),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: const BorderSide(color: ZenithTheme.primary),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    if (activeTipo == 2) ...[
                      // Saldo
                      TextField(
                        controller: saldoCtrl,
                        style: ZenithTheme.bodyLarge,
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        decoration: InputDecoration(
                          hintText: '0.00',
                          hintStyle: ZenithTheme.bodyMedium,
                          labelText: 'Saldo Inicial',
                          labelStyle: ZenithTheme.bodyMedium,
                          suffixText: 'PEN',
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: const BorderSide(color: ZenithTheme.border),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: const BorderSide(color: ZenithTheme.primary),
                          ),
                        ),
                      ),
                    ] else ...[
                      // Linea de Credito
                      TextField(
                        controller: lineaCtrl,
                        style: ZenithTheme.bodyLarge,
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        decoration: InputDecoration(
                          hintText: '0.00',
                          hintStyle: ZenithTheme.bodyMedium,
                          labelText: 'Línea de Crédito',
                          labelStyle: ZenithTheme.bodyMedium,
                          suffixText: 'PEN',
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: const BorderSide(color: ZenithTheme.border),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: const BorderSide(color: ZenithTheme.primary),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      // Deuda
                      TextField(
                        controller: deudaCtrl,
                        style: ZenithTheme.bodyLarge,
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        decoration: InputDecoration(
                          hintText: '0.00',
                          hintStyle: ZenithTheme.bodyMedium,
                          labelText: 'Deuda Inicial',
                          labelStyle: ZenithTheme.bodyMedium,
                          suffixText: 'PEN',
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: const BorderSide(color: ZenithTheme.border),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: const BorderSide(color: ZenithTheme.primary),
                          ),
                        ),
                      ),
                    ],
                    const SizedBox(height: 24),

                    // Guardar
                    ElevatedButton(
                      onPressed: () {
                        final nombre = nombreCtrl.text.trim();
                        if (nombre.isEmpty) return;

                        double saldo = 0.0;
                        double linea = 0.0;
                        double deuda = 0.0;

                        if (activeTipo == 2) {
                          saldo = double.tryParse(saldoCtrl.text) ?? 0.0;
                        } else {
                          linea = double.tryParse(lineaCtrl.text) ?? 0.0;
                          deuda = double.tryParse(deudaCtrl.text) ?? 0.0;
                        }

                        final newCta = m.Cuenta(
                          id: data.generarId(),
                          nombre: nombre,
                          icono: activeTipo == 5 ? 'credit_card' : 'wallet',
                          moneda: 'PEN',
                          tipo: activeTipo,
                          saldoActual: saldo,
                          saldoDisponible: activeTipo == 5 ? (linea - deuda) : saldo,
                          lineaCredito: linea,
                          deudaTotal: deuda,
                          deudaPEN: deuda,
                          deudaUSD: 0.0,
                          creadoEn: DateTime.now().toUtc().toIso8601String(),
                        );

                        final lista = List<m.Cuenta>.from(data.cuentasList.value);
                        lista.add(newCta);
                        data.cuentasList.value = lista;

                        Navigator.pop(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: ZenithTheme.primary,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      ),
                      child: Text(
                        'Guardar Cuenta',
                        style: ZenithTheme.bodyLarge.copyWith(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
