import 'package:flutter/material.dart';

class UsersFilter extends StatelessWidget {
  const UsersFilter(this.onChanged, {super.key});
  final ValueChanged<String> onChanged;
  @override
  Widget build(BuildContext context) => TextField(
      onChanged: onChanged,
      decoration: const InputDecoration(labelText: 'Search by name'));
}
