import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ai_bank/src/common/constants/app_routes.dart';
import 'package:ai_bank/src/common/presentation/pages/router_error_page.dart';
import 'package:ai_bank/src/config/router/routes.dart' show appRoutes;

export 'package:go_router/go_router.dart';

/// This line declares a global key variable which is used to access the
/// `NavigatorState` object associated with a widget.
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

String? getCurrentPath() {
  if (navigatorKey.currentContext != null) {
    final routerDelegate = GoRouter.of(
      navigatorKey.currentContext!,
    ).routerDelegate;
    final lastMatch = routerDelegate.currentConfiguration.last;
    final matchList = lastMatch is ImperativeRouteMatch
        ? lastMatch.matches
        : routerDelegate.currentConfiguration;
    final location = matchList.uri.toString();
    return location;
  } else {
    return null;
  }
}

/// This function returns a [CustomTransitionPage] widget with default
/// fade animation.
CustomTransitionPage<T> buildPageWithDefaultTransition<T>({
  required GoRouterState state,
  required Widget child,
}) => CustomTransitionPage<T>(
  key: state.pageKey,
  child: child,
  transitionsBuilder: (_, animation, __, child) =>
      FadeTransition(opacity: animation, child: child),
);

/// This function returns a [NoTransitionPage] widget with no animation.
CustomTransitionPage<T> buildPageWithNoTransition<T>({
  required GoRouterState state,
  required Widget child,
}) => NoTransitionPage<T>(key: state.pageKey, child: child);

/// This function returns a dynamic [Page] widget based on the input parameters.
/// It uses the '[buildPageWithDefaultTransition]' function to create a page
/// with a default [fade animation].
Page<dynamic> Function(GoRouterState state) defaultPageBuilder<T>(
  Widget child,
) =>
    (state) => buildPageWithDefaultTransition<T>(state: state, child: child);

/// [createRouter] is a factory function that creates a [GoRouter] instance
/// with all routes.
GoRouter createRouter({required bool firstRun}) {
  return GoRouter(
    initialLocation: AppRoutes.splash.path,
    navigatorKey: navigatorKey,
    errorBuilder: (_, state) {
      final error = state.matchedLocation;
      return RouterErrorPage(error: error);
    },
    routes: appRoutes,
  );
}
