import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'auth_model.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
      appBar: AppBar(title: const Text('Profile name')),
      body: Padding(
          padding: const EdgeInsets.all(16),
          child: TextFormField(
              initialValue: context.read<AuthModel>().name,
              autofocus: true,
              decoration: const InputDecoration(labelText: 'Name'),
              textInputAction: TextInputAction.done,
              onFieldSubmitted: (name) async {
                await context.read<AuthModel>().save(name);
                if (context.mounted) Navigator.pop(context);
              })));
}
