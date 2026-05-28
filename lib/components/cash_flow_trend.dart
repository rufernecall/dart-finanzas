import 'package:flutter/material.dart';
import 'package:dart_finanzas/theme/zenith_theme.dart';
import 'package:dart_finanzas/screens/debt_simulator_screen.dart';

class CashFlowTrend extends StatelessWidget {
  final double width;

  const CashFlowTrend({
    super.key,
    required this.width,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(26),
      decoration: ZenithTheme.cardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Balance Mensual', style: ZenithTheme.titleMedium.copyWith(fontWeight: FontWeight.w900)),
                  const SizedBox(height: 4),
                  Text('Ingresos vs Gastos Diarios', style: ZenithTheme.bodyMedium),
                ],
              ),
              Row(
                children: [
                  _buildTrendLegend('Ingresos', ZenithTheme.success),
                  const SizedBox(width: 18),
                  _buildTrendLegend('Gastos', ZenithTheme.danger),
                ],
              ),
            ],
          ),
          const SizedBox(height: 34),
          // Gráfico spline interactivo de tendencia
          GestureDetector(
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const DebtSimulatorScreen())),
            child: Container(
              height: width >= 1024 ? 380 : 250,
              alignment: Alignment.bottomCenter,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: List.generate(24, (index) {
                  final double hIngresos = [35, 50, 60, 65, 45, 90, 55, 80, 100, 95, 75, 85, 110, 125, 98, 140, 115, 150, 130, 160, 145, 175, 160, 190][index].toDouble() * (width >= 1024 ? 1.7 : 1.1);
                  final double hGastos = [25, 35, 70, 48, 62, 42, 60, 52, 80, 105, 55, 70, 85, 95, 110, 80, 95, 100, 125, 115, 135, 120, 140, 130][index].toDouble() * (width >= 1024 ? 1.7 : 1.1);
                  return Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 3.0),
                      child: Stack(
                        alignment: Alignment.bottomCenter,
                        children: [
                          Container(
                            height: hIngresos,
                            decoration: BoxDecoration(
                              color: ZenithTheme.success.withValues(alpha: 0.18),
                              borderRadius: BorderRadius.circular(5),
                            ),
                          ),
                          Container(
                            height: hGastos,
                            width: width >= 1024 ? 8 : 5,
                            decoration: BoxDecoration(
                              color: ZenithTheme.danger.withValues(alpha: 0.85),
                              borderRadius: BorderRadius.circular(5),
                              boxShadow: [
                                BoxShadow(
                                  color: ZenithTheme.danger.withValues(alpha: 0.2),
                                  blurRadius: 4,
                                  offset: const Offset(0, -2),
                                )
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTrendLegend(String label, Color color) {
    return Row(
      children: [
        Container(
          width: 9,
          height: 9,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: color.withValues(alpha: 0.6),
                blurRadius: 8,
                spreadRadius: 1,
              )
            ],
          ),
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: ZenithTheme.labelSmall.copyWith(
            fontWeight: FontWeight.bold,
            color: ZenithTheme.textPrimary,
          ),
        ),
      ],
    );
  }
}
