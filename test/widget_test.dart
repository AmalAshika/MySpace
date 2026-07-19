import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:auth_ui_app/screens/home_screen.dart';

void main() {
  testWidgets('shows the provided user name on the dashboard', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: HomeScreen(userName: 'John')));

    expect(find.text('Hello, John 👋'), findsOneWidget);
  });
}
