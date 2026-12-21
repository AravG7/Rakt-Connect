// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:rakt_connect_mobile/main.dart';

void main() {
  testWidgets('Dashboard smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const RaktConnectApp());

    // Verify that the app title 'Rakt-Connect' is present.
    expect(find.text('Rakt-Connect'), findsAtLeastNWidgets(1));

    // Verify that the Sign In button is present on the login screen.
    expect(find.text('Sign In'), findsAtLeastNWidgets(1));

    // Verify quick demo login button is present
    expect(find.text('Demo Donor Quick Login'), findsOneWidget);
  });
}
