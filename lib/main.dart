import 'package:flutter/material.dart';
import 'package:ai_bank/src/config/router/router.dart';
import 'package:ai_bank/src/config/styles/app_theme.dart';

void main() {
  runApp(const AiBankApp());
}

class AiBankApp extends StatelessWidget {
  const AiBankApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'AI Bank',
      theme: LightThemeData.getTheme(),
      routerConfig: createRouter(firstRun: false),
      debugShowCheckedModeBanner: false,
    );
  }
}
