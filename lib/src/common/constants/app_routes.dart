final class AppRoute {
  const AppRoute({required this.name, required this.path});

  final String name;
  final String path;
}

abstract class AppRoutes {
  static const splash = AppRoute(name: 'Splash', path: '/splash');

  static const home = AppRoute(name: 'Home', path: '/home');

  static const aiChat = AppRoute(name: 'AIChat', path: '/ai-chat');

  static const chatHistory = AppRoute(
    name: 'ChatHistory',
    path: '/chat-history',
  );
}
