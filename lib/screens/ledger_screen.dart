import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:dart_finanzas/theme/zenith_theme.dart';
import 'package:dart_finanzas/services/data_service.dart';
import 'package:dart_finanzas/services/financial_engine.dart';
import 'package:dart_finanzas/models/modelos.dart' as m;

/// SCREEN: TRANSACCIONES (LEDGER VIEW)
/// displays a scrollable list of recent transactions grouped by date.
class LedgerScreen extends StatefulWidget {
  final bool isPanel; // If used as a modular dashboard panel

  const LedgerScreen({super.key, this.isPanel = false});

  @override
  State<LedgerScreen> createState() => _LedgerScreenState();
}

class _LedgerScreenState extends State<LedgerScreen> {
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final dataService = Provider.of<DataService>(context);
    final engine = Provider.of<FinancialEngine>(context);

    return Scaffold(
      appBar: widget.isPanel
          ? null
          : AppBar(
              title: Text('Transacciones', style: ZenithTheme.titleMedium),
              leading: Navigator.canPop(context)
                  ? IconButton(
                      icon: const Icon(Icons.arrow_back_ios_new_rounded, color: ZenithTheme.textPrimary, size: 20),
                      onPressed: () => Navigator.pop(context),
                    )
                  : null,
            ),
      body: SafeArea(
        child: ValueListenableBuilder<List<m.Transaccion>>(
          valueListenable: dataService.transaccionesList,
          builder: (context, transacciones, _) {
            // Filtrar transacciones procesadas (estado == 1) y por búsqueda
            final filteredList = transacciones.where((tx) {
              final matchesSearch = tx.descripcion.toLowerCase().contains(_searchQuery.toLowerCase()) ||
                  (tx.idCategoria?.toLowerCase().contains(_searchQuery.toLowerCase()) ?? false);
              return tx.estado == 1 && matchesSearch;
            }).toList();

            // Calcular ingresos y egresos
            double ingresos = 0.0;
            double egresos = 0.0;
            for (final tx in filteredList) {
              if (tx.tipo == 1) {
                ingresos += tx.monto;
              } else if (tx.tipo == 2) {
                egresos += tx.monto;
              }
            }

            return Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Buscador Bento
                  TextField(
                    style: ZenithTheme.bodyLarge,
                    onChanged: (val) => setState(() => _searchQuery = val),
                    decoration: InputDecoration(
                      hintText: 'Buscar transacciones...',
                      hintStyle: ZenithTheme.bodyMedium,
                      prefixIcon: const Icon(Icons.search_rounded, color: ZenithTheme.textSecondary),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: const BorderSide(color: ZenithTheme.border),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: const BorderSide(color: ZenithTheme.primary),
                      ),
                      fillColor: ZenithTheme.cardBg,
                      filled: true,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Resumen de Flujo
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: ZenithTheme.cardDecoration,
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text('INGRESOS', style: ZenithTheme.labelSmall.copyWith(fontSize: 10)),
                              const SizedBox(height: 6),
                              Text(
                                '+ S/ ${ingresos.toStringAsFixed(2)}',
                                style: ZenithTheme.bodyLarge.copyWith(color: ZenithTheme.success, fontWeight: FontWeight.bold, fontSize: 16),
                              ),
                            ],
                          ),
                        ),
                        Container(width: 1.2, height: 32, color: ZenithTheme.border),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text('GASTOS', style: ZenithTheme.labelSmall.copyWith(fontSize: 10)),
                              const SizedBox(height: 6),
                              Text(
                                '- S/ ${egresos.toStringAsFixed(2)}',
                                style: ZenithTheme.bodyLarge.copyWith(color: ZenithTheme.danger, fontWeight: FontWeight.bold, fontSize: 16),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Listado Ledger
                  Expanded(
                    child: filteredList.isEmpty
                        ? Center(child: Text('No se encontraron transacciones', style: ZenithTheme.bodyMedium))
                        : ListView.separated(
                            physics: const BouncingScrollPhysics(),
                            itemCount: filteredList.length,
                            separatorBuilder: (_, __) => const SizedBox(height: 12),
                            itemBuilder: (context, index) {
                              final tx = filteredList[index];
                              final isGasto = tx.tipo == 2;
                              final accentColor = isGasto ? ZenithTheme.danger : ZenithTheme.success;

                              return Container(
                                padding: const EdgeInsets.all(16),
                                decoration: ZenithTheme.cardDecoration.copyWith(
                                  color: ZenithTheme.cardBg.withValues(alpha: 0.6),
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 40,
                                      height: 40,
                                      decoration: BoxDecoration(
                                        color: accentColor.withValues(alpha: 0.1),
                                        shape: BoxShape.circle,
                                      ),
                                      child: Icon(
                                        isGasto ? Icons.shopping_bag_rounded : Icons.arrow_downward_rounded,
                                        color: accentColor,
                                        size: 18,
                                      ),
                                    ),
                                    const SizedBox(width: 14),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            tx.descripcion,
                                            style: ZenithTheme.bodyLarge.copyWith(fontWeight: FontWeight.bold),
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            '${tx.fecha} • ${tx.idCategoria ?? "Sin categoría"}',
                                            style: ZenithTheme.bodyMedium.copyWith(fontSize: 11),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.end,
                                      children: [
                                        Text(
                                          '${isGasto ? '-' : '+'}${tx.moneda} ${tx.monto.toStringAsFixed(2)}',
                                          style: ZenithTheme.bodyLarge.copyWith(
                                            color: accentColor,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        GestureDetector(
                                          onTap: () async {
                                            await engine.anularOperacion(tx);
                                            if (context.mounted) {
                                              ScaffoldMessenger.of(context).showSnackBar(
                                                const SnackBar(content: Text('Operación anulada/revertida con éxito.')),
                                              );
                                            }
                                          },
                                          child: Text(
                                            'Anular',
                                            style: ZenithTheme.labelSmall.copyWith(color: ZenithTheme.textSecondary, fontSize: 9),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
