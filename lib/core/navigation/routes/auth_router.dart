import 'package:go_router/go_router.dart';
import 'package:restro_app/core/navigation/app_routes.dart';
import 'package:restro_app/core/navigation/route_names/route_names.dart';
import 'package:restro_app/core/navigation/route_transitions.dart';
import 'package:restro_app/features/splash/splash_screen.dart';

final authRoutes = [
     GoRoute(
        path: RouteNames.auth.login.path,
        name: RouteNames.auth.login.name,
        pageBuilder: (context, state) {
          return RouteTransitions.none(
            key: state.pageKey,
            child: const SplashPage(),
          );
        },
      ),
];