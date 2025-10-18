import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:ai_bank/src/common/constants/app_constants.dart';
import 'package:ai_bank/src/config/l10n/localization.dart';
import 'package:ai_bank/src/config/styles/app_theme.dart';

class MaterialContext extends StatelessWidget {
  const MaterialContext({required this.routerConfig, super.key});

  final GoRouter routerConfig;

  static final _globalKey = GlobalKey<NavigatorState>();

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      key: _globalKey,
      debugShowCheckedModeBanner: false,
      title: AppConstants.appName,
      locale: const Locale('ru'),
      localizationsDelegates: L10n.delegates,
      supportedLocales: L10n.supportedLocales,
      theme: LightThemeData.getTheme(),
      routerConfig: routerConfig,
      builder: (context, child) {
        child = FToastBuilder()(context, child);

        return child;
      },
    );
  }
}
