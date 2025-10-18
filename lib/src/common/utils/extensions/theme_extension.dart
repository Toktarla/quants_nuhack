import 'package:flutter/material.dart';
import 'package:ai_bank/src/config/styles/theme_colors.dart';

extension ThemeExtension on ThemeData {
  IColors get colors => extension<IColors>()!;
}

extension ThemeModeExtension on ThemeMode {
  R when<R>({
    required R Function() light,
    required R Function() dark,
    required R Function() system,
  }) {
    switch (this) {
      case ThemeMode.light:
        return light();
      case ThemeMode.dark:
        return dark();
      case ThemeMode.system:
        return system();
    }
  }
}
