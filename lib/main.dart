import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restro_app/core/di/injection.dart';
import 'package:restro_app/core/localization/locale_cubit.dart';
import 'package:restro_app/core/localization/locale_state.dart';
import 'package:restro_app/core/navigation/app_router.dart';
import 'package:flutter/material.dart';
import 'package:restro_app/l10n/app_localizations.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupDependencies();
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => getIt<LocaleCubit>()..loadLocale()),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final _locale = [Locale('en'), Locale('ne'), Locale('hi')];
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LocaleCubit, LocaleState>(
      builder: (context, state) {
        return MaterialApp.router(
          debugShowCheckedModeBanner: false,
          routerConfig: AppRouter.router,
          locale: state.locale,

          supportedLocales: _locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          title: 'Restro ERP',
          theme: ThemeData(
            colorScheme: .fromSeed(seedColor: Colors.deepPurple),
          ),
        );
      },
    );
  }
}

/// Some useful flutter commands:
///
/// Localization -> Generate localization files: flutter gen-l10n
///
///
