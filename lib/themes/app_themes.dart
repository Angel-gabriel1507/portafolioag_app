import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppThemes {
  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: const Color(0xFF13181B),
    primaryColor: const Color(0xFF00E054),
    appBarTheme: AppBarTheme(
      backgroundColor: const Color(0xFF13181B),
      foregroundColor: const Color(0xFF00E054),
      titleTextStyle: GoogleFonts.poppins(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: const Color(0xFF00E054),
      ),
    ),
    textTheme: TextTheme(
      headlineSmall: GoogleFonts.poppins(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: const Color(0xFF00E054),
      ),
      bodyMedium: GoogleFonts.roboto(fontSize: 16, color: Colors.white),
      bodyLarge: GoogleFonts.roboto(fontSize: 18, color: Colors.white),
    ),
    iconTheme: const IconThemeData(color: Color(0xFF00E054)),
  );
}
