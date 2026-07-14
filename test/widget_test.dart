import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:taskflow_api/main.dart';

void main() {
  testWidgets('App starts and shows something', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // This is a basic test to ensure the app doesn't crash on startup.
    // We expect to find the MaterialApp widget.
    // More specific tests will be added for each screen.
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
