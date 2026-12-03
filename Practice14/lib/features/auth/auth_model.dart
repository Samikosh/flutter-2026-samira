import 'package:flutter/foundation.dart';
import 'package:users_api/core/storage/secure_store.dart';

class AuthModel extends ChangeNotifier {
  AuthModel(this.store);
  final SecureStore store;
  String name = '';
  Future<void> restore() async {
    name = await store.read() ?? '';
    notifyListeners();
  }

  Future<void> save(String value) async {
    await store.save(value.trim());
    name = value.trim();
    notifyListeners();
  }
}
