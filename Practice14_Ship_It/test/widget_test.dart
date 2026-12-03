import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:users_api/features/users/users_model.dart';
import 'package:users_api/features/users/users_screen.dart';
import 'fakes/fake_user_repository.dart';

void main() {
  testWidgets(
      'create a user, open details and read the original profile fields',
      (tester) async {
    final model = UsersModel(FakeUserRepository());
    await model.load();
    await tester.pumpWidget(ChangeNotifierProvider.value(
        value: model, child: const MaterialApp(home: UsersScreen())));
    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save'));
    await tester.pump();
    expect(find.text('Too short'), findsOneWidget);
    await tester.enterText(find.byType(TextFormField).at(0), 'Amina');
    await tester.enterText(find.byType(TextFormField).at(1), 'amina_k');
    await tester.enterText(
        find.byType(TextFormField).at(2), 'amina@example.com');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(model.items.first.username, 'amina_k');
    await tester.tap(find.text('Amina'));
    await tester.pumpAndSettle();
    expect(find.text('amina_k'), findsOneWidget);
    expect(find.text('Company'), findsOneWidget);
  });
}
