import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ai_bank/src/config/styles/app_colors.dart';

class BackIconButton extends StatelessWidget {
  const BackIconButton({
    this.buttonSize = 36,
    this.iconSize = 24,
    this.padding = const EdgeInsets.all(4),
    this.color = AppColors.primary,
    this.iconColor = AppColors.white,
    super.key,
  });

  final double? buttonSize;
  final double? iconSize;
  final EdgeInsetsGeometry? padding;
  final Color? color;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.pop(),
      child: Container(
        height: buttonSize,
        width: buttonSize,
        alignment: Alignment.center,
        padding: padding,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        child: Icon(Icons.arrow_back, size: iconSize, color: iconColor),
      ),
    );
  }
}
