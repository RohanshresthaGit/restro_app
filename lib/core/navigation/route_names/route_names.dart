import 'package:restro_app/core/navigation/app_routes.dart';
import 'package:restro_app/core/navigation/route_names/auth_route_names.dart';

abstract final class RouteNames {
    static const splash =  AppRoute(path: '/', name: 'splash');
    static const serverNotAvailable = AppRoute(path: '/server-not-available', name: 'server-not-available');
    static final auth = AuthRouteNames();
}