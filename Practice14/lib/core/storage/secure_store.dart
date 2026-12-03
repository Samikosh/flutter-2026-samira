import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStore {
  SecureStore(this.storage);
  final FlutterSecureStorage storage;
  Future<String?> read() => storage.read(key: 'profile.name');
  Future<void> save(String name) =>
      storage.write(key: 'profile.name', value: name);
}
