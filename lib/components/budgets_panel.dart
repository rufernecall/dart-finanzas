import 'package:flutter/material.dart';
import 'package:dart_finanzas/theme/zenith_theme.dart';

class BudgetsPanel extends StatelessWidget {
  const BudgetsPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Row(
            children: [
              const Icon(Icons.security_rounded, color: ZenithTheme.textSecondary, size: 16),
              const SizedBox(width: 8),
              Text(
                'PRESUPUESTOS',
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
        Container(
          padding: const EdgeInsets.all(22),
          decoration: ZenithTheme.cardDecoration,
          child: Column(
            children: [
              _buildPresupuestoItem('Alimentación', 42.0, ZenithTheme.success),
              const SizedBox(height: 20),
              _buildPresupuestoItem('Suscripciones', 92.0, ZenithTheme.danger),
              const SizedBox(height: 20),
              _buildPresupuestoItem('Transporte & Gasolina', 65.0, ZenithTheme.warning),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPresupuestoItem(String name, double porcentaje, Color progColor) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(name, style: ZenithTheme.bodyLarge.copyWith(fontWeight: FontWeight.bold, fontSize: 13)),
            Text(
              '${porcentaje.toStringAsFixed(0)}%',
              style: ZenithTheme.bodyLarge.copyWith(color: progColor, fontWeight: FontWeight.w900, fontSize: 13),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: porcentaje / 100,
            minHeight: 7,
            backgroundColor: ZenithTheme.border,
            valueColor: AlwaysStoppedAnimation<Color>(progColor),
          ),
        ),
      ],
    );
  }
}
