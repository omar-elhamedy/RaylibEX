// Basic Flutter widget test for the Hello World app.

import 'package:flutter_test/flutter_test.dart';

import 'package:hello_world/main.dart';

void main() {
  testWidgets('Displays the hello world greeting', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const HelloWorldApp());

    // Verify the greeting and subtitle are shown.
    expect(find.text('Hello, World! 👋'), findsOneWidget);
    expect(find.text('My first Flutter app on Android'), findsOneWidget);

    // The app bar title is also present.
    expect(find.text('Hello World'), findsOneWidget);
  });
}
