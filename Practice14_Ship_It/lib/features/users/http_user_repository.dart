import 'package:users_api/core/api/api_client.dart';
import 'package:users_api/core/api/api_exception.dart';
import 'package:users_api/features/users/user.dart';
import 'package:users_api/features/users/users_cache.dart';
import 'package:users_api/features/users/users_result.dart';
import 'user_repository.dart';

class HttpUserRepository implements UserRepository {
  HttpUserRepository.new(this.api, {this.cache});
  final ApiClient api;
  final UsersCache? cache;
  User _parse(dynamic value) {
    try {
      return User.fromJson(value as Map<String, dynamic>);
    } on TypeError {
      final address = value is Map ? value['address'] : null;
      final geo = address is Map ? address['geo'] : null;
      if (geo is Map && geo['lat'] is! String) {
        throw const BadResponseException('users: lat is not a String');
      }
      throw const BadResponseException('users: incorrect field type');
    } on FormatException {
      throw const BadResponseException('users: invalid coordinate');
    }
  }

  Future<UsersResult> getAll() async {
    try {
      final data = await api.get('/users');
      if (data is! List)
        throw const BadResponseException('users: expected a list');
      final users = data.map(_parse).toList();
      await cache?.save(users);
      return UsersResult(users);
    } on NoConnectionException {
      final saved = await cache?.read();
      if (saved == null) rethrow;
      return UsersResult(saved, cached: true);
    }
  }

  Future<User> getById(int id) async => _parse(await api.get('/users/$id'));
  Future<User> create(User draft) async =>
      _parse(await api.post('/users', draft.toJson()));
}
