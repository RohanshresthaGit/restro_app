import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restro_app/core/storage/secure_storage_service.dart';
import 'package:restro_app/core/storage/storage_keys.dart';
import 'package:restro_app/features/splash/presentation/bloc/splash_state.dart';

class SplashCubit extends Cubit<SplashState> {
  SplashCubit(this.secureStorageService) : super(SplashInitial());
  final SecureStorageService secureStorageService;

  Future<bool> isOnboardingCompleted() async {
    return await secureStorageService.readBool(
          key: StorageKeys.onBoardingStatus,
        ) ??
        false;
  }

  Future<bool> isTokenAvailable() async {
    return await secureStorageService.readBool(key: StorageKeys.accessToken) ??
        false;
  }

  void startApp() async {
    final (onboardingDone, tokenAvailable) = await (
      isOnboardingCompleted(),
      isTokenAvailable(),
    ).wait;

    if (!onboardingDone) {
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
