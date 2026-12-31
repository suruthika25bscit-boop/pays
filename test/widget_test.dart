import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:paysafe/main.dart';

void main() {
  testWidgets('PaySafe app opens auth screen and signs in', (WidgetTester tester) async {
    await tester.pumpWidget(const PaySafeApp());
    expect(find.text('Welcome to PaySafe'), findsOneWidget);

    await tester.tap(find.widgetWithText(FilledButton, 'Sign In'));
    await tester.pumpAndSettle();

    expect(find.text('Wallet Balance'), findsOneWidget);
    expect(find.text('UPI Safety Center'), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
  });
}
