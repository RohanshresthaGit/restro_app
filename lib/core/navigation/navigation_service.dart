
import 'package:go_router/go_router.dart';

class NavigationService {
  NavigationService(this._router);

  final GoRouter _router;

  // Current location
  String get currentLocation =>
      _router.routeInformationProvider.value.uri.toString();

  // Navigate and clear the previous navigation stack
  void go(String location, {Object? extra}) {
    _router.go(location, extra: extra);
  }

  void goNamed(
    String name, {
    Map<String, String> pathParameters = const {},
    Map<String, dynamic> queryParameters = const {},
    Object? extra,
  }) {
    _router.goNamed(
      name,
      pathParameters: pathParameters,
      queryParameters: queryParameters,
      extra: extra,
    );
  }

  // Push a new route
  Future<T?> push<T extends Object?>(
    String location, {
    Object? extra,
  }) {
    return _router.push<T>(location, extra: extra);
  }

  Future<T?> pushNamed<T extends Object?>(
    String name, {
    Map<String, String> pathParameters = const {},
    Map<String, dynamic> queryParameters = const {},
    Object? extra,
  }) {
    return _router.pushNamed<T>(
      name,
      pathParameters: pathParameters,
      queryParameters: queryParameters,
      extra: extra,
    );
  }

  // Replace the current route with a new route
  Future<T?> pushReplacement<T extends Object?>(
    String location, {
    Object? extra,
  }) {
    return _router.pushReplacement<T>(
      location,
      extra: extra,
    );
  }

  Future<T?> pushReplacementNamed<T extends Object?>(
    String name, {
    Map<String, String> pathParameters = const {},
    Map<String, dynamic> queryParameters = const {},
    Object? extra,
  }) {
    return _router.pushReplacementNamed<T>(
      name,
      pathParameters: pathParameters,
      queryParameters: queryParameters,
      extra: extra,
    );
  }

  // Replace while preserving the page key
  Future<T?> replace<T extends Object?>(
    String location, {
    Object? extra,
  }) {
    return _router.replace<T>(
      location,
      extra: extra,
    );
  }

  Future<T?> replaceNamed<T extends Object?>(
    String name, {
    Map<String, String> pathParameters = const {},
    Map<String, dynamic> queryParameters = const {},
    Object? extra,
  }) {
    return _router.replaceNamed<T>(
      name,
      pathParameters: pathParameters,
      queryParameters: queryParameters,
      extra: extra,
    );
  }

  // Pop the current route
  bool pop<T extends Object?>([T? result]) {
    if (!_router.canPop()) return false;

    _router.pop<T>(result);
    return true;
  }

  bool canPop() => _router.canPop();

  // Re-evaluate redirects
  void refresh() {
    _router.refresh();
  }
}
