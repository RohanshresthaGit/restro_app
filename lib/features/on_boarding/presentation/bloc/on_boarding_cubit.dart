import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restro_app/core/storage/secure_storage_service.dart';
import 'package:restro_app/core/storage/storage_keys.dart';
import 'package:restro_app/features/on_boarding/presentation/bloc/on_boarding_state.dart';

class OnBoardingCubit extends Cubit<OnBoardingState> {
  OnBoardingCubit(this.secureStorage) : super(OnBoardingInitial());

  final SecureStorageService secureStorage;
  int _currentPage = 0;

  int get getCurrentPage => _currentPage;

  void nextPage(int totalPages) {
    if (_currentPage < totalPages - 1) {
      _currentPage++;
      emit(OnBoardingPageChanged(_currentPage));
    } else {
      completeOnBoarding();
    }
  }

  void skipOnBoarding() {
    updateCurrentPage(2);
    completeOnBoarding();
  }

  void previousPage() {
    if (_currentPage > 0) {
      _currentPage--;
      emit(OnBoardingPageChanged(_currentPage));
    }
  }

  void updateCurrentPage(int page) {
    _currentPage = page;
    emit(OnBoardingPageChanged(_currentPage));
  }

  void completeOnBoarding() {
    secureStorage.writeBool(key: StorageKeys.onBoardingStatus, value: true);

    emit(OnBoardingCompleted());
  }
}
