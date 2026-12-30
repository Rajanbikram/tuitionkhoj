import 'package:material_ui/material_ui.dart';

// Colours used on every page
class AppColors {
  static const Color sky = Color(0xFF38BDF8);
  static const Color blue = Color(0xFF60B3F0);
  static const Color primary = Color(0xFF0284C7);
  static const Color light = Color(0xFFE0F2FE);
  static const Color background = Color(0xFFF8FAFC);
  static const Color dark = Color(0xFF0F172A);
  static const Color grey = Color(0xFF64748B);
  static const Color lightGrey = Color(0xFF94A3B8);
  static const Color border = Color(0xFFE2E8F0);
  static const Color star = Color(0xFFF59E0B);
}

OutlineInputBorder _fieldBorder(Color color, double width) {
  return OutlineInputBorder(
    borderRadius: BorderRadius.circular(14),
    borderSide: BorderSide(color: color, width: width),
  );
}

// Theme for the whole app. The Inter font is set here once.
final ThemeData appTheme = ThemeData(
  fontFamily: 'Inter',
  colorScheme: ColorScheme.fromSeed(
    seedColor: AppColors.sky,
    primary: AppColors.primary,
  ),
  scaffoldBackgroundColor: AppColors.background,
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
      elevation: 0,
      minimumSize: const Size(double.infinity, 54),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      textStyle: const TextStyle(
        fontFamily: 'Inter',
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
    ),
  ),
  inputDecorationTheme: InputDecorationThemeData(
    filled: true,
    fillColor: Colors.white,
    hintStyle: const TextStyle(color: AppColors.lightGrey),
    prefixIconColor: AppColors.lightGrey,
    suffixIconColor: AppColors.lightGrey,
    contentPadding: const EdgeInsets.all(16),
    enabledBorder: _fieldBorder(AppColors.border, 1),
    focusedBorder: _fieldBorder(AppColors.primary, 1.6),
  ),
);
