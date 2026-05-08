import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab_9_testing/main.dart'; // Ensure this matches your project name

void main() {
  testWidgets('Lab 9 Testing Activity', (WidgetTester tester) async {
    // 1. Load the app
    await tester.pumpWidget(const MyApp());

    // 2. Check if the button appears
    expect(find.byKey(const Key('navButton')), findsOneWidget);

    // 3. Verify text input works
    await tester.enterText(find.byKey(const Key('nameField')), 'Jasmin');
    expect(find.text('Jasmin'), findsOneWidget);

    // 4. Confirm navigation to second screen
    await tester.tap(find.byKey(const Key('navButton')));
    await tester.pumpAndSettle(); // Wait for navigation animation

    expect(find.text('Second Screen'), findsOneWidget);
  });
}
