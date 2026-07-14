import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:taskflow_api/widgets/error_display.dart';

void main() {
  testWidgets('ErrorDisplay shows message and handles retry callback', (WidgetTester tester) async {
    // ARRANGE
    const errorMessage = 'A network error occurred.';
    bool wasRetryCalled = false;
    void onRetry() {
      wasRetryCalled = true;
    }

    // Build the widget within a MaterialApp to provide context for theming.
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ErrorDisplay(
            message: errorMessage,
            onRetry: onRetry,
          ),
        ),
      ),
    );

    // ASSERT: Check that the message, icon, and button are displayed.
    expect(find.text(errorMessage), findsOneWidget);
    expect(find.byIcon(Icons.cloud_off), findsOneWidget);
    expect(find.widgetWithText(ElevatedButton, 'Retry'), findsOneWidget);

    // ACT: Tap the retry button.
    await tester.tap(find.byType(ElevatedButton));

    // ASSERT: Verify that the onRetry callback was triggered.
    expect(wasRetryCalled, isTrue);
  });
}