import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ai_bank/src/config/styles/app_colors.dart';

class AppIconButton extends StatelessWidget {
  const AppIconButton({
    this.icon,
    this.iconPath,
    required this.onPressed,
    this.buttonSize = 36,
    this.iconSize = 24,
    this.backgroundColor = AppColors.primary,
    this.iconColor = AppColors.white,
    this.padding = const EdgeInsets.all(4),
    super.key,
  }) : assert(
         icon != null || iconPath != null,
         'Either icon or iconPath must be provided',
       );

  final IconData? icon;
  final String? iconPath;
  final VoidCallback? onPressed;
  final double buttonSize;
  final double iconSize;
  final Color backgroundColor;
  final Color iconColor;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        height: buttonSize,
        width: buttonSize,
        alignment: Alignment.center,
        padding: padding,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: backgroundColor,
        ),
        child: icon != null
            ? Icon(icon!, size: iconSize, color: iconColor)
            : SvgPicture.asset(
                iconPath!,
                height: iconSize,
                width: iconSize,
                colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
              ),
      ),
    );
  }
}
