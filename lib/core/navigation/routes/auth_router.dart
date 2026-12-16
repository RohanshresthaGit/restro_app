import 'package:go_router/go_router.dart';
import 'package:restro_app/core/navigation/route_names/route_names.dart';
import 'package:restro_app/core/navigation/route_transitions.dart';
import 'package:restro_app/features/auth/presentation/views/login_view.dart';
import 'package:restro_app/features/on_boarding/presentation/pages/on_boarding_view.dart';

final authRoutes = [
  GoRoute(
    path: RouteNames.auth.login.path,
    name: RouteNames.auth.login.name,
    pageBuilder: (context, state) {
      return RouteTransitions.none(
        key: state.pageKey,
        child: const LoginPage(),
      );
    },
  ),
  GoRoute(
    path: RouteNames.auth.onBoarding.path,
    name: RouteNames.auth.onBoarding.name,
    pageBuilder: (context, state) {
      return RouteTransitions.none(
        key: state.pageKey,
        child: const OnBoardingPage(),
      );
    },
  ),
];
