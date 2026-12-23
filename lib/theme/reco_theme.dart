import 'package:material_ui/material_ui.dart';

class RecoColors {
  static const Color navyDark = Color(0xFF0A1222);
  static const Color navyPrimary = Color(0xFF0F1B2E);
  static const Color navyCard = Color(0xFF16243D);
  static const Color navyElevated = Color(0xFF1E304F);
  static const Color navyBorder = Color(0xFF283C5E);

  static const Color gold = Color(0xFFF5B81D);
  static const Color goldBright = Color(0xFFFFC933);
  static const Color goldSoft = Color(0xFFFBE394);
  static const Color goldHighlight = Color(0xFFF6CF58);

  static const Color white = Color(0xFFFFFFFF);
  static const Color surfaceLight = Color(0xFFF4F6FA);
  static const Color surfaceMuted = Color(0xFFE7ECF3);
  static const Color textDark = Color(0xFF0F1B2E);
  static const Color textMutedDark = Color(0xFF5A6B84);
  static const Color textMutedLight = Color(0xFFA2B3CC);

  static const Color green = Color(0xFF1CA653);
  static const Color greenBright = Color(0xFF24C062);
  static const Color greenSoft = Color(0xFFDDF5E6);

  static const Color red = Color(0xFFE53935);
  static const Color redSoft = Color(0xFFFDE8E8);

  static const Color blue = Color(0xFF2563EB);
  static const Color blueLight = Color(0xFF3B82F6);
}

class RecoTheme {
  static ThemeData darkTheme() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      fontFamily: 'Tajawal',
      scaffoldBackgroundColor: RecoColors.navyDark,
      colorScheme: const ColorScheme.dark(
        primary: RecoColors.gold,
        onPrimary: RecoColors.navyDark,
        secondary: RecoColors.green,
        surface: RecoColors.navyPrimary,
        onSurface: RecoColors.white,
        error: RecoColors.red,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: RecoColors.navyDark,
        foregroundColor: RecoColors.white,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          fontFamily: 'Tajawal',
          fontSize: 19,
          fontWeight: FontWeight.w700,
          color: RecoColors.white,
        ),
      ),
      cardTheme: CardThemeData(
        color: RecoColors.navyCard,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
      ),
    );
  }
}
