import 'package:flutter/material.dart';
import 'package:dart_finanzas/theme/zenith_theme.dart';
import 'package:dart_finanzas/services/data_service.dart';
import 'package:dart_finanzas/services/financial_engine.dart';
import 'package:dart_finanzas/models/modelos.dart' as m;

class InstallmentsAmortization extends StatelessWidget {
  final List<m.Transaccion> activeCuotas;
  final List<m.Cuenta> liquidAccounts;
  final FinancialEngine engine;

  const InstallmentsAmortization({
    super.key,
    required this.activeCuotas,
    required this.liquidAccounts,
    required this.engine,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Row(
            children: [
              const Icon(Icons.flash_on_rounded, color: ZenithTheme.textSecondary, size: 16),
              const SizedBox(width: 8),
              Text(
                'PAGOS EN CUOTAS',
                style: ZenithTheme.labelSmall.copyWith(
                  color: ZenithTheme.textSecondary,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.0,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        if (activeCuotas.isEmpty)
          Container(
            padding: const EdgeInsets.all(40),
            decoration: ZenithTheme.cardDecoration,
            alignment: Alignment.center,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.shield_rounded, color: ZenithTheme.success, size: 36),
                const SizedBox(height: 12),
                Text(
                  'Todo Pagado',
                  style: ZenithTheme.bodyLarge.copyWith(fontWeight: FontWeight.bold, color: ZenithTheme.textPrimary),
                ),
              ],
            ),
          )
        else
          Column(
            children: List.generate(activeCuotas.length > 3 ? 3 : activeCuotas.length, (index) {
              final c = activeCuotas[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: ZenithTheme.cardDecoration,
                  child: _buildCuotaItem(context, c),
                ),
              );
            }),
          ),
      ],
    );
  }

  Widget _buildCuotaItem(BuildContext context, m.Transaccion tx) {
    final config = tx.configCuotas!;
    final double prog = config.cuotasPagadas / config.cuotasTotales;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tx.descripcion,
                    style: ZenithTheme.bodyLarge.copyWith(fontWeight: FontWeight.bold),
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                        decoration: BoxDecoration(
                          color: ZenithTheme.primary.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          'Cuota ${config.cuotasPagadas + 1} de ${config.cuotasTotales}',
                          style: ZenithTheme.labelSmall.copyWith(
                            color: ZenithTheme.primary,
                            fontSize: 9,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'S/ ${config.montoCuota.toStringAsFixed(2)}',
                        style: ZenithTheme.bodyMedium.copyWith(
                          color: ZenithTheme.textPrimary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Botón de Abono Rápido
            GestureDetector(
              onTap: () => _mostrarConfirmacionAbono(context, tx),
              child: Container(
                width: 40,
                height: 40,
                decoration: const BoxDecoration(
                  color: ZenithTheme.primary,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.check_rounded, color: ZenithTheme.textPrimary, size: 20),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: prog,
            minHeight: 6,
            backgroundColor: ZenithTheme.border,
            valueColor: const AlwaysStoppedAnimation<Color>(ZenithTheme.primary),
          ),
        ),
      ],
    );
  }

  void _mostrarConfirmacionAbono(BuildContext context, m.Transaccion txCompra) {
    m.Cuenta? selectedAccount = liquidAccounts.isNotEmpty ? liquidAccounts.first : null;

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
                  Text('Confirmar Pago', style: ZenithTheme.titleMedium),
                  const SizedBox(height: 20),

                  // Caja de Valor de la Cuota
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
                    decoration: BoxDecoration(
                      color: ZenithTheme.cardBg,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: ZenithTheme.border),
                    ),
                    alignment: Alignment.center,
                    child: Column(
                      children: [
                        Text(
                          'Valor de la Cuota',
                          style: ZenithTheme.labelSmall.copyWith(color: ZenithTheme.textSecondary),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'S/ ${txCompra.configCuotas!.montoCuota.toStringAsFixed(2)}',
                          style: ZenithTheme.amountBig.copyWith(fontWeight: FontWeight.w900, fontSize: 44),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.arrow_upward_rounded, color: ZenithTheme.success, size: 14),
                            const SizedBox(width: 4),
                            Text(
                              'Línea de Crédito liberada',
                              style: ZenithTheme.labelSmall.copyWith(color: ZenithTheme.success, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Al pagar, se restaurará tu límite disponible en la tarjeta.',
                          style: ZenithTheme.bodyMedium.copyWith(fontSize: 10),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Selector de Cuenta de Origen
                  Text(
                    'Pagar desde esta fuente',
                    style: ZenithTheme.labelSmall.copyWith(color: ZenithTheme.textSecondary, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  if (liquidAccounts.isEmpty)
                    Text('No hay cuentas de debito disponibles', style: ZenithTheme.bodyMedium.copyWith(color: ZenithTheme.danger))
                  else
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: ZenithTheme.cardBg,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: ZenithTheme.border),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<m.Cuenta>(
                          value: selectedAccount,
                          dropdownColor: ZenithTheme.cardBg,
                          isExpanded: true,
                          style: ZenithTheme.bodyLarge,
                          items: liquidAccounts.map((c) {
                            return DropdownMenuItem<m.Cuenta>(
                              value: c,
                              child: Text('${c.nombre} (S/ ${c.saldoActual.toStringAsFixed(2)})'),
                            );
                          }).toList(),
                          onChanged: (val) {
                            setModalState(() {
                              selectedAccount = val;
                            });
                          },
                        ),
                      ),
                    ),
                  const SizedBox(height: 28),

                  // Botón Confirmar
                  ElevatedButton(
                    onPressed: selectedAccount == null
                        ? null
                        : () async {
                            try {
                              await engine.abonarACuota(
                                txCompra,
                                txCompra.configCuotas!.montoCuota,
                                selectedAccount,
                              );
                              if (context.mounted) {
                                Navigator.pop(context);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('Pago de cuota de ${txCompra.descripcion} realizado con éxito.'),
                                    backgroundColor: ZenithTheme.success,
                                    behavior: SnackBarBehavior.floating,
                                  ),
                                );
                              }
                            } catch (e) {
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('Error: ${e.toString()}'),
                                    backgroundColor: ZenithTheme.danger,
                                    behavior: SnackBarBehavior.floating,
                                  ),
                                );
                              }
                            }
                          },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ZenithTheme.primary,
                      padding: const EdgeInsets.symmetric(vertical: 18),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      elevation: 0,
                    ),
                    child: Text(
                      'Pagar Ahora',
                      style: ZenithTheme.bodyLarge.copyWith(fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
