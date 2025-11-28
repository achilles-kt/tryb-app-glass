import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  // The dark background
  static const Color bgDark = Color(0xFF0F1218);
  
  // Neon Colors
  static const Color neonPurple = Color(0xFFA259FF);
  static const Color neonBlue = Color(0xFF3B82F6);
  static const Color neonGreen = Color(0xFF22C55E);
  static const Color neonRed = Color(0xFFEF4444);

  // The main gradient (Purple to Blue)
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [neonPurple, neonBlue],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}

// This tells the app to look Dark and use nice fonts
class AppTheme {
  static ThemeData get midnightTheme {
    return ThemeData(
      scaffoldBackgroundColor: AppColors.bgDark,
      brightness: Brightness.dark,
      textTheme: TextTheme(
        bodyMedium: GoogleFonts.inter(color: Colors.white),
        headlineMedium: GoogleFonts.poppins(
          color: Colors.white, 
          fontWeight: FontWeight.bold
        ),
      ),
    );
  }
}