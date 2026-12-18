import 'package:dio/dio.dart';
import 'package:restro_app/core/di/injection.dart';
import 'package:restro_app/core/network/endpoints.dart';
import 'package:restro_app/core/storage/secure_storage_service.dart';
import 'package:restro_app/core/storage/storage_keys.dart';
import 'package:restro_app/features/splash/data/datasources/splash_remote_datasource.dart';

class SplashRemoteDatasourceImpl implements SplashRemoteDataSource {
  final SecureStorageService secureStorageService;
  SplashRemoteDatasourceImpl(this.secureStorageService);

  @override
  Future<bool> isOnBoardingCompleted() async {
    final isOnBoardingCompleted = await secureStorageService.readString(
      key: StorageKeys.onBoardingStatus,
    );
    if (isOnBoardingCompleted == null || isOnBoardingCompleted == 'false') {
      return (false);
    } else {
      return (true);
    }
  }

  @override
  Future<bool> isTokenAvailable() async {
    final token = await secureStorageService.readString(
      key: StorageKeys.accessToken,
    );
    if (token == null || token.isEmpty) {
      return false;
    } else {
      return true;
    }
  }

  @override
  Future<bool> checkServerStatus() async {
    try {
      final response = await networkClient.get(
        Endpoints.checkServerHealth,
        options: Options(extra: {'requireAuth': false}),
      );

      if (response.statusCode == 200 && response.data['success']) {
        return true;
      } else {
        return false;
      }
    } catch (e) {
      return false;
    }
  }
}
