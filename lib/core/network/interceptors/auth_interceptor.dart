import 'package:dio/dio.dart' 
      show Interceptor, RequestOptions, RequestInterceptorHandler, DioException, DioExceptionType;
import 'package:restro_app/core/storage/secure_storage_service.dart';

class AuthInterceptor extends Interceptor {
  final SecureStorageService tokenProvider;

    const AuthInterceptor({
    required this.tokenProvider,
  });

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    try {
      final requireAuth = options.extra['requireAuth'] as bool? ?? true;

      if(!requireAuth) return handler.next(options);

      final token = await tokenProvider.getAccessToken();

      if(token != null && token.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer $token';
      } 
       handler.next(options);

    } catch (error, stackTrace) {
      handler.reject(
        DioException(
          requestOptions: options,
          error: error,
          stackTrace: stackTrace,
          type: DioExceptionType.unknown,
        ),
      );

    }
  }
}