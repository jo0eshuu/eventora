import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:eventora/pages/home_page.dart';

void main() {
  testWidgets('Eventora startup page test', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: HomePage()));

    expect(find.text('EVENTORA'), findsOneWidget);
    expect(find.text('New User Account'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);
  });
}
