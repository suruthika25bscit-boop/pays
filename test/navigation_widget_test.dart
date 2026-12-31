import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:paysafe/main.dart';

void main() {
  testWidgets('bottom navigation switches between all 5 core tabs', (tester) async {
    await tester.pumpWidget(const PaySafeApp());
    await tester.tap(find.widgetWithText(FilledButton, 'Sign In'));
    await tester.pumpAndSettle();

    expect(find.text('UPI Safety Center'), findsOneWidget);

    await tester.tap(find.text('Learn'));
    await tester.pumpAndSettle();
    expect(find.text('UPI Awareness Hub'), findsOneWidget);

    await tester.tap(find.text('Quiz'));
    await tester.pumpAndSettle();
    expect(find.text('UPI Safety Quiz'), findsOneWidget);

    await tester.tap(find.text('Safety'));
    await tester.pumpAndSettle();
    expect(find.text('Fraud Awareness'), findsOneWidget);

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('Safety Progress'), findsOneWidget);
  });
}
