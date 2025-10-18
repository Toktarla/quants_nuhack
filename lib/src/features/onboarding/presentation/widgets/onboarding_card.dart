import 'package:flutter/material.dart';
import 'package:ai_bank/src/common/presentation/widgets/buttons/gradient_button.dart';
import 'package:ai_bank/src/common/utils/extensions/context_extension.dart';
import 'package:ai_bank/src/config/styles/app_textstyles.dart';
import 'package:ai_bank/src/features/onboarding/domain/models/onboarding_info_model.dart';

class OnboardingCard extends StatelessWidget {
  const OnboardingCard({
    required this.onboardingInfo,
    required this.onNextPageTap,
    required this.onPreviousPageTap,
    super.key,
  });

  final OnboardingInfoModel onboardingInfo;
  final VoidCallback onNextPageTap;
  final VoidCallback? onPreviousPageTap;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        _ImageView(onboardingInfo.imagePath),
        _ContentView(
          onboardingInfo: onboardingInfo,
          onNextPageTap: onNextPageTap,
          onPreviousPageTap: onPreviousPageTap,
        ),
      ],
    );
  }
}

class _ImageView extends StatelessWidget {
  const _ImageView(this.imagePath);

  final String imagePath;

  @override
  Widget build(BuildContext context) {
    return Image.asset(imagePath, fit: BoxFit.cover);
  }
}

class _ContentView extends StatelessWidget {
  const _ContentView({
    required this.onboardingInfo,
    required this.onNextPageTap,
    required this.onPreviousPageTap,
  });

  final OnboardingInfoModel onboardingInfo;
  final VoidCallback onNextPageTap;
  final VoidCallback? onPreviousPageTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      child: Column(
        spacing: 4,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          if (onboardingInfo.title != null)
            Text(
              onboardingInfo.title!,
              style: AppTextStyles.f16w700,
              textAlign: TextAlign.center,
            ),
          if (onboardingInfo.subTitle != null)
            Text(
              onboardingInfo.subTitle!,
              style: AppTextStyles.f16w500,
              textAlign: TextAlign.center,
            ),
          const SizedBox(height: 17),
          Row(
            spacing: 10,
            children: [
              if (onPreviousPageTap != null)
                Expanded(
                  child: OutlinedButton(
                    onPressed: onPreviousPageTap,
                    child: Text(
                      context.localization.back,
                      style: AppTextStyles.f16w600,
                    ),
                  ),
                ),
              Expanded(
                child: GradientButton(
                  onPressed: onNextPageTap,
                  text: onPreviousPageTap != null
                      ? context.localization.next
                      : context.localization.start,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
