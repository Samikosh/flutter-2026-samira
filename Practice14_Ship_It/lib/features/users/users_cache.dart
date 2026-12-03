import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:users_api/features/users/user.dart';

class UsersCache {
  UsersCache(this._prefs);
  final SharedPreferencesAsync _prefs;
  Future<void> save(List<User> users) => _prefs.setString(
      'users.v1', jsonEncode(users.map((u) => u.toJson()).toList()));
  Future<List<User>?> read() async {
    final raw = await _prefs.getString('users.v1');
    if (raw == null) return null;
    try {
      return (jsonDecode(raw) as List)
          .map((u) => User.fromJson(u as Map<String, dynamic>))
          .toList();
    } on FormatException {
      return null;
    } on TypeError {
      return null;
    }
  }
}
