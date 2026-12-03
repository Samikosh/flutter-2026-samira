import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:users_api/features/users/user.dart';
import 'package:users_api/features/users/geo.dart';
import '../../fakes/user_fixture.dart';

void main() {
  test('parses name, city and latitude of user 1', () {
    final u = User.fromJson(jsonDecode(userJson) as Map<String, dynamic>);
    expect(u.name, 'Leanne Graham');
    expect(u.address.city, 'Gwenborough');
    expect(u.address.geo.lat, -37.3159);
  });
  test('rejects a string id', () {
    final json = jsonDecode(userJson) as Map<String, dynamic>;
    json['id'] = '1';
    expect(() => User.fromJson(json), throwsA(isA<TypeError>()));
  });
  test('Geo rejects numeric latitude', () {
    expect(() => Geo.fromJson({'lat': -37.3159, 'lng': '81.1496'}),
        throwsA(isA<TypeError>()));
  });
}
