import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:taskflow_api/models/address.dart';
import 'package:taskflow_api/models/company.dart';
import 'package:taskflow_api/models/geo.dart';
import 'package:taskflow_api/models/user.dart';
import 'package:taskflow_api/utils/app_router.dart';
import 'package:taskflow_api/widgets/user_card.dart';

// A mock NavigatorObserver to track navigation events.
class MockNavigatorObserver extends Mock implements NavigatorObserver {}

void main() {
  // Create a dummy user object for consistent testing.
  final tUser = User(
    id: 1,
    name: 'Leanne Graham',
    username: 'Bret',
    email: 'Sincere@april.biz',
    address: Address(
        street: 'Kulas Light',
        suite: 'Apt. 556',
        city: 'Gwenborough',
        zipcode: '92998-3874',
        geo: Geo(lat: '-37.3159', lng: '81.1496')),
    phone: '1-770-736-8031 x56442',
    website: 'hildegard.org',
    company: Company(
        name: 'Romaguera-Crona',
        catchPhrase: 'Multi-layered client-server neural-net',
        bs: 'harness real-time e-markets'),
  );

  testWidgets('UserCard displays user info and handles tap', (WidgetTester tester) async {
    // ARRANGE
    final mockObserver = MockNavigatorObserver();

    // Build the UserCard within a MaterialApp that uses our AppRouter.
    // This is necessary to test navigation.
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(body: UserCard(user: tUser)),
        onGenerateRoute: AppRouter.generateRoute,
        navigatorObservers: [mockObserver],
      ),
    );

    // ASSERT: Check that the user's name and email are displayed.
    expect(find.text('Leanne Graham'), findsOneWidget);
    expect(find.text('Sincere@april.biz'), findsOneWidget);
    expect(find.byType(CircleAvatar), findsOneWidget);

    // ACT: Tap the card to trigger navigation.
    await tester.tap(find.byType(InkWell));
    await tester.pumpAndSettle(); // Wait for navigation animation to complete.

    // ASSERT: Check that we are now on the user details screen.
    // We can verify this by looking for a widget unique to that screen,
    // like the user's username in the AppBar.
    expect(find.text(tUser.username), findsOneWidget);
  });
}