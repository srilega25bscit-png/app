import 'package:material_ui/material_ui.dart';

/// Blue & White brand palette for light and dark Material 3 themes.
class AppColors {
  const AppColors._();

  // Brand blues
  static const Color primaryBlue = Color(0xFF1565C0); // Deep royal blue
  static const Color primaryLight = Color(0xFF42A5F5); // Sky accent blue
  static const Color primaryDark = Color(0xFF0D47A1); // Navy blue
  static const Color accentCyan = Color(0xFF0288D1); // Crisp cyan-blue

  // Light surfaces (clean white & soft ice-blue tints)
  static const Color surfaceWhite = Color(0xFFFFFFFF);
  static const Color backgroundLight = Color(0xFFF4F8FC);
  static const Color surfaceTintLight = Color(0xFFEAF2FC);
  static const Color borderLight = Color(0xFFD6E3F3);
  static const Color textPrimaryLight = Color(0xFF0F223A);
  static const Color textSecondaryLight = Color(0xFF526680);

  // Dark surfaces (deep slate-navy for comfortable dark mode)
  static const Color backgroundDark = Color(0xFF0B1422);
  static const Color surfaceDark = Color(0xFF121F33);
  static const Color surfaceElevatedDark = Color(0xFF192A42);
  static const Color borderDark = Color(0xFF263B59);
  static const Color textPrimaryDark = Color(0xFFF1F5FB);
  static const Color textSecondaryDark = Color(0xFF9FB2CC);

  // Semantic colors
  static const Color success = Color(0xFF1B8A5A);
  static const Color warning = Color(0xFFD9820B);
  static const Color error = Color(0xFFC62828);

  static const LinearGradient heroGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primaryBlue, accentCyan],
  );
}
