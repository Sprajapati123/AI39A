// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ai39a/main.dart';
import 'package:integration_test/integration_test.dart';
import 'package:provider/provider.dart';

import '../lib/calculator_screen.dart';

void main() {
  group("calculator screen test", () {
    //paste test case (testWidget function) here from widget_test.dart
    testWidgets('GIVEN calculator screen '
        'WHEN user enters two number and press Add'
        'THEN the sum is displayed in text', (WidgetTester tester) async {
      // Build our app and trigger a frame.

      IntegrationTestWidgetsFlutterBinding.ensureInitialized();
      await tester.pumpWidget(MultiProvider(
          providers: [

          ],
          child: MaterialApp(home: CalculatorScreen())));

      await tester.enterText(find.byKey(Key("num1")), "10");

      await Future.delayed(Duration(seconds: 2));
      await tester.enterText(find.byKey(Key("num2")), "20");

      await Future.delayed(Duration(seconds: 2));
      await tester.tap(find.byKey(Key("btnAdd")));

      await tester.pump();

      expect(find.text('sum is 10'), findsOneWidget);
    });
  });
}
