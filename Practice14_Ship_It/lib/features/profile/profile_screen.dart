import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../auth/auth_model.dart';
import '../auth/login_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final name = context.watch<AuthModel>().name;
    return Scaffold(
        appBar: AppBar(title: const Text('Profile')),
        body: ListTile(
            title: Text(name.isEmpty ? 'Guest' : name),
            trailing: TextButton(
                onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                        builder: (_) => const LoginScreen())),
                child: const Text('Edit name'))));
  }
}
