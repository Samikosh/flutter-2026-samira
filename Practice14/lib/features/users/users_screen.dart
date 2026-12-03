import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/api/api_exception.dart';
import 'users_model.dart';
import 'new_user_screen.dart';
import 'widgets/users_header.dart';
import 'widgets/users_filter.dart';
import 'widgets/offline_banner.dart';
import 'widgets/empty_view.dart';
import 'widgets/error_view.dart';
import 'widgets/user_tile.dart';

class UsersScreen extends StatelessWidget {
  const UsersScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final m = context.watch<UsersModel>();
    final users = m.visible;
    final Widget body;
    if (m.loading && m.items.isEmpty) {
      body = const Center(child: CircularProgressIndicator());
    } else if (m.error != null) {
      body = ErrorView(
          switch (m.error) {
            NoConnectionException() => 'No connection',
            ServerException(:final status) => 'Server error $status',
            _ => 'Something went wrong',
          },
          m.load);
    } else if (users.isEmpty) {
      body = const EmptyView();
    } else {
      body = RefreshIndicator(
          onRefresh: m.load,
          child: ListView.separated(
              physics: const AlwaysScrollableScrollPhysics(),
              separatorBuilder: (_, index) => const Divider(height: 1),
              itemCount: users.length,
              itemBuilder: (_, i) => UserTile(users[i])));
    }
    return Scaffold(
        appBar: const UsersHeader(),
        floatingActionButton: m.error == null
            ? FloatingActionButton(
                onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                        builder: (_) => const NewUserScreen())),
                child: const Icon(Icons.add))
            : null,
        body: Column(children: [
          UsersFilter(m.filter),
          if (m.cached) const OfflineBanner(),
          Expanded(child: body)
        ]));
  }
}
