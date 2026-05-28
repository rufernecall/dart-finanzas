import 'package:flutter/material.dart';
import 'package:dart_finanzas/theme/zenith_theme.dart';

class UpcomingPayments extends StatelessWidget {
  const UpcomingPayments({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Row(
            children: [
              const Icon(Icons.calendar_month_rounded, color: ZenithTheme.textSecondary, size: 16),
              const SizedBox(width: 8),
              Text(
                'PRÓXIMOS PAGOS',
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
              _buildProximoPagoItem('Netflix Premium', 2, 44.90),
              const SizedBox(height: 16),
              _buildProximoPagoItem('Recibo de Agua SEDAPAL', 5, 85.00),
              const SizedBox(height: 16),
              _buildProximoPagoItem('Membresía Prime', 12, 19.90),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildProximoPagoItem(String name, int diasFaltantes, double amount) {
    final Color warningColor = diasFaltantes < 3 ? ZenithTheme.danger : ZenithTheme.textSecondary;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: ZenithTheme.border.withValues(alpha: 0.4),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.calendar_month_rounded, color: ZenithTheme.textPrimary, size: 16),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: ZenithTheme.bodyLarge.copyWith(fontWeight: FontWeight.bold, fontSize: 13)),
                const SizedBox(height: 2),
                Text(
                  'Faltan $diasFaltantes días',
                  style: ZenithTheme.bodyMedium.copyWith(
                    fontSize: 11,
                    color: warningColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
        Text(
          'S/ ${amount.toStringAsFixed(2)}',
          style: ZenithTheme.bodyLarge.copyWith(fontSize: 13, fontWeight: FontWeight.w900),
        ),
      ],
    );
  }
}
