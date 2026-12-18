import 'package:restro_app/core/network/errors/either.dart';
import 'package:restro_app/features/splash/data/datasources/splash_remote_datasource.dart';
import 'package:restro_app/features/splash/domain/repositories/splash_repository.dart';

class SplashRepositoryImpl implements SplashRepository {
  final SplashRemoteDataSource remoteDataSource;

  SplashRepositoryImpl(this.remoteDataSource);

  @override
  Future<bool> isOnBoardingCompleted() {
    return remoteDataSource.isOnBoardingCompleted();
  }

  @override
  Future<bool> isTokenAvailable() {
    return remoteDataSource.isTokenAvailable();
  }

  @override
  Future<bool> checkServerStatus() {
    return remoteDataSource.checkServerStatus();
  }
}