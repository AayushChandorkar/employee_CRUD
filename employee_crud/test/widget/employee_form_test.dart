// TC-FE-002, TC-FE-004, TC-FE-005, TC-FE-006, TC-FE-007, TC-FE-012
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:dartz/dartz.dart';

import 'package:employee_crud/domain/entities/employee.dart';
import 'package:employee_crud/presentation/bloc/employee_bloc.dart';
import 'package:employee_crud/presentation/bloc/employee_state.dart';
import 'package:employee_crud/presentation/widgets/employee_form_drawer.dart';
import 'package:employee_crud/core/theme/app_theme.dart';

import '../mocks.dart';

Widget _drawer({Employee? employee}) {
  final bloc = EmployeeBloc(
    MockGetEmployeesUsecase(),
    MockCreateEmployeeUsecase(),
    MockUpdateEmployeeUsecase(),
    MockDeleteEmployeeUsecase(),
  );
  return MaterialApp(
    theme: AppTheme.light,
    home: BlocProvider.value(
      value: bloc,
      child: Scaffold(body: EmployeeFormDrawer(employee: employee)),
    ),
  );
}

void main() {
  setUpAll(() {
    registerFallbackValue(tEmployee);
  });

  group('TC-FE-002 — Add Employee Form Opens', () {
    testWidgets('renders title "Add Employee" and all 6 fields', (tester) async {
      await tester.pumpWidget(_drawer());
      expect(find.text('Add Employee'), findsWidgets);
      expect(find.widgetWithText(TextFormField, 'Full Name'), findsOneWidget);
      expect(find.widgetWithText(TextFormField, 'Employee ID'), findsOneWidget);
      expect(find.widgetWithText(TextFormField, 'Phone'), findsOneWidget);
      expect(find.widgetWithText(TextFormField, 'Email'), findsOneWidget);
      expect(find.widgetWithText(TextFormField, 'Designation'), findsOneWidget);
      expect(find.widgetWithText(TextFormField, 'Department'), findsOneWidget);
    });
  });

  group('TC-FE-004 — Required Field Validation (Empty Submission)', () {
    testWidgets('shows inline errors for all empty fields on submit', (tester) async {
      await tester.pumpWidget(_drawer());
      await tester.tap(find.widgetWithText(ElevatedButton, 'Add Employee'));
      await tester.pump();

      expect(find.text('This field is required'), findsWidgets);
    });
  });

  group('TC-FE-005 — Phone Validation (Non-Numeric)', () {
    testWidgets('non-numeric characters are rejected', (tester) async {
      await tester.pumpWidget(_drawer());
      final phoneField = find.widgetWithText(TextFormField, 'Phone');
      await tester.enterText(phoneField, 'abcdefghij');
      await tester.pump();

      final field = tester.widget<TextFormField>(phoneField);
      expect(field.controller?.text, isEmpty);
    });
  });

  group('TC-FE-006 — Phone Validation (Less Than 10 Digits)', () {
    testWidgets('shows error for phone shorter than 10 digits', (tester) async {
      await tester.pumpWidget(_drawer());

      await tester.enterText(find.widgetWithText(TextFormField, 'Full Name'), 'John');
      await tester.enterText(find.widgetWithText(TextFormField, 'Employee ID'), 'E1');
      await tester.enterText(find.widgetWithText(TextFormField, 'Phone'), '12345');
      await tester.enterText(find.widgetWithText(TextFormField, 'Email'), 'a@b.com');
      await tester.enterText(find.widgetWithText(TextFormField, 'Designation'), 'Dev');
      await tester.enterText(find.widgetWithText(TextFormField, 'Department'), 'Eng');

      await tester.tap(find.widgetWithText(ElevatedButton, 'Add Employee'));
      await tester.pump();

      expect(find.text('Phone must be exactly 10 digits'), findsOneWidget);
    });
  });

  group('TC-FE-007 — Email Validation (Invalid Format)', () {
    testWidgets('shows error for malformed email', (tester) async {
      await tester.pumpWidget(_drawer());

      await tester.enterText(find.widgetWithText(TextFormField, 'Full Name'), 'John');
      await tester.enterText(find.widgetWithText(TextFormField, 'Employee ID'), 'E2');
      await tester.enterText(find.widgetWithText(TextFormField, 'Phone'), '9876543210');
      await tester.enterText(find.widgetWithText(TextFormField, 'Email'), 'notanemail');
      await tester.enterText(find.widgetWithText(TextFormField, 'Designation'), 'Dev');
      await tester.enterText(find.widgetWithText(TextFormField, 'Department'), 'Eng');

      await tester.tap(find.widgetWithText(ElevatedButton, 'Add Employee'));
      await tester.pump();

      expect(find.text('Enter a valid email address'), findsOneWidget);
    });
  });

  group('TC-FE-012 — Edit Employee Form Pre-fill', () {
    testWidgets('opens with title "Edit Employee" and pre-filled fields', (tester) async {
      await tester.pumpWidget(_drawer(employee: tEmployee));
      await tester.pump();

      expect(find.text('Edit Employee'), findsWidgets);

      // Fields are pre-filled
      expect(find.widgetWithText(TextFormField, 'Full Name'), findsOneWidget);
      final nameField = tester.widget<TextFormField>(
          find.widgetWithText(TextFormField, 'Full Name'));
      expect(nameField.controller?.text, 'John Doe');

      final emailField = tester.widget<TextFormField>(
          find.widgetWithText(TextFormField, 'Email'));
      expect(emailField.controller?.text, 'john@co.com');
    });

    testWidgets('Employee ID field is disabled in edit mode', (tester) async {
      await tester.pumpWidget(_drawer(employee: tEmployee));
      await tester.pump();

      final empIdField = tester.widget<TextFormField>(
          find.widgetWithText(TextFormField, 'Employee ID'));
      expect(empIdField.enabled, isFalse);
    });
  });
}
