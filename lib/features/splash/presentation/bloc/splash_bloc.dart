import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restro_app/core/storage/secure_storage_service.dart';
import 'package:restro_app/core/storage/storage_keys.dart';
import 'package:restro_app/features/splash/data/datasources/splash_remote_datasource.dart';
import 'package:restro_app/features/splash/presentation/bloc/splash_state.dart';

class SplashCubit extends Cubit<SplashState> {
  SplashCubit(this.secureStorageService, this.splashRemoteDataSource)
    : super(SplashInitial());
  final SecureStorageService secureStorageService;
  final SplashRemoteDataSource splashRemoteDataSource;

  Future<bool> isOnboardingCompleted() async {
    return splashRemoteDataSource.isOnBoardingCompleted();
    // return await secureStorageService.readBool(
    //       key: StorageKeys.onBoardingStatus,
    //     ) ??
    //     false;
  }

  Future<bool> isTokenAvailable() async {
    return splashRemoteDataSource.isTokenAvailable();
    // final token = await secureStorageService.readString(
    //   key: StorageKeys.accessToken,
    // );
    // return token != null && token.isNotEmpty;
  }

  Future<bool> checkServerStatus() async {
    return splashRemoteDataSource.checkServerStatus();
  }

  void startApp() async {
    final (serverHealthy, onboardingDone, tokenAvailable) = await (
      checkServerStatus(),
      isOnboardingCompleted(),
      isTokenAvailable(),
    ).wait;
    if (!serverHealthy) {
      emit(ServerNotAvailable());
      return;
    } else if (!onboardingDone) {
      emit(ShowOnboarding());
      return;
    } else if (!tokenAvailable) {
      emit(Unauthenticated());
      return;
    } else {
      emit(Authenticated());
      return;
    }
  }

  Future<void> completeOnboarding() async {
    await secureStorageService.writeBool(
      key: StorageKeys.onBoardingStatus,
      value: true,
    );
    emit(Unauthenticated());
  }

  Future<void> logout() async {
    await secureStorageService.delete(key: StorageKeys.accessToken);
    await secureStorageService.delete(key: StorageKeys.refreshToken);
    emit(Unauthenticated());
  }
}
