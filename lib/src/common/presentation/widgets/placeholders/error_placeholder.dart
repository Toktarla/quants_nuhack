import 'package:flutter/material.dart';
import 'package:ai_bank/src/common/utils/extensions/context_extension.dart';
import 'package:ai_bank/src/config/styles/app_colors.dart';
import 'package:ai_bank/src/config/styles/app_textstyles.dart';

class ErrorPlaceholder extends StatelessWidget {
  const ErrorPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, size: 48, color: AppColors.red),
          const SizedBox(height: 10),
          Text(
            context.localization.error,
            style: AppTextStyles.f20w700,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            context.localization.somethingWentWrong,
            style: AppTextStyles.f16w500,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
