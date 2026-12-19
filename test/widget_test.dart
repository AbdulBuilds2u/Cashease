// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';

import 'package:cashease/main.dart';

void main() {
  testWidgets('Splash screen shows CashEase', (WidgetTester tester) async {
    await tester.pumpWidget(const CashEaseApp());

    expect(find.text('CashEase'), findsOneWidget);
    expect(find.byType(Scaffold), findsOneWidget);
  });

  testWidgets('User can complete the transfer flow', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const CashEaseApp());
    await tester.pump(const Duration(seconds: 2));
    await tester.pump();

    expect(find.text('Login'), findsWidgets);
    await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
    await tester.pumpAndSettle();

    expect(find.text('Rp 24.281.900'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.compare_arrows));
    await tester.pumpAndSettle();

    expect(find.text('Contacts'), findsOneWidget);
    await tester.tap(find.text('Budi'));
    await tester.pumpAndSettle();

    expect(find.text('Transfer to Friend'), findsOneWidget);
    await tester.enterText(find.byType(TextField).first, '200000');
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    expect(find.text('Transfer Successful'), findsOneWidget);
    expect(find.text('Rp 200000'), findsNWidgets(2));
  });
}
