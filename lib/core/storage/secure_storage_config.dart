import 'package:flutter_secure_storage/flutter_secure_storage.dart';

abstract final class SecureStorageConfig {
  static const FlutterSecureStorage storage = FlutterSecureStorage(
    aOptions: AndroidOptions(),
    iOptions: IOSOptions(accessibility: KeychainAccessibility.first_unlock),
  );
}
