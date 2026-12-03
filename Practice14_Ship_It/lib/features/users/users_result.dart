import 'package:users_api/features/users/user.dart';

class UsersResult {
  const UsersResult(this.items, {this.cached = false});
  final List<User> items;
  final bool cached;
}
