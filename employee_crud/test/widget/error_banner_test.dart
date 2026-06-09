// TC-FE-019, TC-FE-020 — Error Banner with Retry
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:employee_crud/presentation/widgets/error_banner.dart';

void main() {
  group('TC-FE-019 — Error Banner Display', () {
    testWidgets('shows error message and Retry button', (tester) async {
      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          body: ErrorBanner(
            message: 'Failed to load employees.',
            onRetry: () {},
          ),
        ),
      ));

      expect(find.text('Failed to load employees.'), findsOneWidget);
      expect(find.text('Retry'), findsOneWidget);
      expect(find.byIcon(Icons.error_outline_rounded), findsOneWidget);
    });
  });

  group('TC-FE-020 — Retry Button Triggers Callback', () {
    testWidgets('Retry button calls onRetry callback', (tester) async {
      bool retried = false;
      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          body: ErrorBanner(
            message: 'Failed to load employees.',
            onRetry: () => retried = true,
          ),
        ),
      ));

      await tester.tap(find.text('Retry'));
      expect(retried, isTrue);
    });
  });
}
