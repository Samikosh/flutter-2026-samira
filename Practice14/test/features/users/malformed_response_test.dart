import 'dart:convert';
import 'package:users_api/core/api/api_exception.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:users_api/core/api/api_client.dart';
import 'package:users_api/features/users/http_user_repository.dart';
import 'package:users_api/features/users/users_model.dart';
import '../../fakes/user_fixture.dart';

void main() {
  test('reproduce numeric latitude through UsersModel.load', () async {
    final user = jsonDecode(userJson);
    user['address']['geo']['lat'] = -37.3159;
    final repo = HttpUserRepository(ApiClient(MockClient(
      (_) async => http.Response(jsonEncode([user]), 200),
    )));
    final model = UsersModel(repo);
    await model.load();
    expect(
        model.error,
        isA<BadResponseException>()
            .having((e) => e.detail, 'message', 'users: lat is not a String'));
    expect(model.loading, isFalse);
    await expectLater(repo.getAll(), throwsA(isA<BadResponseException>()));
  });
}
