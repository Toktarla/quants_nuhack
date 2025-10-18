import 'package:flutter/material.dart';
import 'package:ai_bank/src/config/styles/app_colors.dart';
import 'package:ai_bank/src/config/styles/app_textstyles.dart';
import 'package:ai_bank/src/config/styles/theme_colors.dart';

final class LightThemeData {
  static ThemeData getTheme() {
    final baseTheme = ThemeData(
      fontFamily: 'Montserrat',
      splashColor: Colors.transparent,
      focusColor: Colors.transparent,
      scaffoldBackgroundColor: AppColors.scaffoldBg,
      textTheme: _getTextTheme(textColor: AppColors.textPrimary),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppColors.primary,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.white,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
        titleTextStyle: AppTextStyles.f20w700,
        iconTheme: IconThemeData(color: AppColors.textPrimary),
      ),
      textSelectionTheme: const TextSelectionThemeData(
        cursorColor: AppColors.primary,
        selectionColor: AppColors.primaryLight,
        selectionHandleColor: AppColors.primary,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          foregroundColor: AppColors.white,
          backgroundColor: AppColors.primary,
          textStyle: AppTextStyles.f16w400,
          elevation: 2,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          side: const BorderSide(color: AppColors.primary),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          foregroundColor: AppColors.primary,
          textStyle: AppTextStyles.f16w400,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        contentPadding: const EdgeInsets.symmetric(
          vertical: 16,
          horizontal: 16,
        ),
        hintStyle: AppTextStyles.f16w400.copyWith(
          color: AppColors.textDisabled,
        ),
        errorStyle: AppTextStyles.f12w400.copyWith(color: AppColors.red),
        filled: true,
        fillColor: AppColors.lightGrey,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.stroke),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.stroke),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.red),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.primary, width: 2),
        ),
      ),
      cardTheme: CardThemeData(
        color: AppColors.cardBackground,
        elevation: 4,
        shadowColor: AppColors.cardShadow,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.white,
        elevation: 4,
      ),
    );
    return baseTheme.copyWith(extensions: [colors]);
  }

  static ThemeColors get colors => const ThemeColors(
    primary: AppColors.primary,
    primaryLight: AppColors.primaryLight,
    secondary: AppColors.darkGrey,
    backgroundPrimary: AppColors.scaffoldBg,
    backgroundSecondary: AppColors.lightGrey,
    inputBackground: AppColors.lightGrey,
    tabBar: AppColors.grey,
    stroke: AppColors.stroke,
    textPrimary: AppColors.textPrimary,
    textSecondary: AppColors.textSecondary,
    textDisabled: AppColors.textDisabled,
  );

  static TextTheme _getTextTheme({required Color textColor}) {
    return const TextTheme(
      displayLarge: TextStyle(),
      displayMedium: TextStyle(),
      displaySmall: TextStyle(),
      headlineLarge: TextStyle(),
      headlineMedium: TextStyle(),
      headlineSmall: TextStyle(),
      titleLarge: TextStyle(),
      titleMedium: TextStyle(),
      titleSmall: TextStyle(),
      bodyLarge: TextStyle(),
      bodyMedium: TextStyle(),
      bodySmall: TextStyle(),
      labelLarge: TextStyle(),
      labelMedium: TextStyle(),
      labelSmall: TextStyle(),
    ).apply(
      displayColor: textColor,
      decorationColor: textColor,
      bodyColor: textColor,
      fontFamily: 'Montserrat',
    );
  }
}
