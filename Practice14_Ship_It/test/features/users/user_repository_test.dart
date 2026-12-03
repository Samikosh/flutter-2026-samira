import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:users_api/core/api/api_exception.dart';
import 'package:users_api/core/api/api_client.dart';
import 'package:users_api/features/users/http_user_repository.dart';

void main() {
  for (final entry
      in {404: isA<NotFoundException>(), 500: isA<ServerException>()}.entries) {
    test('maps HTTP ${entry.key}', () async {
      final repo = HttpUserRepository(ApiClient(MockClient(
          (_) async => http.Response('{"error":"gone"}', entry.key))));
      await expectLater(repo.getById(99), throwsA(entry.value));
    });
  }
  test('maps socket failure', () async {
    final repo = HttpUserRepository(ApiClient(
        MockClient((_) async => throw const SocketException('down'))));
    await expectLater(repo.getById(99), throwsA(isA<NoConnectionException>()));
  });
}
