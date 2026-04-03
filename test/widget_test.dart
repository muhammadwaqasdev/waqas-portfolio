// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:waqas_portfolio/src/app.dart';

void main() {
  testWidgets('portfolio app renders headline', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: PortfolioApp()));
    await tester.pumpAndSettle();

    expect(find.byType(CircularProgressIndicator), findsNothing);
    expect(find.text('LinkedIn'), findsOneWidget);
    expect(find.text('Experience'), findsOneWidget);
    expect(find.text('WhatsApp me'), findsOneWidget);
    expect(find.text('Muhammad Waqas'), findsWidgets);
  });
}
