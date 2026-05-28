import 'package:flutter/material.dart';
import 'package:dart_finanzas/theme/zenith_theme.dart';
import 'package:dart_finanzas/models/modelos.dart' as m;

class ReservesSidebar extends StatelessWidget {
  final List<m.Cuenta> cuentas;

  const ReservesSidebar({
    super.key,
    required this.cuentas,
  });

  @override
  Widget build(BuildContext context) {
    final activos = cuentas.where((c) => c.tipo != 5 && c.eliminadoEn == null && !c.archivada).toList();
    final pasivos = cuentas.where((c) => c.tipo == 5 && c.eliminadoEn == null && !c.archivada).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Mis Cuentas (Activos)
        Container(
          padding: const EdgeInsets.all(26),
          decoration: ZenithTheme.cardDecoration,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Mis Cuentas',
                    style: ZenithTheme.labelSmall.copyWith(
                      color: ZenithTheme.textPrimary,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1.0,
                    ),
                  ),
                  const Icon(Icons.account_balance_wallet_rounded, color: ZenithTheme.textSecondary, size: 18),
                ],
              ),
              const SizedBox(height: 18),
              if (activos.isEmpty)
                Text('No hay cuentas registradas', style: ZenithTheme.bodyMedium)
              else
                Column(
                  children: List.generate(activos.length > 3 ? 3 : activos.length, (index) {
                    final a = activos[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 8,
                                height: 8,
                                decoration: const BoxDecoration(color: ZenithTheme.success, shape: BoxShape.circle),
                              ),
                              const SizedBox(width: 8),
                              Text(a.nombre, style: ZenithTheme.bodyMedium.copyWith(color: ZenithTheme.textPrimary, fontWeight: FontWeight.bold)),
                            ],
                          ),
                          Text(
                            'S/ ${a.saldoActual.toStringAsFixed(2)}',
                            style: ZenithTheme.bodyLarge.copyWith(
                              color: ZenithTheme.success,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        // Mis Deudas (Pasivos)
        Container(
          padding: const EdgeInsets.all(26),
          decoration: ZenithTheme.cardDecoration.copyWith(
            border: Border.all(color: ZenithTheme.danger.withValues(alpha: 0.2), width: 1.2),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Mis Deudas',
                    style: ZenithTheme.labelSmall.copyWith(
                      color: ZenithTheme.danger,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1.0,
                    ),
                  ),
                  const Icon(Icons.credit_card_rounded, color: ZenithTheme.danger, size: 18),
                ],
              ),
              const SizedBox(height: 18),
              if (pasivos.isEmpty)
                Text('No hay tarjetas registradas', style: ZenithTheme.bodyMedium)
              else
                Column(
                  children: List.generate(pasivos.length > 4 ? 4 : pasivos.length, (index) {
                    final p = pasivos[index];
                    final hasDualCurrency = p.tipo == 5 && (p.deudaUSD > 0);

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    width: 8,
                                    height: 8,
                                    decoration: const BoxDecoration(color: ZenithTheme.danger, shape: BoxShape.circle),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(p.nombre, style: ZenithTheme.bodyMedium.copyWith(color: ZenithTheme.textPrimary, fontWeight: FontWeight.bold)),
                                ],
                              ),
                              if (hasDualCurrency)
                                Padding(
                                  padding: const EdgeInsets.only(left: 16.0, top: 2.0),
                                  child: Text(
                                    'S/ ${p.deudaPEN.toStringAsFixed(2)} + \$${p.deudaUSD.toStringAsFixed(2)}',
                                    style: ZenithTheme.labelSmall.copyWith(fontSize: 9, color: ZenithTheme.textSecondary),
                                  ),
                                ),
                            ],
                          ),
                          Text(
                            'S/ ${p.deudaTotal.toStringAsFixed(2)}',
                            style: ZenithTheme.bodyLarge.copyWith(
                              fontWeight: FontWeight.w900,
                              color: ZenithTheme.textPrimary,
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
