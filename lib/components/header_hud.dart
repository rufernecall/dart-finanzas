import 'package:flutter/material.dart';
import 'package:dart_finanzas/theme/zenith_theme.dart';

class HeaderHUD extends StatelessWidget {
  final int selectedMonthIndex;
  final List<String> months;
  final ValueChanged<int> onMonthChanged;

  const HeaderHUD({
    super.key,
    required this.selectedMonthIndex,
    required this.months,
    required this.onMonthChanged,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bool isMobile = constraints.maxWidth < 768;

        final headerText = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Resumen',
              style: ZenithTheme.titleLarge.copyWith(
                fontSize: isMobile ? 32 : 42,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
                  decoration: BoxDecoration(
                    color: ZenithTheme.primary.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: ZenithTheme.primary.withValues(alpha: 0.18)),
                  ),
                  child: Text(
                    'MAYO 2026',
                    style: ZenithTheme.labelSmall.copyWith(
                      color: ZenithTheme.primary,
                      fontSize: 10,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1.5,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: ZenithTheme.success.withValues(alpha: 0.05),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'Compra: 3.742',
                    style: ZenithTheme.labelSmall.copyWith(
                      color: ZenithTheme.success,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: ZenithTheme.danger.withValues(alpha: 0.05),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'Venta: 3.750',
                    style: ZenithTheme.labelSmall.copyWith(
                      color: ZenithTheme.danger,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ],
        );

        final monthSelector = Container(
          padding: const EdgeInsets.all(5),
          decoration: BoxDecoration(
            color: ZenithTheme.cardBg,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: ZenithTheme.border, width: 1.2),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: List.generate(months.length, (index) {
              final isSelected = selectedMonthIndex == index;
              return GestureDetector(
                onTap: () => onMonthChanged(index),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 9),
                  decoration: BoxDecoration(
                    color: isSelected ? ZenithTheme.cardBgLight : Colors.transparent,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Text(
                    months[index].toUpperCase(),
                    style: ZenithTheme.labelSmall.copyWith(
                      color: isSelected ? ZenithTheme.textPrimary : ZenithTheme.textSecondary,
                      fontWeight: FontWeight.w900,
                      fontSize: 10,
                      letterSpacing: 1.0,
                    ),
                  ),
                ),
              );
            }),
          ),
        );

        if (isMobile) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              headerText,
              const SizedBox(height: 18),
              Align(alignment: Alignment.centerLeft, child: monthSelector),
            ],
          );
        } else {
          return Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              headerText,
              monthSelector,
            ],
          );
        }
      },
    );
  }
}
