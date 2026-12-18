import 'package:dio/dio.dart';
import 'package:restro_app/core/localization/locale_cubit.dart';
import 'package:restro_app/core/logging/logging_service.dart';
import 'package:restro_app/core/navigation/app_router.dart';
import 'package:restro_app/core/navigation/navigation_service.dart';
import 'package:restro_app/core/network/cancellation/request_cancellation.dart';
import 'package:restro_app/core/network/dio_client.dart';
import 'package:restro_app/core/network/interceptors/auth_interceptor.dart';
import 'package:restro_app/core/network/interceptors/logging_interceptor.dart';
import 'package:restro_app/core/network/interceptors/retry_interceptor.dart';
import 'package:restro_app/core/network/network_client.dart';
import 'package:restro_app/core/storage/secure_storage_config.dart';
import 'package:restro_app/core/storage/secure_storage_service.dart';
import 'package:restro_app/core/storage/secure_storage_service_impl.dart';
import 'package:get_it/get_it.dart';

import 'package:restro_app/core/network/network_config.dart';

final getIt = GetIt.instance;

Future<void> setupDependencies() async {
  // Logging service
  getIt.registerLazySingleton<LoggingService>(() => LoggingService());

  getIt.registerLazySingleton<SecureStorageService>(
    () => SecureStorageServiceImpl(SecureStorageConfig.storage),
  );

  getIt.registerLazySingleton<Dio>(
    () => Dio(
      BaseOptions(
        baseUrl: NetworkConfig.baseUrl,
        connectTimeout: NetworkConfig.connectTimeout,
        receiveTimeout: NetworkConfig.receiveTimeout,
        sendTimeout: NetworkConfig.sendTimeout,
        headers: NetworkConfig.defaultHeaders,
      ),
    ),
  );

  getIt.registerLazySingleton<AuthInterceptor>(
    () => AuthInterceptor(tokenProvider: getIt<SecureStorageService>()),
  );

  getIt.registerLazySingleton<RetryInterceptor>(
    () => RetryInterceptor(dio: getIt<Dio>()),
  );

  getIt.registerLazySingleton<LoggingInterceptor>(
    () => LoggingInterceptor(logger: getIt<LoggingService>()),
  );

  getIt.registerLazySingleton<DioClient>(
    () => DioClient(
      dio: getIt<Dio>(),
      authInterceptor: getIt<AuthInterceptor>(),
      retryInterceptor: getIt<RetryInterceptor>(),
      loggingInterceptor: getIt<LoggingInterceptor>(),
      cancellation: RequestCancellation(),
    ),
  );
  // Network client
  getIt.registerLazySingleton<NetworkClient>(
    () => NetworkClient(dioClient: getIt<DioClient>()),
  );

  getIt.registerLazySingleton<NavigationService>(
    () => NavigationService(AppRouter.router),
  );

  getIt.registerLazySingleton<LocaleCubit>(
    () => LocaleCubit(getIt<SecureStorageService>()),
  );
}

LoggingService get loggingService => getIt<LoggingService>();
DioClient get dioClient => getIt<DioClient>();
NetworkClient get networkClient => getIt<NetworkClient>();
NavigationService get nav => getIt<NavigationService>();
SecureStorageService get secureStorageService => getIt<SecureStorageService>();
LocaleCubit get localeCubit => getIt<LocaleCubit>();
