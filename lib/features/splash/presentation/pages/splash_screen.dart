import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restro_app/core/di/injection.dart';
import 'package:restro_app/core/navigation/route_names/route_names.dart';
import 'package:restro_app/features/splash/data/datasources/splash_remote_datasource_impl.dart';
import 'package:restro_app/features/splash/presentation/bloc/splash_bloc.dart';
import 'package:restro_app/features/splash/presentation/bloc/splash_state.dart';
import 'package:restro_app/l10n/app_localizations.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  late final Animation<double> _fadeAnimation;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);

    _scaleAnimation = Tween<double>(
      begin: 0.7,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutBack));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return BlocProvider(
      create: (context) => SplashCubit(
        secureStorageService,
        SplashRemoteDatasourceImpl(secureStorageService),
      )..startApp(),
      child: BlocListener<SplashCubit, SplashState>(
        listener: (context, state) {
          if (state is ServerNotAvailable) {
            nav.replace(RouteNames.serverNotAvailable.path);
          } else if (state is ShowOnboarding) {
            nav.replace(RouteNames.auth.onBoarding.path);
          } else if (state is Unauthenticated) {
            nav.replace(RouteNames.auth.login.path);
          }
          // else if (state is Authenticated) {
          // nav.replace(RouteNames.auth.home.path);
          // }
        },
        child: Scaffold(
          backgroundColor: const Color(0xFF101828),
          body: SafeArea(
            child: Stack(
              children: [
                Center(
                  child: FadeTransition(
                    opacity: _fadeAnimation,
                    child: ScaleTransition(
                      scale: _scaleAnimation,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 90,
                            height: 90,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFF6366F1), Color(0xFF3B82F6)],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(28),
                            ),
                            child: const Icon(
                              Icons.restaurant,
                              color: Colors.white,
                              size: 46,
                            ),
                          ),

                          const SizedBox(height: 24),

                          Text(
                            l10n.restroErp,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 0.5,
                            ),
                          ),

                          const SizedBox(height: 8),

                          Text(
                            l10n.eatDineStayHealthy,
                            style: const TextStyle(
                              color: Color(0xFF98A2B3),
                              fontSize: 14,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                Positioned(
                  bottom: 30,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: FadeTransition(
                      opacity: _fadeAnimation,
                      child: const SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5,
                          color: Color(0xFF6366F1),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
