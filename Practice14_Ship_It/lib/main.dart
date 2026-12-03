import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:provider/provider.dart';
import 'package:users_api/features/users/users_model.dart';
import 'users_app.dart';
import 'package:users_api/features/auth/auth_model.dart';
import 'package:users_api/features/settings/settings_model.dart';
import 'package:users_api/core/storage/secure_store.dart';
import 'core/api/api_client.dart';
import 'core/env.dart';
import 'package:http/http.dart' as http;
import 'features/users/http_user_repository.dart';
import 'features/users/user_repository.dart';
import 'features/users/users_cache.dart';
import 'demo/fake_user_repository.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = SharedPreferencesAsync();
  final api = ApiClient(http.Client(), host: Env.host);
  final UserRepository repo = Env.useFakes
      ? FakeUserRepository()
      : HttpUserRepository(api, cache: UsersCache(prefs));
  // final UserRepository repo = FakeUserRepository();
  runApp(MultiProvider(providers: [
    ChangeNotifierProvider(create: (_) => UsersModel(repo)..load()),
    ChangeNotifierProvider(
        create: (_) =>
            AuthModel(SecureStore(const FlutterSecureStorage()))..restore()),
    ChangeNotifierProvider(create: (_) => SettingsModel(prefs)..restore()),
  ], child: const UsersApp()));
}
