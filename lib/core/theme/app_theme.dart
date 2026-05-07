import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  const AppTheme._();

  static const ink = Color(0xFF090A0F);
  static const surface = Color(0xFF14151D);
  static const surfaceSoft = Color(0xFF1E202A);
  static const ivory = Color(0xFFF3EBDD);
  static const muted = Color(0xFFAAA3B6);
  static const wine = Color(0xFF8E3652);
  static const gold = Color(0xFFE4B768);
  static const teal = Color(0xFF63C6B3);

  static ThemeData dark() {
    final base = ThemeData.dark(useMaterial3: true);
    final textTheme = GoogleFonts.interTextTheme(base.textTheme).copyWith(
      displaySmall: GoogleFonts.playfairDisplay(
        color: ivory,
        fontSize: 34,
        fontWeight: FontWeight.w700,
        height: 1.05,
      ),
      headlineSmall: GoogleFonts.playfairDisplay(
        color: ivory,
        fontSize: 24,
        fontWeight: FontWeight.w700,
        height: 1.18,
      ),
      titleLarge: GoogleFonts.playfairDisplay(
        color: ivory,
        fontSize: 21,
        fontWeight: FontWeight.w700,
      ),
      bodyLarge: GoogleFonts.lora(color: ivory, fontSize: 18, height: 1.72),
      bodyMedium: GoogleFonts.inter(color: muted, fontSize: 14, height: 1.45),
      labelLarge: GoogleFonts.inter(
        color: ivory,
        fontSize: 13,
        fontWeight: FontWeight.w700,
        letterSpacing: 0,
      ),
    );

    return base.copyWith(
      scaffoldBackgroundColor: ink,
      colorScheme: const ColorScheme.dark(
        primary: gold,
        secondary: teal,
        tertiary: wine,
        surface: surface,
        onSurface: ivory,
        error: Color(0xFFFF8A8A),
      ),
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: ivory,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: GoogleFonts.playfairDisplay(
          color: ivory,
          fontSize: 26,
          fontWeight: FontWeight.w700,
        ),
      ),
      iconTheme: const IconThemeData(color: ivory),
      splashFactory: InkSparkle.splashFactory,
    );
  }
}
