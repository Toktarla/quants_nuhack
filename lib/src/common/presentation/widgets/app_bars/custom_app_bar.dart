import 'package:flutter/material.dart';
import 'package:ai_bank/src/common/presentation/widgets/buttons/back_icon_button.dart';
import 'package:ai_bank/src/config/styles/app_colors.dart';
import 'package:ai_bank/src/config/styles/app_textstyles.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({
    this.title,
    this.titleTextStyle,
    this.leading,
    this.leadingWidth = 42,
    this.actions,
    this.centerTitle,
    this.showLeadingButton,
    this.toolbarHeight = 64,
    super.key,
  });

  final Widget? title;
  final TextStyle? titleTextStyle;
  final Widget? leading;
  final double leadingWidth;
  final List<Widget>? actions;
  final bool? centerTitle;
  final bool? showLeadingButton;
  final double? toolbarHeight;

  @override
  Widget build(BuildContext context) => AppBar(
    leading: leading ?? _buildBackButton(context),
    leadingWidth: leadingWidth,
    title: title,
    titleTextStyle: titleTextStyle ?? AppTextStyles.f20w700,
    centerTitle: centerTitle,
    actions: actions,
    backgroundColor: Colors.transparent,
    elevation: 0,
    toolbarHeight: toolbarHeight ?? kToolbarHeight,
    flexibleSpace: Container(
      decoration: const BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
        boxShadow: [
          BoxShadow(color: AppColors.black, blurRadius: 2.0, spreadRadius: 0.0),
        ],
      ),
    ),
  );

  @override
  Size get preferredSize => Size.fromHeight(toolbarHeight ?? kToolbarHeight);

  Widget? _buildBackButton(BuildContext context) {
    if (showLeadingButton ?? ModalRoute.of(context)?.canPop ?? false) {
      return const Padding(
        padding: EdgeInsets.only(left: 8),
        child: BackIconButton(),
      );
    }
    return null;
  }
}
