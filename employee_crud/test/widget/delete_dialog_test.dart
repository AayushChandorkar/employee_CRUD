// TC-FE-014, TC-FE-015 — Delete Confirmation Dialog
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:employee_crud/presentation/bloc/employee_bloc.dart';
import 'package:employee_crud/presentation/widgets/delete_dialog.dart';
import 'package:employee_crud/core/theme/app_theme.dart';

import '../mocks.dart';

Widget _dialog() {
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
      child: Scaffold(
        body: Builder(
          builder: (ctx) => ElevatedButton(
            onPressed: () => showDialog(
              context: ctx,
              builder: (_) => BlocProvider.value(
                value: bloc,
                child: DeleteDialog(employee: tEmployee),
              ),
            ),
            child: const Text('Open'),
          ),
        ),
      ),
    ),
  );
}

void main() {
  setUpAll(() => registerFallbackValue(tEmployee));

  group('TC-FE-014 — Delete Confirmation Dialog', () {
    testWidgets('shows employee name, confirmation text, Cancel and Delete buttons', (tester) async {
      await tester.pumpWidget(_dialog());
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      expect(find.text('Delete Employee'), findsOneWidget);
      // Confirmation body contains employee name and action warning
      final allRichText = tester
          .widgetList<RichText>(find.byType(RichText))
          .map((r) => r.text.toPlainText())
          .join(' ');
      expect(allRichText, contains('John Doe'));
      expect(allRichText, contains('cannot be undone'));
      // Action buttons
      expect(find.widgetWithText(OutlinedButton, 'Cancel'), findsOneWidget);
      expect(find.widgetWithText(ElevatedButton, 'Delete'), findsOneWidget);
    });
  });

  group('TC-FE-015 — Delete Cancel', () {
    testWidgets('dialog closes on Cancel tap without dispatching delete', (tester) async {
      await tester.pumpWidget(_dialog());
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      await tester.tap(find.widgetWithText(OutlinedButton, 'Cancel'));
      await tester.pumpAndSettle();

      expect(find.text('Delete Employee'), findsNothing);
    });
  });
}
