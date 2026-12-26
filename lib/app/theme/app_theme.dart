import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTheme {
  static ThemeData lightTheme(Locale locale) =>
      _buildTheme(locale, Brightness.light);

  static ThemeData darkTheme(Locale locale) =>
      _buildTheme(locale, Brightness.dark);

  static ThemeData _buildTheme(Locale locale, Brightness brightness) {
    final isArabic = locale.languageCode == 'ar';
    final isDark = brightness == Brightness.dark;
    final colorScheme = isDark
        ? const ColorScheme.dark(
            primary: AppColors.warmGold,
            onPrimary: AppColors.deepForest,
            secondary: AppColors.warmGold,
            onSecondary: AppColors.deepForest,
            surface: AppColors.charcoal,
            onSurface: AppColors.ivory,
            error: AppColors.terracotta,
            onError: AppColors.white,
          )
        : const ColorScheme.light(
            primary: AppColors.deepForest,
            onPrimary: AppColors.white,
            secondary: AppColors.warmGold,
            onSecondary: AppColors.charcoal,
            surface: AppColors.white,
            onSurface: AppColors.charcoal,
            error: AppColors.terracotta,
            onError: AppColors.white,
          );

    final textTheme = isArabic
        ? GoogleFonts.cairoTextTheme()
        : GoogleFonts.poppinsTextTheme();
    final themedText = textTheme.apply(
      bodyColor: colorScheme.onSurface,
      displayColor: colorScheme.onSurface,
    );

    final buttonTextStyle = isArabic
        ? GoogleFonts.cairo(fontSize: 16, fontWeight: FontWeight.w600)
        : GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600);

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      scaffoldBackgroundColor: isDark ? AppColors.deepForest : AppColors.ivory,
      colorScheme: colorScheme,
      textTheme: themedText,
      appBarTheme: AppBarTheme(
        backgroundColor: isDark ? AppColors.deepForest : AppColors.ivory,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
        centerTitle: true,
      ),
      cardTheme: CardThemeData(color: colorScheme.surface),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          minimumSize: const Size(double.infinity, 52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: buttonTextStyle,
        ),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colorScheme.surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(
            color: isDark ? AppColors.grey : AppColors.lightGrey,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(
            color: isDark ? AppColors.grey : AppColors.lightGrey,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: colorScheme.primary, width: 1.5),
        ),
      ),
    );
  }
}
