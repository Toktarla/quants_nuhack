import 'package:flutter/material.dart';
import 'package:ai_bank/src/common/utils/extensions/context_extension.dart';
import 'package:ai_bank/src/config/styles/app_colors.dart';
import 'package:ai_bank/src/config/styles/app_textstyles.dart';

class TextDivider extends StatelessWidget {
  const TextDivider({
    super.key,
    this.text,
    this.color = AppColors.white,
    this.lineColor = AppColors.primary,
  });

  final String? text;
  final Color color;
  final Color lineColor;

  @override
  Widget build(BuildContext context) {
    final dividerText = text ?? context.localization.or;

    return Row(
      children: [
        Expanded(child: Container(height: 2, color: lineColor)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            dividerText,
            style: AppTextStyles.f12w400.copyWith(color: color),
          ),
        ),
        Expanded(child: Container(height: 2, color: lineColor)),
      ],
    );
  }
}
