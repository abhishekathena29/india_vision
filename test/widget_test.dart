// Smoke test: the app boots and renders the Home dashboard shell.

import 'package:flutter_test/flutter_test.dart';

import 'package:india_vision/app.dart';

void main() {
  testWidgets('App boots and shows the Home shell', (WidgetTester tester) async {
    await tester.pumpWidget(const IndiaVisionApp());
    // Drain the mock data sources' simulated network delays.
    await tester.pump(const Duration(milliseconds: 600));

    // Top app bar wordmark and bottom-nav destinations are present.
    expect(find.text('India Vision'), findsOneWidget);
    expect(find.text('Home'), findsWidgets);
    expect(find.text('Schemes'), findsWidgets);

    // Hero CTA from the Home screen.
    expect(find.text('Empowering Change'), findsOneWidget);
  });
}
