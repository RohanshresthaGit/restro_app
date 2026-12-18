import 'package:restro_app/core/network/errors/either.dart';

abstract class SplashRemoteDataSource {
 Future<bool> isOnBoardingCompleted();
 Future<bool> isTokenAvailable();
 Future<bool> checkServerStatus();
}