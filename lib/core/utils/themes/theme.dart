import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static ThemeData light(double width) {
    final scale = _getScale(width);
    return FlexThemeData.light(
      colors: const FlexSchemeColor(
        primary: Color(0xffbfd7ed),
        primaryContainer: Color(0xff0074b7),
        secondary: Color(0xff60a3d9),
        secondaryContainer: Color(0xff003b73),
        tertiary: Color(0xff8a9cbb),
        tertiaryContainer: Color(0xff000000),
        appBarColor: Color(0xff003b73),
        error: Color(0xffb00020),
      ),
      textTheme: AppTextTheme.build(Colors.black, scale),
      subThemesData: const FlexSubThemesData(
        interactionEffects: false,
        tintedDisabledControls: false,
        inputDecoratorBorderType: FlexInputBorderType.underline,
        inputDecoratorUnfocusedBorderIsColored: false,
        chipRadius: 20.0,
        tooltipRadius: 4.0,
        tooltipSchemeColor: SchemeColor.inverseSurface,
        tooltipOpacity: 0.9,
        snackBarElevation: 6.0,
        snackBarBackgroundSchemeColor: SchemeColor.inverseSurface,
        navigationBarSelectedLabelSchemeColor: SchemeColor.onSurface,
        navigationBarUnselectedLabelSchemeColor: SchemeColor.onSurface,
        navigationBarMutedUnselectedLabel: false,
        navigationBarSelectedIconSchemeColor: SchemeColor.onSurface,
        navigationBarUnselectedIconSchemeColor: SchemeColor.onSurface,
        navigationBarMutedUnselectedIcon: false,
        navigationBarIndicatorSchemeColor: SchemeColor.secondaryContainer,
        navigationBarIndicatorOpacity: 1.00,
        navigationRailSelectedLabelSchemeColor: SchemeColor.onSurface,
        navigationRailUnselectedLabelSchemeColor: SchemeColor.onSurface,
        navigationRailMutedUnselectedLabel: false,
        navigationRailSelectedIconSchemeColor: SchemeColor.onSurface,
        navigationRailUnselectedIconSchemeColor: SchemeColor.onSurface,
        navigationRailMutedUnselectedIcon: false,
        navigationRailIndicatorSchemeColor: SchemeColor.secondaryContainer,
        navigationRailIndicatorOpacity: 1.00,
        navigationRailBackgroundSchemeColor: SchemeColor.surface,
        navigationRailLabelType: NavigationRailLabelType.none,
      ),
      keyColors: const FlexKeyColors(
        useSecondary: true,
        keepPrimary: true,
        keepSecondary: true,
        keepTertiary: true,
        keepPrimaryContainer: true,
        keepSecondaryContainer: true,
      ),
      visualDensity: FlexColorScheme.comfortablePlatformDensity,
      useMaterial3: true,
      swapLegacyOnMaterial3: true,
      fontFamily: GoogleFonts.poppins().fontFamily,
    );
  }

  static ThemeData dark(double width) {
    final scale = _getScale(width);

    return FlexThemeData.dark(
      colors: const FlexSchemeColor(
        primary: Color(0xff274472),
        primaryContainer: Color(0xff41729f),
        secondary: Color(0xff122035),
        secondaryContainer: Color(0xffc3e0e5),
        tertiary: Color(0xff8a9cbb),
        tertiaryContainer: Color(0xff000000),
        appBarColor: Color(0xffc3e0e5),
        error: Color(0xffcf6679),
      ),
      textTheme: AppTextTheme.build(Colors.white, scale),
      subThemesData: const FlexSubThemesData(
        interactionEffects: false,
        tintedDisabledControls: false,
        inputDecoratorBorderType: FlexInputBorderType.underline,
        inputDecoratorUnfocusedBorderIsColored: false,
        chipRadius: 20.0,
        tooltipRadius: 4.0,
        tooltipSchemeColor: SchemeColor.inverseSurface,
        tooltipOpacity: 0.9,
        snackBarElevation: 6.0,
        snackBarBackgroundSchemeColor: SchemeColor.inverseSurface,
        navigationBarSelectedLabelSchemeColor: SchemeColor.onSurface,
        navigationBarUnselectedLabelSchemeColor: SchemeColor.onSurface,
        navigationBarMutedUnselectedLabel: false,
        navigationBarSelectedIconSchemeColor: SchemeColor.onSurface,
        navigationBarUnselectedIconSchemeColor: SchemeColor.onSurface,
        navigationBarMutedUnselectedIcon: false,
        navigationBarIndicatorSchemeColor: SchemeColor.secondaryContainer,
        navigationBarIndicatorOpacity: 1.00,
        navigationRailSelectedLabelSchemeColor: SchemeColor.onSurface,
        navigationRailUnselectedLabelSchemeColor: SchemeColor.onSurface,
        navigationRailMutedUnselectedLabel: false,
        navigationRailSelectedIconSchemeColor: SchemeColor.onSurface,
        navigationRailUnselectedIconSchemeColor: SchemeColor.onSurface,
        navigationRailMutedUnselectedIcon: false,
        navigationRailIndicatorSchemeColor: SchemeColor.secondaryContainer,
        navigationRailIndicatorOpacity: 1.00,
        navigationRailBackgroundSchemeColor: SchemeColor.surface,
        navigationRailLabelType: NavigationRailLabelType.none,
      ),
      keyColors: const FlexKeyColors(
        useSecondary: true,
        keepPrimary: true,
        keepSecondary: true,
        keepTertiary: true,
        keepPrimaryContainer: true,
        keepSecondaryContainer: true,
      ),
      visualDensity: FlexColorScheme.comfortablePlatformDensity,
      useMaterial3: true,
      swapLegacyOnMaterial3: true,
      fontFamily: GoogleFonts.poppins().fontFamily,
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
