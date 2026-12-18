
abstract interface class SplashRepository {
  Future<bool> isOnBoardingCompleted();
  Future<bool> isTokenAvailable();
  Future<bool> checkServerStatus();
}
