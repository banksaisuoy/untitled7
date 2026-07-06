import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:untitled7/main.dart';

void main() {
  testWidgets('Dashboard UI renders correctly', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that the title "Overview" is present
    expect(find.text('Overview'), findsOneWidget);

    // Verify that mock data "Total Users" is present
    expect(find.text('Total Users'), findsOneWidget);
    expect(find.text('12,345'), findsOneWidget);

    // Verify that "Recent Activity" is present
    expect(find.text('Recent Activity'), findsOneWidget);

    // Test interacting with a button (the list tile user)
    // There are GlassCards present.
    expect(find.byType(GlassCard), findsWidgets);

    // Tap on an InteractiveButton (a list item)
    final interactableBtn = find.text('Alice Smith');
    expect(interactableBtn, findsOneWidget);

    await tester.tap(interactableBtn);
    await tester.pumpAndSettle(); // Allow snackbar to appear

    // Verify Snackbar appears
    expect(find.text('Clicked on Alice Smith'), findsOneWidget);
  });
}
