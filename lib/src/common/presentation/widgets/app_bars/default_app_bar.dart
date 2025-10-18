import 'package:flutter/material.dart';
import 'package:ai_bank/src/common/presentation/widgets/app_bars/custom_app_bar.dart';

class DefaultAppBar extends CustomAppBar {
  DefaultAppBar({
    required String title,
    bool showLeadingButton = true,
    super.key,
  }) : super(title: Text(title), showLeadingButton: showLeadingButton);
}
