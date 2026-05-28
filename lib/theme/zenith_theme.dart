import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// ZENITH LEDGER DESIGN SYSTEM (THEME TOKENS)
/// Replicación exacta del estilo visual ultra-premium Momentum / Zenith:
/// Minimalista, Bento Grid, Bordes curvos de 24px-32px, Glassmorphism
/// y paleta de colores espacial profunda de alta fidelidad.
class ZenithTheme {
  // --- PALETA DE COLORES ---
  static const Color background = Color(0xFF0B0F19); // Fondo general ultra oscuro
  static const Color cardBg = Color(0xFF121824);     // Fondo de Bento Cards
  static const Color cardBgLight = Color(0xFF1A2333); // Fondo resaltado/interactivo
  static const Color border = Color(0xFF1E293B);      // Borde sutil sate-800
  static const Color textPrimary = Color(0xFFF8FAFC);  // Texto primario blanco puro
  static const Color textSecondary = Color(0xFF94A3B8); // Texto secundario gris slate
  
  // Acentos de Estado
  static const Color primary = Color(0xFF3B82F6);     // Azul eléctrico Momentum
  static const Color success = Color(0xFF10B981);     // Verde esmeralda (Ingresos)
  static const Color danger = Color(0xFFEF4444);      // Rojo carmesí (Gastos / Deudas)
  static const Color warning = Color(0xFFF59E0B);     // Amarillo ámbar
  static const Color purple = Color(0xFF8B5CF6);      // Púrpura de acento

  // --- GRADIENTES ---
  static const Gradient primaryGradient = LinearGradient(
    colors: [Color(0xFF3B82F6), Color(0xFF8B5CF6)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const Gradient successGradient = LinearGradient(
    colors: [Color(0xFF10B981), Color(0xFF059669)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // --- ESTILOS DE TEXTO (OUTFIT & SPACE GROTESK) ---
  static TextStyle get titleLarge => GoogleFonts.outfit(
    fontSize: 28,
    fontWeight: FontWeight.w800,
    color: textPrimary,
    letterSpacing: -0.5,
    height: 1.2,
  );

  static TextStyle get titleMedium => GoogleFonts.outfit(
    fontSize: 20,
    fontWeight: FontWeight.w700,
    color: textPrimary,
    letterSpacing: -0.2,
    height: 1.25,
  );

  static TextStyle get amountBig => GoogleFonts.outfit(
    fontSize: 36,
    fontWeight: FontWeight.w900,
    color: textPrimary,
    letterSpacing: -0.5,
  );

  static TextStyle get bodyLarge => GoogleFonts.spaceGrotesk(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: textPrimary,
    letterSpacing: 0.0,
  );

  static TextStyle get bodyMedium => GoogleFonts.spaceGrotesk(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: textSecondary,
    letterSpacing: 0.0,
  );

  static TextStyle get labelSmall => GoogleFonts.spaceGrotesk(
    fontSize: 12,
    fontWeight: FontWeight.bold,
    color: textSecondary,
    letterSpacing: 0.5,
  );

  // --- DECORACIONES (DECORATION STYLES) ---
  static BoxDecoration get cardDecoration => BoxDecoration(
    color: cardBg,
    borderRadius: BorderRadius.circular(28),
    border: Border.all(color: border, width: 1.2),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withOpacity(0.4),
        blurRadius: 16,
        offset: const Offset(0, 8),
      ),
    ],
  );

  static BoxDecoration get glassDecoration => BoxDecoration(
    color: cardBg.withOpacity(0.7),
    borderRadius: BorderRadius.circular(28),
    border: Border.all(color: border.withOpacity(0.5), width: 1.0),
  );

  // --- CONFIGURACIÓN DE TEMA DE FLUTTER ---
  static ThemeData get themeData {
    return ThemeData.dark().copyWith(
      scaffoldBackgroundColor: background,
      colorScheme: const ColorScheme.dark(
        primary: primary,
        secondary: purple,
        surface: cardBg,
        error: danger,
      ),
      textTheme: TextTheme(
        headlineLarge: titleLarge,
        headlineMedium: titleMedium,
        bodyLarge: bodyLarge,
        bodyMedium: bodyMedium,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
      ),
    );
  }
}
