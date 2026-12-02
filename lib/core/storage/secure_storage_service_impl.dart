
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:restro_app/core/storage/storage_keys.dart';

import 'secure_storage_service.dart';

class SecureStorageServiceImpl implements SecureStorageService {
  SecureStorageServiceImpl(this._storage);

  final FlutterSecureStorage _storage;

  // Generic storage operations

  @override
  Future<void> write({
    required String key,
    required String value,
  }) async {
    await _storage.write(key: key, value: value);
  }

  @override
  Future<String?> read({
    required String key,
  }) async {
    return _storage.read(key: key);
  }

  @override
  Future<void> delete({
    required String key,
  }) async {
    await _storage.delete(key: key);
  }

  @override
  Future<bool> containsKey({
    required String key,
  }) async {
    return _storage.containsKey(key: key);
  }

  @override
  Future<void> deleteAll() async {
    await _storage.deleteAll();
  }

  // Token-specific operations



  @override
  Future<void> saveAccessToken(String token) {
    return write(
      key: StorageKeys.accessToken,
      value: token,
    );
  }

  @override
  Future<void> saveRefreshToken(String token) {
    return write(
      key: StorageKeys.refreshToken,
      value: token,
    );
  }

  @override
  Future<String?> getAccessToken() {
    return read(key: StorageKeys.accessToken);
  }

  @override
  Future<String?> getRefreshToken() {
    return read(key: StorageKeys.refreshToken);
  }

  @override
  Future<void> clearTokens() async {
    await delete(key: StorageKeys.accessToken);
    await delete(key: StorageKeys.refreshToken);
  }
}
