import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:jasmine/screens/init_screen.dart';

void main() {
  testWidgets('shows startup screen while initializing',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: InitScreen()));

    expect(find.text('initializing...'), findsOneWidget);
  });
}
