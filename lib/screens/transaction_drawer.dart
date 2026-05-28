import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:dart_finanzas/theme/zenith_theme.dart';
import 'package:dart_finanzas/services/data_service.dart';
import 'package:dart_finanzas/services/financial_engine.dart';
import 'package:dart_finanzas/models/modelos.dart' as m;

/// SCREEN: NUEVA TRANSACCIÓN (TRANSACTION DRAWER PANEL)
class TransactionDrawer extends StatefulWidget {
  final bool isPanel;

  const TransactionDrawer({super.key, this.isPanel = false});

  @override
  State<TransactionDrawer> createState() => _TransactionDrawerState();
}

class _TransactionDrawerState extends State<TransactionDrawer> {
  final TextEditingController _descCtrl = TextEditingController();
  final TextEditingController _montoCtrl = TextEditingController();
  int _activeTipoTx = 2; // 2 = Gasto, 1 = Ingreso, 3 = Traslado
  String _selectedMoneda = 'PEN';
  m.Cuenta? _selectedCuentaOrigen;

  @override
  Widget build(BuildContext context) {
    final dataService = Provider.of<DataService>(context);
    final engine = Provider.of<FinancialEngine>(context);

    return Scaffold(
      appBar: widget.isPanel
          ? null
          : AppBar(
              title: Text('Nueva Transacción', style: ZenithTheme.titleMedium),
              leading: Navigator.canPop(context)
                  ? IconButton(
                      icon: const Icon(Icons.arrow_back_ios_new_rounded, color: ZenithTheme.textPrimary, size: 20),
                      onPressed: () => Navigator.pop(context),
                    )
                  : null,
            ),
      body: SafeArea(
        child: ValueListenableBuilder<List<m.Cuenta>>(
          valueListenable: dataService.cuentasList,
          builder: (context, cuentas, _) {
            final liquidAccounts = cuentas.where((c) => c.tipo != 5 && c.eliminadoEn == null && !c.archivada).toList();

            if (_selectedCuentaOrigen == null && liquidAccounts.isNotEmpty) {
              _selectedCuentaOrigen = liquidAccounts.first;
            }

            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Registra tus movimientos en tiempo real',
                      style: ZenithTheme.bodyMedium,
                      textAlign: widget.isPanel ? TextAlign.start : TextAlign.center,
                    ),
                    const SizedBox(height: 24),

                    // Selector de Tipo de Movimiento (Tab bar)
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: ZenithTheme.cardBg,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: ZenithTheme.border),
                      ),
                      child: Row(
                        children: [
                          Expanded(child: _buildTxTypeTabItem('Gasto', 2, ZenithTheme.danger)),
                          Expanded(child: _buildTxTypeTabItem('Ingreso', 1, ZenithTheme.success)),
                          Expanded(child: _buildTxTypeTabItem('Traslado', 3, ZenithTheme.primary)),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Campo de Descripción
                    TextField(
                      controller: _descCtrl,
                      style: ZenithTheme.bodyLarge,
                      decoration: InputDecoration(
                        hintText: 'Ej. Supermercado Wong',
                        labelText: 'Descripción',
                        labelStyle: ZenithTheme.bodyMedium,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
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

                    // Campo de Monto y Moneda
                    Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: TextField(
                            controller: _montoCtrl,
                            style: ZenithTheme.bodyLarge,
                            keyboardType: const TextInputType.numberWithOptions(decimal: true),
                            decoration: InputDecoration(
                              hintText: '0.00',
                              labelText: 'Monto',
                              labelStyle: ZenithTheme.bodyMedium,
                              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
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
                        ),
                        const SizedBox(width: 12),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(
                            color: ZenithTheme.cardBg,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: ZenithTheme.border),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              value: _selectedMoneda,
                              dropdownColor: ZenithTheme.cardBg,
                              style: ZenithTheme.bodyLarge.copyWith(fontWeight: FontWeight.bold),
                              items: const [
                                DropdownMenuItem(value: 'PEN', child: Text('PEN')),
                                DropdownMenuItem(value: 'USD', child: Text('USD')),
                              ],
                              onChanged: (val) {
                                if (val != null) {
                                  setState(() => _selectedMoneda = val);
                                }
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Selector de Cuenta de Origen
                    Text(
                      'Cuenta de Origen',
                      style: ZenithTheme.labelSmall.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    if (liquidAccounts.isEmpty)
                      Text(
                        'No hay cuentas líquidas disponibles',
                        style: ZenithTheme.bodyMedium.copyWith(color: ZenithTheme.danger),
                      )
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
                            value: _selectedCuentaOrigen,
                            dropdownColor: ZenithTheme.cardBg,
                            isExpanded: true,
                            style: ZenithTheme.bodyLarge.copyWith(fontSize: 14),
                            items: liquidAccounts.map((c) {
                              return DropdownMenuItem<m.Cuenta>(
                                value: c,
                                child: Text('${c.nombre} (S/ ${c.saldoActual.toStringAsFixed(0)})'),
                              );
                            }).toList(),
                            onChanged: (val) {
                              setState(() => _selectedCuentaOrigen = val);
                            },
                          ),
                        ),
                      ),
                    const SizedBox(height: 32),

                    // Botón Registrar
                    ElevatedButton(
                      onPressed: () async {
                        final desc = _descCtrl.text.trim();
                        final monto = double.tryParse(_montoCtrl.text) ?? 0.0;

                        if (desc.isEmpty || monto <= 0) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Por favor completa todos los campos con montos válidos.')),
                          );
                          return;
                        }

                        final tx = m.Transaccion(
                          id: dataService.generarId(),
                          tipo: _activeTipoTx,
                          monto: monto,
                          moneda: _selectedMoneda,
                          descripcion: desc,
                          fecha: 'Hoy, 24 de Octubre',
                          idCuentaOrigen: _selectedCuentaOrigen?.id,
                          estado: 1, // PROCESADO
                          creadoEn: DateTime.now().toUtc().toIso8601String(),
                        );

                        try {
                          await engine.procesarOperacion(tx);
                          _descCtrl.clear();
                          _montoCtrl.clear();
                          if (mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Transacción "$desc" registrada con éxito.'),
                                backgroundColor: ZenithTheme.success,
                              ),
                            );
                          }
                        } catch (e) {
                          if (mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Error: ${e.toString()}'),
                                backgroundColor: ZenithTheme.danger,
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
                        'Registrar Transacción',
                        style: ZenithTheme.bodyLarge.copyWith(fontWeight: FontWeight.bold),
                      ),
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

  Widget _buildTxTypeTabItem(String label, int tipo, Color activeColor) {
    final isSelected = _activeTipoTx == tipo;
    return GestureDetector(
      onTap: () => setState(() => _activeTipoTx = tipo),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? ZenithTheme.cardBgLight : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: isSelected ? Border.all(color: activeColor.withValues(alpha: 0.5)) : null,
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: ZenithTheme.labelSmall.copyWith(
            color: isSelected ? ZenithTheme.textPrimary : ZenithTheme.textSecondary,
            fontWeight: FontWeight.bold,
            fontSize: 11,
          ),
        ),
      ),
    );
  }
}
