import 'package:ai_bank/src/common/constants/app_routes.dart';
import 'package:ai_bank/src/config/router/router.dart';
import 'package:ai_bank/src/features/ai_chat/presentation/pages/ai_chat_page.dart';
import 'package:ai_bank/src/features/main/presentation/pages/main_page.dart';
import 'package:ai_bank/src/features/initialization/presentation/pages/splash.dart';

final appRoutes = [
  GoRoute(
    path: AppRoutes.splash.path,
    name: AppRoutes.splash.name,
    pageBuilder: (context, state) =>
        buildPageWithDefaultTransition(state: state, child: const SplashPage()),
  ),
  GoRoute(
    path: AppRoutes.home.path,
    name: AppRoutes.home.name,
    pageBuilder: (context, state) =>
        buildPageWithDefaultTransition(state: state, child: const MainPage()),
  ),
  GoRoute(
    path: AppRoutes.aiChat.path,
    name: AppRoutes.aiChat.name,
    pageBuilder: (context, state) =>
        buildPageWithDefaultTransition(state: state, child: const AiChatPage()),
  ),
];
