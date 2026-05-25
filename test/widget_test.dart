import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:learnos/app.dart';

void main() {
  testWidgets('LearnOS app renders without error', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(child: LearnOSApp()),
    );
    await tester.pumpAndSettle(const Duration(seconds: 1));
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
