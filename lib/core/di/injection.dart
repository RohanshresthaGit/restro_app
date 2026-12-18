import 'package:restro_app/core/localization/locale_cubit.dart';
import 'package:restro_app/core/logging/logging_service.dart';
import 'package:restro_app/core/navigation/navigation_service.dart';
import 'package:restro_app/core/network/dio_client.dart';
import 'package:restro_app/core/network/network_client.dart';
import 'package:restro_app/core/storage/secure_storage_config.dart';
import 'package:restro_app/core/storage/secure_storage_service.dart';
import 'package:restro_app/core/storage/secure_storage_service_impl.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

Future<void> setupDependencies() async {
  // Logging service
  getIt.registerLazySingleton<LoggingService>(() => LoggingService());

  // Network client
  getIt.registerLazySingleton<NetworkClient>(
    () => NetworkClient(dioClient: getIt<DioClient>()),
  );

  getIt.registerLazySingleton<NavigationService>(
    () => NavigationService.instance,
  );

  getIt.registerLazySingleton<SecureStorageService>(
    () => SecureStorageServiceImpl(SecureStorageConfig.storage),
  );

  getIt.registerLazySingleton<LocaleCubit>(
    () => LocaleCubit(secureStorageService),
  );
}

LoggingService get loggingService => getIt<LoggingService>();
NetworkClient get networkClient => getIt<NetworkClient>();
NavigationService get nav => getIt<NavigationService>();
SecureStorageService get secureStorageService => getIt<SecureStorageService>();
LocaleCubit get localeCubit => getIt<LocaleCubit>();
