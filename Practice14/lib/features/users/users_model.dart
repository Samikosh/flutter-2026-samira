import 'package:flutter/foundation.dart';

import 'package:users_api/core/api/api_exception.dart';
import 'package:users_api/features/users/user.dart';
import 'package:users_api/features/users/user_repository.dart';

class UsersModel extends ChangeNotifier {
  UsersModel(this._repo);
  final UserRepository _repo;
  List<User> items = [];
  bool loading = false, cached = false;
  ApiException? error;
  String query = '';
  void filter(String value) {
    query = value;
    notifyListeners();
  }

  List<User> get visible => items
      .where((u) => u.name.toLowerCase().contains(query.trim().toLowerCase()))
      .toList();
  Future<void> load() async {
    if (loading) return;
    loading = true;
    error = null;
    notifyListeners();
    try {
      final result = await _repo.getAll();
      items = result.items;
      cached = result.cached;
    } on ApiException catch (e) {
      error = e;
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  Future<User?> create(User draft) async {
    try {
      final created = await _repo.create(draft);
      items = [created, ...items];
      notifyListeners();
      return created;
    } on ApiException catch (e) {
      error = e;
      notifyListeners();
      return null;
    }
  }
}
