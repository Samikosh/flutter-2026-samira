import '../features/users/user.dart';
import '../features/users/geo.dart';
import '../features/users/address.dart';
import '../features/users/user_repository.dart';
import '../features/users/users_result.dart';
import '../core/api/api_exception.dart';

class FakeUserRepository implements UserRepository {
  FakeUserRepository({this.fail = false, this.delay = Duration.zero});
  final bool fail;
  final Duration delay;
  final _users = [
    _demoUser(1, 'Samira', 'Almaty', 43.24, 76.89),
    _demoUser(2, 'Dana', 'Astana', 51.16, 71.47),
  ];
  static User _demoUser(
          int id, String name, String city, double lat, double lng) =>
      User(
          id: id,
          name: name,
          username: name.toLowerCase(),
          email: '${name.toLowerCase()}@example.com',
          phone: '',
          website: null,
          address: Address(
              street: '',
              suite: '',
              city: city,
              zipcode: '',
              geo: Geo(lat: lat, lng: lng)),
          company: (name: '', catchPhrase: ''));
  Future<void> _check() async {
    if (delay != Duration.zero) await Future<void>.delayed(delay);
    if (fail) throw const NoConnectionException();
  }

  @override
  Future<UsersResult> getAll() async {
    await _check();
    return UsersResult(List.unmodifiable(_users));
  }

  @override
  Future<User> getById(int id) async {
    await _check();
    return _users.firstWhere((u) => u.id == id,
        orElse: () => throw const NotFoundException());
  }

  @override
  Future<User> create(User draft) async {
    await _check();
    final user = User.fromJson({...draft.toJson(), 'id': _users.last.id + 1});
    _users.add(user);
    return user;
  }
}
