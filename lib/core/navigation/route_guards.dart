import 'package:restro_app/core/navigation/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:restro_app/core/navigation/route_names/route_names.dart';

abstract final class RouteGuards {
  static bool _isAuthenticated = false;

  static bool get isAuthenticated => _isAuthenticated;

  static final ChangeNotifier _refreshNotifier = ChangeNotifier();

  static Listenable get refreshListenable => _refreshNotifier;

  static void updateAuthentication(bool value) {
    if (_isAuthenticated == value) return;

    _isAuthenticated = value;
    _refreshNotifier.notifyListeners();
  }

  static final Set<String> _publicRoutes = {
    RouteNames.splash.path,
    RouteNames.auth.login.path,
    RouteNames.auth.onBoarding.path,
  };

  static String? redirect(String location) {
    final isPublicRoute = _publicRoutes.contains(location);
    final isLoggingIn = location == RouteNames.auth.login.path;
    // final isSplash = location == AppRoutes.splash.path;

    if (isAuthenticated && isLoggingIn) {
      // return AppRoutes.chats.path
      return null;
    }

    if (isPublicRoute) return null;

    if (!isAuthenticated) return RouteNames.auth.login.path;

    return null;
  }
}
