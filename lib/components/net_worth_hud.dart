import 'package:flutter/material.dart';
import 'package:dart_finanzas/theme/zenith_theme.dart';
import 'package:dart_finanzas/screens/vault_screen.dart';

class NetWorthHUD extends StatelessWidget {
  final double netWorth;
  final double liquidez;
  final double deuda;
  final double gastosMes;
  final double width;

  const NetWorthHUD({
    super.key,
    required this.netWorth,
    required this.liquidez,
    required this.deuda,
    required this.gastosMes,
    required this.width,
  });

  @override
  Widget build(BuildContext context) {
    final bool isWideCard = width >= 768;

    final leftNumbersBlock = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'MI PATRIMONIO',
          style: ZenithTheme.labelSmall.copyWith(
            color: ZenithTheme.textSecondary,
            letterSpacing: 3.0,
            fontWeight: FontWeight.w900,
            fontSize: 10,
          ),
        ),
        const SizedBox(height: 14),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: ShaderMask(
            shaderCallback: (bounds) => ZenithTheme.primaryGradient.createShader(bounds),
            child: Text(
              'S/ ${netWorth.toStringAsFixed(0)}',
              style: ZenithTheme.amountBig.copyWith(
                fontSize: width >= 1024 ? 72 : 48,
                fontWeight: FontWeight.w900,
                color: Colors.white,
              ),
            ),
          ),
        ),
        const SizedBox(height: 38),
        Container(
          padding: const EdgeInsets.only(top: 24),
          decoration: const BoxDecoration(
            border: Border(top: BorderSide(color: Color(0x1AFFFFFF), width: 1.2)),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Dinero disponible',
                      style: ZenithTheme.labelSmall.copyWith(
                        color: ZenithTheme.success,
                        fontWeight: FontWeight.w900,
                        fontSize: 10,
                        letterSpacing: 0.5,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'S/ ${liquidez.toStringAsFixed(2)}',
                      style: ZenithTheme.titleMedium.copyWith(fontWeight: FontWeight.w900, fontSize: 22),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Por pagar',
                      style: ZenithTheme.labelSmall.copyWith(
                        color: ZenithTheme.danger,
                        fontWeight: FontWeight.w900,
                        fontSize: 10,
                        letterSpacing: 0.5,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'S/ ${deuda.toStringAsFixed(2)}',
                      style: ZenithTheme.titleMedium.copyWith(fontWeight: FontWeight.w900, fontSize: 22),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );

    final rightPieBlock = Container(
      height: 240,
      alignment: Alignment.center,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox(
            width: 170,
            height: 170,
            child: CircularProgressIndicator(
              value: 0.65,
              strokeWidth: 20,
              backgroundColor: ZenithTheme.border,
              valueColor: const AlwaysStoppedAnimation<Color>(ZenithTheme.primary),
            ),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Gastos del Mes',
                style: ZenithTheme.labelSmall.copyWith(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: ZenithTheme.textSecondary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'S/ ${gastosMes.toStringAsFixed(0)}',
                style: ZenithTheme.titleLarge.copyWith(
                  fontWeight: FontWeight.w900,
                  fontSize: 26,
                ),
              ),
            ],
          ),
        ],
      ),
    );

    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const VaultScreen())),
      child: Container(
        padding: EdgeInsets.all(width >= 1024 ? 44.0 : 26.0),
        decoration: ZenithTheme.cardDecoration,
        child: ClipRRect(
          child: Stack(
            children: [
              Positioned(
                right: -60,
                top: -60,
                child: Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    color: ZenithTheme.primary.withValues(alpha: 0.06),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: ZenithTheme.primary.withValues(alpha: 0.12),
                        blurRadius: 80,
                        spreadRadius: 40,
                      )
                    ],
                  ),
                ),
              ),
              isWideCard
                  ? Row(
                      children: [
                        Expanded(flex: 7, child: leftNumbersBlock),
                        const SizedBox(width: 32),
                        Expanded(flex: 5, child: rightPieBlock),
                      ],
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        leftNumbersBlock,
                        const SizedBox(height: 28),
                        rightPieBlock,
                      ],
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
