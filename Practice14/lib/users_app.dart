import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'features/settings/settings_model.dart';
import 'features/users/users_screen.dart';

class UsersApp extends StatelessWidget {
  const UsersApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: context.watch<SettingsModel>().dark
          ? ThemeMode.dark
          : ThemeMode.light,
      home: const UsersScreen());
}
