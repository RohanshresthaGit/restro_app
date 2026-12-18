import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restro_app/core/storage/secure_storage_service.dart';
import 'package:restro_app/core/storage/storage_keys.dart';

import 'locale_state.dart';

class LocaleCubit extends Cubit<LocaleState> {
  LocaleCubit(this.secureStorageService)
    : super(const LocaleState(locale: Locale('en')));

  final SecureStorageService secureStorageService;

  Future<void> changeLocale(Locale locale) async {
    if (state.locale == locale) return;

    emit(LocaleState(locale: locale));
    secureStorageService.writeString(
      key: StorageKeys.locale,
      value: locale.toString(),
    );
  }

  Future<void> loadLocale() async {
    final localeString = await secureStorageService.readString(
      key: StorageKeys.locale,
    );

    if (localeString != null) {
      final loadedLocale = Locale(localeString);
      emit(LocaleState(locale: loadedLocale));
    }
  }
}
