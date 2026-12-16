import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:restro_app/core/storage/storage_keys.dart';

import 'secure_storage_service.dart';

class SecureStorageServiceImpl implements SecureStorageService {
  SecureStorageServiceImpl(this._storage);

  final FlutterSecureStorage _storage;

  // Generic storage operations

  @override
  Future<void> writeString({required String key, required String value}) async {
    await _storage.write(key: key, value: value);
  }

  @override
  Future<String?> readString({required String key}) async {
    return _storage.read(key: key);
  }

  @override
  Future<void> writeInt({required String key, required int value}) async {
    await _storage.write(key: key, value: value.toString());
  }

  @override
  Future<int?> readInt({required String key}) async {
    final value = await _storage.read(key: key);
    return value != null ? int.tryParse(value) : null;
  }

  @override
  Future<void> writeBool({required String key, required bool value}) async {
    await _storage.write(key: key, value: value.toString());
  }

  @override
  Future<bool?> readBool({required String key}) async {
    final value = await _storage.read(key: key);
    return value != null ? bool.tryParse(value) : null;
  }

  @override
  Future<void> delete({required String key}) async {
    await _storage.delete(key: key);
  }

  @override
  Future<bool> containsKey({required String key}) async {
    return _storage.containsKey(key: key);
  }

  @override
  Future<void> deleteAll() async {
    await _storage.deleteAll();
  }

  // Token-specific operations

  @override
  Future<void> saveAccessToken(String token) {
    return writeString(key: StorageKeys.accessToken, value: token);
  }

  @override
  Future<void> saveRefreshToken(String token) {
    return writeString(key: StorageKeys.refreshToken, value: token);
  }

  @override
  Future<String?> getAccessToken() {
    return readString(key: StorageKeys.accessToken);
  }

  @override
  Future<String?> getRefreshToken() {
    return readString(key: StorageKeys.refreshToken);
  }

  @override
  Future<void> clearTokens() async {
    await delete(key: StorageKeys.accessToken);
    await delete(key: StorageKeys.refreshToken);
  }
}
