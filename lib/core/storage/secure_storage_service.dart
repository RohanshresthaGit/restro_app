abstract interface class SecureStorageService {
  Future<void> writeString({required String key, required String value});
  Future<void> writeBool({required String key, required bool value});
  Future<void> writeInt({required String key, required int value});

  Future<int?> readInt({required String key});
  Future<String?> readString({required String key});
  Future<bool?> readBool({required String key});

  Future<void> delete({required String key});

  Future<bool> containsKey({required String key});
  Future<void> deleteAll();

  Future<void> saveAccessToken(String token);
  Future<void> saveRefreshToken(String token);
  Future<String?> getAccessToken();
  Future<String?> getRefreshToken();
  Future<void> clearTokens();
}
