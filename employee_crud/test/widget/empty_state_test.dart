// TC-FE-001 — Empty State Display
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:employee_crud/presentation/widgets/empty_state_widget.dart';

void main() {
  group('TC-FE-001 — Empty State Widget', () {
    testWidgets('renders illustration, heading, subtitle and CTA button', (tester) async {
      await tester.pumpWidget(MaterialApp(
        home: Scaffold(body: EmptyStateWidget(onAddEmployee: () {})),
      ));

      expect(find.text('No Employees Yet'), findsOneWidget);
      expect(find.text('Get started by adding your first employee\nto the directory.'), findsOneWidget);
      expect(find.text('Add Employee'), findsOneWidget);
      expect(find.byIcon(Icons.people_outline_rounded), findsOneWidget);
    });

    testWidgets('CTA button triggers callback', (tester) async {
      bool tapped = false;
      await tester.pumpWidget(MaterialApp(
        home: Scaffold(body: EmptyStateWidget(onAddEmployee: () => tapped = true)),
      ));
      await tester.tap(find.widgetWithText(ElevatedButton, 'Add Employee'));
      expect(tapped, isTrue);
    });
  });
}
