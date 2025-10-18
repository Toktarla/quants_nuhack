import 'package:flutter/material.dart';

abstract final class AppColors {
  // Primary colors - Lime yellowish greenish
  static const Color primary = Color(0xFF9ACD32); // Lime green
  static const Color primaryLight = Color(0xFFADFF2F); // Light lime
  static const Color primaryDark = Color(0xFF7CB518); // Dark lime

  // Background colors
  static const Color white = Colors.white;
  static const Color black = Colors.black;
  static const Color scaffoldBg = white;

  // Text colors
  static const Color textPrimary = black;
  static const Color textSecondary = Color(0xFF666666);
  static const Color textDisabled = Color(0xFF999999);

  // Neutral colors
  static const Color grey = Color(0xFF9098A7);
  static const Color lightGrey = Color(0xFFF5F5F5);
  static const Color darkGrey = Color(0xFF333333);
  static const Color neutralGray = Color(0xFFCCCFD3);

  // Border and stroke
  static const Color stroke = Color(0xFFE0E0E0);
  static const Color border = Color(0xFFE0E0E0);

  // Status colors
  static const Color red = Color(0xFFFF472B);
  static const Color green = Color(0xFF4CAF50);
  static const Color blue = Color(0xFF2196F3);
  static const Color orange = Color(0xFFFF9800);
  static const Color yellow = Color(0xFFFFEB3B);
  static const Color purple = Color(0xFF9C27B0);
  static const Color teal = Color(0xFF009688);

  // Card colors
  static const Color cardBackground = white;
  static const Color cardShadow = Color(0x1A000000);
}
