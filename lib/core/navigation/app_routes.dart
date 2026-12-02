library;

import 'package:restro_app/core/navigation/route_names/route_names.dart';

/// Holds the path and name of each route in the application.
///
/// When maintaining separate classes for route paths and names, developers
/// might forget to register a newly created route in both classes.
///
/// To avoid this, we keep both the path and name together in a single class
/// for each route, ensuring they are always defined in one place.

class AppRoute {
  final String path;
  final String name;

  const AppRoute({required this.path, required this.name});
}

abstract final class AppRoutes {
  static final splash = AppRoute(path: RouteNames.splash.path, name: RouteNames.splash.name);

  // static const auth = ;

  static const chats = AppRoute(path: '/chats', name: 'chats');

  static const friends = AppRoute(path: '/friends', name: 'friends');

  static const settings = AppRoute(path: '/settings', name: 'settings');
}
