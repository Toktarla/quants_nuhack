import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ai_bank/src/common/constants/app_routes.dart';
import 'package:ai_bank/src/common/utils/extensions/context_extension.dart';
import 'package:ai_bank/src/config/styles/app_textstyles.dart';

class RouterErrorPage extends StatelessWidget {
  const RouterErrorPage({required this.error, super.key});
  final String error;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(context.localization.error), centerTitle: true),
    body: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16).copyWith(top: 16),
          child: Text(
            error,
            style: AppTextStyles.f14w600,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        const Spacer(),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: ElevatedButton(
            child: Text(context.localization.backToHome),
            onPressed: () {
              context.go(AppRoutes.home.path);
            },
          ),
        ),
      ],
    ),
  );
}
