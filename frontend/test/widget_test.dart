// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:tasc_travel/main.dart';

void main() {
  testWidgets('home page renders the travel header', (tester) async {
    await tester.pumpWidget(const TascTravelApp());

    expect(find.text('Hi Guy!'), findsOneWidget);
    expect(find.text('Where are you going next?'), findsOneWidget);
    expect(find.text('Popular Destinations'), findsOneWidget);
  });
}
