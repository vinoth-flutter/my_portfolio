import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static ThemeData light(double width) {
    final scale = _getScale(width);
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: Colors.white,

      textTheme: AppTextTheme.build(Colors.black, scale),
    );
  }

  static ThemeData dark(double width) {
    final scale = _getScale(width);

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: Colors.black,

      textTheme: AppTextTheme.build(Colors.white, scale),
    );
  }

  static double _getScale(double width) {
    if (width < 600) return 1.0; // mobile
    if (width < 1024) return 0.8; // tablet
    return 0.5; // desktop
  }
}

class AppTextTheme {
  static TextTheme build(Color color, double scale) {
    return TextTheme(
      displayLarge: _s(36, FontWeight.bold, color, scale),
      displayMedium: _s(32, FontWeight.bold, color, scale),
      displaySmall: _s(28, FontWeight.bold, color, scale),

      headlineLarge: _s(28, FontWeight.w600, color, scale),
      headlineMedium: _s(26, FontWeight.w600, color, scale),
      headlineSmall: _s(24, FontWeight.w600, color, scale),

      titleLarge: _s(18, FontWeight.w600, color, scale),
      titleMedium: _s(16, FontWeight.w500, color, scale),
      titleSmall: _s(14, FontWeight.w500, color, scale),

      bodyLarge: _s(16, FontWeight.normal, color, scale),
      bodyMedium: _s(14, FontWeight.normal, color, scale),
      bodySmall: _s(12, FontWeight.normal, color, scale),

      labelLarge: _s(14, FontWeight.w500, color, scale),
      labelMedium: _s(12, FontWeight.w500, color, scale),
      labelSmall: _s(11, FontWeight.w500, color, scale),
    );
  }

  static TextStyle _s(
    double size,
    FontWeight weight,
    Color color,
    double scale,
  ) {
    return GoogleFonts.poppins(
      fontSize: (size * scale).sp,
      fontWeight: weight,
      color: color,
      //height: 1.4,
    );
  }
}
