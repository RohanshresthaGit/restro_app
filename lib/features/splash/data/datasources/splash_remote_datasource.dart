import 'package:restro_app/core/network/errors/either.dart';

abstract class SplashRemoteDataSource {
 Future<Either<bool, bool>> isOnBoardingCompleted();
 Future<Either<bool, bool>> isTokenAvailable();
 Future<Either<bool, bool>> checkServerStatus();
}