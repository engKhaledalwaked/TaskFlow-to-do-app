import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:to_do/main.dart';

void main() {
  testWidgets('StartupErrorApp renders fallback UI', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const StartupErrorApp());

    expect(find.byIcon(Icons.error_outline), findsOneWidget);
    expect(find.textContaining('Failed to initialize the app'), findsOneWidget);
  });
}
