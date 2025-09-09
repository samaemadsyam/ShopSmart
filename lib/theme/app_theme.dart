import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // ✅ الثيم الفاتح
  static ThemeData get lightTheme {
    return ThemeData(
      scaffoldBackgroundColor: Colors.white, // خلفية بيضاء
      primaryColor: const Color(0xFF242424), // لون أساسي (أسود غامق)
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFFF67952), // اللون البرتقالي الأساسي
        primary: const Color(0xFFF67952),
      ),
      //  تخصيص النصوص باستخدام GoogleFonts
      textTheme: GoogleFonts.poppinsTextTheme().copyWith(
        bodyLarge: const TextStyle(color: Color(0xFF242424)),
        bodyMedium: const TextStyle(color: Color(0xFF242424)),
      ),
      //  تخصيص الـ AppBar
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.white,
        foregroundColor: Color(0xFF242424),
        centerTitle: true,
        elevation: 0,
      ),
      //  تخصيص الأزرار
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFF67952), // برتقالي
          foregroundColor: Colors.white, // النص أبيض
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(14)), // زوايا مدورة
          ),
          textStyle: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        ),
      ),
    );
  }
}
