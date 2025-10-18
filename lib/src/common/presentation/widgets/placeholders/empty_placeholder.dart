import 'package:flutter/material.dart';
import 'package:ai_bank/src/common/utils/extensions/context_extension.dart';
import 'package:ai_bank/src/config/gen/assets.gen.dart';
import 'package:ai_bank/src/config/styles/app_colors.dart';
import 'package:ai_bank/src/config/styles/app_textstyles.dart';

class EmptyPlaceholder extends StatelessWidget {
  const EmptyPlaceholder({this.mini = false, super.key});

  final bool mini;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Assets.icons.empty.svg(
            width: mini ? 48 : 64,
            height: mini ? 48 : 64,
            colorFilter: const ColorFilter.mode(
              AppColors.white,
              BlendMode.srcIn,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            context.localization.notFound,
            style: AppTextStyles.f16w600.copyWith(
              color: AppColors.white,
              fontSize: mini ? 16 : 20,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
