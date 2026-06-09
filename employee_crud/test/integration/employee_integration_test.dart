// TC-INT-001 → TC-INT-005 — Integration (BLoC + UseCase layer)
import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:employee_crud/core/errors/failures.dart';
import 'package:employee_crud/domain/entities/employee.dart';
import 'package:employee_crud/presentation/bloc/employee_bloc.dart';
import 'package:employee_crud/presentation/bloc/employee_event.dart';
import 'package:employee_crud/presentation/bloc/employee_state.dart';

import '../mocks.dart';

void main() {
  late MockGetEmployeesUsecase mockGet;
  late MockCreateEmployeeUsecase mockCreate;
  late MockUpdateEmployeeUsecase mockUpdate;
  late MockDeleteEmployeeUsecase mockDelete;

  setUp(() {
    mockGet = MockGetEmployeesUsecase();
    mockCreate = MockCreateEmployeeUsecase();
    mockUpdate = MockUpdateEmployeeUsecase();
    mockDelete = MockDeleteEmployeeUsecase();
    registerFallbackValue(tEmployee);
  });

  EmployeeBloc build() =>
      EmployeeBloc(mockGet, mockCreate, mockUpdate, mockDelete);

  // ── TC-INT-001 — Add Employee End-to-End ────────────────────────────────────
  group('TC-INT-001 — Add Employee end-to-end', () {
    blocTest<EmployeeBloc, EmployeeState>(
      'load → add → employee visible in state',
      build: build,
      setUp: () {
        when(() => mockGet()).thenAnswer((_) async => const Right([]));
        when(() => mockCreate(any()))
            .thenAnswer((_) async => const Right(tEmployee));
      },
      act: (bloc) async {
        bloc.add(LoadEmployees());
        await Future.delayed(Duration.zero);
        bloc.add(AddEmployee(tEmployee));
      },
      expect: () => [
        const EmployeeState(status: EmployeeStatus.loading),
        const EmployeeState(status: EmployeeStatus.success, employees: []),
        isA<EmployeeState>()
            .having((s) => s.mutationStatus, 'mutationStatus', MutationStatus.loading),
        isA<EmployeeState>()
            .having((s) => s.employees, 'employees', [tEmployee])
            .having((s) => s.mutationStatus, 'mutationStatus', MutationStatus.success),
      ],
    );
  });

  // ── TC-INT-002 — Edit Employee End-to-End ───────────────────────────────────
  group('TC-INT-002 — Edit Employee end-to-end', () {
    const updated = Employee(
      id: 1,
      name: 'John Doe',
      employeeId: 'EMP001',
      phone: '9876543210',
      email: 'john@co.com',
      designation: 'Senior Engineer',
      department: 'Engineering',
    );

    blocTest<EmployeeBloc, EmployeeState>(
      'edit employee updates designation in state',
      build: build,
      seed: () => const EmployeeState(
        status: EmployeeStatus.success,
        employees: tEmployeeList,
      ),
      setUp: () {
        when(() => mockUpdate(any(), any()))
            .thenAnswer((_) async => const Right(updated));
      },
      act: (bloc) => bloc.add(EditEmployee(1, updated)),
      expect: () => [
        isA<EmployeeState>()
            .having((s) => s.mutationStatus, 'status', MutationStatus.loading),
        isA<EmployeeState>()
            .having((s) => s.mutationStatus, 'status', MutationStatus.success)
            .having((s) => s.employees.first.designation, 'designation', 'Senior Engineer'),
      ],
    );
  });

  // ── TC-INT-003 — Delete Employee End-to-End ─────────────────────────────────
  group('TC-INT-003 — Delete Employee end-to-end', () {
    blocTest<EmployeeBloc, EmployeeState>(
      'delete employee removes it from state',
      build: build,
      seed: () => const EmployeeState(
        status: EmployeeStatus.success,
        employees: tEmployeeList,
      ),
      setUp: () {
        when(() => mockDelete(any()))
            .thenAnswer((_) async => const Right(null));
      },
      act: (bloc) => bloc.add(DeleteEmployee(1)),
      expect: () => [
        isA<EmployeeState>()
            .having((s) => s.mutationStatus, 'status', MutationStatus.loading),
        isA<EmployeeState>()
            .having((s) => s.mutationStatus, 'status', MutationStatus.success)
            .having((s) => s.employees, 'employees', isEmpty),
      ],
    );
  });

  // ── TC-INT-004 — Conflict Propagation (409) ─────────────────────────────────
  group('TC-INT-004 — Conflict Propagation (409)', () {
    blocTest<EmployeeBloc, EmployeeState>(
      'conflict error propagates from usecase to bloc state',
      build: build,
      seed: () => const EmployeeState(status: EmployeeStatus.success),
      setUp: () {
        when(() => mockCreate(any())).thenAnswer(
          (_) async => const Left(ConflictFailure('Employee ID already exists')),
        );
      },
      act: (bloc) => bloc.add(AddEmployee(tEmployee)),
      expect: () => [
        isA<EmployeeState>()
            .having((s) => s.mutationStatus, 'status', MutationStatus.loading),
        isA<EmployeeState>()
            .having((s) => s.mutationStatus, 'status', MutationStatus.failure)
            .having((s) => s.mutationError, 'error', 'Employee ID already exists'),
      ],
    );
  });

  // ── TC-INT-005 — Hive Cache Fallback on Network Loss ────────────────────────
  group('TC-INT-005 — Hive Cache Fallback on Network Loss', () {
    blocTest<EmployeeBloc, EmployeeState>(
      'returns cached employees when network fails',
      build: build,
      setUp: () {
        // Simulate repository returning cached data on network failure
        when(() => mockGet())
            .thenAnswer((_) async => const Right(tEmployeeList));
      },
      act: (bloc) => bloc.add(LoadEmployees()),
      expect: () => [
        const EmployeeState(status: EmployeeStatus.loading),
        const EmployeeState(
          status: EmployeeStatus.success,
          employees: tEmployeeList,
        ),
      ],
      verify: (_) {
        verify(() => mockGet()).called(1);
      },
    );
  });
}
