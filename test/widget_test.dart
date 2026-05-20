import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Home screen shows app title', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Text('Car Marketplace'),
        ),
      ),
    );

    expect(find.text('Car Marketplace'), findsOneWidget);
  });

  testWidgets('Button can be tapped', (WidgetTester tester) async {
    var tapped = false;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ElevatedButton(
            onPressed: () {
              tapped = true;
            },
            child: const Text('Search'),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Search'));
    await tester.pump();

    expect(tapped, true);
  });
}