// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:basics/gradient_container.dart';
import 'package:basics/dice_roller.dart';

void main() {
  testWidgets('GradientContainer smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: GradientContainer.purple()));

    expect(find.byType(GradientContainer), findsOneWidget);
    expect(find.byType(DiceRoller), findsOneWidget);
    expect(find.text('Roll Dice'), findsOneWidget);
  });
}
