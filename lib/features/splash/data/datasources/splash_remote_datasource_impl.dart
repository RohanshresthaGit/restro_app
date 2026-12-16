import 'package:restro_app/core/di/injection.dart';
import 'package:restro_app/core/network/endpoints.dart';
import 'package:restro_app/core/network/errors/either.dart';
import 'package:restro_app/core/storage/secure_storage_service.dart';
import 'package:restro_app/core/storage/storage_keys.dart';
import 'package:restro_app/features/splash/data/datasources/splash_remote_datasource.dart';

class SplashRemoteDatasourceImpl extends SplashRemoteDataSource {
  final SecureStorageService secureStorageService;
  SplashRemoteDatasourceImpl(this.secureStorageService);

  @override
  Future<Either<bool, bool>> isOnBoardingCompleted() async {
    final isOnBoardingCompleted = await secureStorageService.readString(
      key: StorageKeys.onBoardingStatus,
    );
    if (isOnBoardingCompleted == null || isOnBoardingCompleted == 'false') {
      return Left(false);
    } else {
      return Right(true);
    }
  }

  @override
  Future<Either<bool, bool>> isTokenAvailable() async {
    final token = await secureStorageService.readString(key: StorageKeys.accessToken);
    if (token == null || token.isEmpty) {
      return Left(false);
    } else {
      return Right(true);
    }
  }

  @override
  Future<Either<bool, bool>> checkServerStatus() async {
    final response = await networkClient.get(Endpoints.checkServerHealth);

    if (response.statusCode == 200 && response.data['success']) {
      return Right(true);
    } else {
      return Left(false);
    }
  }
}
