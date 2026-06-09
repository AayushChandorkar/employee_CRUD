// TC-FE-010, TC-FE-011 — Employee Table Display
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:employee_crud/domain/entities/employee.dart';
import 'package:employee_crud/presentation/widgets/employee_table_widget.dart';

const _emp = Employee(
  id: 1,
  name: 'John Doe',
  employeeId: 'EMP001',
  phone: '9876543210',
  email: 'john@co.com',
  designation: 'Engineer',
  department: 'Engineering',
);

const _longNameEmp = Employee(
  id: 2,
  name: 'Aaaaaaaaaaaaaaaa Bbbbbbbbbbbbbbbb Cccccccccccccccccc',
  employeeId: 'EMP002',
  phone: '1234567890',
  email: 'long@co.com',
  designation: 'Veeeeery Long Designation Title That Overflows',
  department: 'Engineering',
);

Widget _table({List<Employee> employees = const [_emp]}) => MaterialApp(
      home: Scaffold(
        body: EmployeeTableWidget(
          employees: employees,
          onEdit: (_) {},
          onDelete: (_) {},
        ),
      ),
    );

void main() {
  group('TC-FE-010 — Employee Table Display', () {
    testWidgets('renders all 5 column headers', (tester) async {
      await tester.pumpWidget(_table());
      expect(find.text('NAME'), findsOneWidget);
      expect(find.text('EMPLOYEE ID'), findsOneWidget);
      expect(find.text('DESIGNATION'), findsOneWidget);
      expect(find.text('DEPARTMENT'), findsOneWidget);
      expect(find.text('ACTIONS'), findsOneWidget);
    });

    testWidgets('renders employee data in row', (tester) async {
      await tester.pumpWidget(_table());
      expect(find.text('John Doe'), findsOneWidget);
      expect(find.text('EMP001'), findsOneWidget);
      expect(find.text('Engineer'), findsOneWidget);
      expect(find.text('Engineering'), findsOneWidget);
    });

    testWidgets('renders edit and delete action buttons', (tester) async {
      await tester.pumpWidget(_table());
      expect(find.byIcon(Icons.edit_outlined), findsOneWidget);
      expect(find.byIcon(Icons.delete_outline_rounded), findsOneWidget);
    });

    testWidgets('edit button triggers onEdit callback', (tester) async {
      Employee? edited;
      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          body: EmployeeTableWidget(
            employees: const [_emp],
            onEdit: (e) => edited = e,
            onDelete: (_) {},
          ),
        ),
      ));
      await tester.tap(find.byIcon(Icons.edit_outlined));
      expect(edited, equals(_emp));
    });

    testWidgets('delete button triggers onDelete callback', (tester) async {
      Employee? deleted;
      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          body: EmployeeTableWidget(
            employees: const [_emp],
            onEdit: (_) {},
            onDelete: (e) => deleted = e,
          ),
        ),
      ));
      await tester.tap(find.byIcon(Icons.delete_outline_rounded));
      expect(deleted, equals(_emp));
    });
  });

  group('TC-FE-011 — Long Name/Designation Truncation', () {
    testWidgets('long text renders with overflow ellipsis', (tester) async {
      await tester.pumpWidget(_table(employees: [_longNameEmp]));
      await tester.pump();

      final textWidgets = tester.widgetList<Text>(find.byType(Text));
      final overflowTexts = textWidgets
          .where((t) => t.overflow == TextOverflow.ellipsis)
          .toList();
      expect(overflowTexts, isNotEmpty);
    });
  });
}
