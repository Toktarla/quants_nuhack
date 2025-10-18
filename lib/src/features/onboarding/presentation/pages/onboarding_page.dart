import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ai_bank/src/common/constants/app_routes.dart';
import 'package:ai_bank/src/common/presentation/widgets/buttons/app_button.dart';
import 'package:ai_bank/src/common/presentation/widgets/dialogs/toaster.dart';
import 'package:ai_bank/src/common/utils/extensions/context_extension.dart';
import 'package:ai_bank/src/config/database/preferences/app_config_manager.dart';
import 'package:ai_bank/src/config/gen/assets.gen.dart';
import 'package:ai_bank/src/config/router/router.dart';
import 'package:ai_bank/src/config/styles/app_colors.dart';
import 'package:ai_bank/src/config/styles/app_textstyles.dart';

enum UserType { tourist, resident }

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _controller = PageController();
  String? _selectedUserType;

  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        systemNavigationBarColor: Colors.transparent,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (navigatorKey.currentContext != null) {
        fToast.init(navigatorKey.currentContext!);
      }
    });
  }

  Future<void> _onNextPage() async {
    await _controller.nextPage(
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeInOut,
    );
  }

  void _selectUserType(UserType userType) async {
    setState(() {
      _selectedUserType = userType.name;
    });
    await AppConfigManager.instance.setUserType(userType: userType.name);
    _onNextPage();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView.builder(
        controller: _controller,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: 3,
        itemBuilder: (context, index) {
          switch (index) {
            case 0:
              return _buildPage1();
            case 1:
              return _buildPage2();
            case 2:
              return _buildPage3();
            default:
              return _buildPage1();
          }
        },
      ),
    );
  }

  Widget _buildPage1() {
    return Container(
      decoration: BoxDecoration(color: AppColors.primary),
      child: Padding(
        padding: EdgeInsets.only(
          top: MediaQuery.of(context).padding.top + 24,
          left: 12,
          right: 12,
          bottom: 24,
        ),
        child: Column(
          children: [
            Text(
              context.localization.onboarding1Title,
              style: AppTextStyles.f16w700.copyWith(color: AppColors.white),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            Text(
              context.localization.onboarding1Subtitle,
              style: AppTextStyles.f14w500.copyWith(
                color: AppColors.white.withValues(alpha: 0.9),
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 42),
            SizedBox(
              height: 400,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Positioned(
                    left: 0,
                    top: 40,
                    child: Assets.images.esimcard.image(
                      width: 80,
                      height: 80,
                      fit: BoxFit.contain,
                    ),
                  ),
                  Positioned(
                    left: 0,
                    top: 180,
                    child: Assets.images.location.image(
                      width: 80,
                      height: 80,
                      fit: BoxFit.contain,
                    ),
                  ),
                  Positioned(
                    right: 0,
                    top: 80,
                    child: Assets.images.security.image(
                      width: 80,
                      height: 80,
                      fit: BoxFit.contain,
                    ),
                  ),
                  Positioned(
                    right: 0,
                    top: 220,
                    child: Assets.images.robot.image(
                      width: 80,
                      height: 80,
                      fit: BoxFit.contain,
                    ),
                  ),
                  Center(
                    child: Assets.images.stPhone.image(
                      height: 400,
                      fit: BoxFit.contain,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: AppButton(
                text: context.localization.next,
                onPressed: _onNextPage,
                style: AppButtonStyles.primary(context),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPage2() {
    return Container(
      decoration: BoxDecoration(color: AppColors.primary),
      child: Stack(
        children: [
          Positioned.fill(
            child: Assets.images.onboarding.image(fit: BoxFit.cover),
          ),
          Padding(
            padding: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top + 24,
              left: 24,
              right: 24,
              bottom: 24,
            ),
            child: Column(
              children: [
                Text(
                  context.localization.onboarding2Title,
                  style: AppTextStyles.f16w700.copyWith(color: AppColors.white),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                Text(
                  context.localization.onboarding2Subtitle,
                  style: AppTextStyles.f14w500.copyWith(
                    color: AppColors.white.withValues(alpha: 0.9),
                  ),
                  textAlign: TextAlign.center,
                ),
                const Spacer(),
                Column(
                  children: [
                    SizedBox(
                      width: double.infinity,
                      child: AppButton(
                        text: context.localization.iAmTourist,
                        onPressed: () => _selectUserType(UserType.tourist),
                        style: AppButtonStyles.primary(context),
                      ),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: AppButton(
                        text: context.localization.iAmResident,
                        onPressed: () => _selectUserType(UserType.resident),
                        style: AppButtonStyles.primary(context),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPage3() {
    return Container(
      decoration: BoxDecoration(color: AppColors.primary),
      child: Padding(
        padding: EdgeInsets.only(
          top: MediaQuery.of(context).padding.top + 24,
          left: 24,
          right: 24,
          bottom: 24,
        ),
        child: Column(
          children: [
            Text(
              context.localization.onboarding3Title,
              style: AppTextStyles.f16w700.copyWith(color: AppColors.white),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            Text(
              context.localization.onboarding3Subtitle,
              style: AppTextStyles.f14w500.copyWith(
                color: AppColors.white.withValues(alpha: 0.9),
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 42),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Assets.images.subscription.image(
                  width: 180,
                  height: 250,
                  fit: BoxFit.cover,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    spacing: 12,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildCheckItem(
                        context,
                        context.localization.insuranceIn2Minutes,
                      ),
                      _buildCheckItem(
                        context,
                        context.localization.profitableEsimPackages,
                      ),
                      _buildCheckItem(
                        context,
                        '${context.localization.aiChat} 24/7',
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const Spacer(),
            Row(
              children: [
                Expanded(
                  child: AppButton(
                    text: context.localization.login,
                    onPressed: () async {
                      await AppConfigManager.instance.setFirstRun(value: false);
                      if (!mounted) return;
                      context.go(AppRoutes.home.path);
                    },
                    style: AppButtonStyles.primary(context),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: AppButton(
                    text: context.localization.registration,
                    onPressed: () async {
                      await AppConfigManager.instance.setFirstRun(value: false);
                      if (!mounted) return;
                      // For tourists: go to registration page
                      // For residents: go to login page (registration is automatic)
                      if (_selectedUserType == UserType.tourist.name) {
                        context.go(AppRoutes.home.path);
                      } else {
                        context.go(AppRoutes.home.path);
                      }
                    },
                    style: AppButtonStyles.primary(context),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCheckItem(BuildContext context, String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(Icons.check, color: AppColors.green, size: 20),
        const SizedBox(width: 4),
        Expanded(
          child: Text(
            text,
            style: AppTextStyles.f16w600.copyWith(color: AppColors.textPrimary),
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.manual,
      overlays: SystemUiOverlay.values,
    );
    super.dispose();
  }
}
