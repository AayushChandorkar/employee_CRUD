// TC-FE-003, TC-FE-008, TC-FE-009, TC-FE-013, TC-FE-016, TC-FE-017, TC-FE-018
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

  // ── TC-FE-003 — LoadEmployees success ──────────────────────────────────────
  group('TC-FE-003 — LoadEmployees → success', () {
    blocTest<EmployeeBloc, EmployeeState>(
      'emits [loading, success] with employee list',
      build: build,
      setUp: () {
        when(() => mockGet()).thenAnswer((_) async => const Right(tEmployeeList));
      },
      act: (bloc) => bloc.add(LoadEmployees()),
      expect: () => [
        const EmployeeState(status: EmployeeStatus.loading),
        const EmployeeState(
          status: EmployeeStatus.success,
          employees: tEmployeeList,
        ),
      ],
    );
  });

  // ── TC-FE-018 — LoadEmployees failure (network) ────────────────────────────
  group('TC-FE-018 / TC-FE-019 — LoadEmployees → failure', () {
    blocTest<EmployeeBloc, EmployeeState>(
      'emits [loading, failure] with error message on network error',
      build: build,
      setUp: () {
        when(() => mockGet()).thenAnswer(
          (_) async => const Left(NetworkFailure()),
        );
      },
      act: (bloc) => bloc.add(LoadEmployees()),
      expect: () => [
        const EmployeeState(status: EmployeeStatus.loading),
        const EmployeeState(
          status: EmployeeStatus.failure,
          errorMessage: 'Something went wrong. Please try again.',
        ),
      ],
    );
  });

  // ── TC-FE-003 — AddEmployee success ────────────────────────────────────────
  group('TC-FE-003 — AddEmployee → success', () {
    blocTest<EmployeeBloc, EmployeeState>(
      'emits [mutationLoading, mutationSuccess] and appends employee to list',
      build: build,
      seed: () => const EmployeeState(
        status: EmployeeStatus.success,
        employees: [],
      ),
      setUp: () {
        when(() => mockCreate(any()))
            .thenAnswer((_) async => const Right(tEmployee));
      },
      act: (bloc) => bloc.add(AddEmployee(tEmployee)),
      expect: () => [
        const EmployeeState(
          status: EmployeeStatus.success,
          employees: [],
          mutationStatus: MutationStatus.loading,
        ),
        const EmployeeState(
          status: EmployeeStatus.success,
          employees: tEmployeeList,
          mutationStatus: MutationStatus.success,
        ),
      ],
    );
  });

  // ── TC-FE-008 / TC-FE-009 — AddEmployee conflict (409) ────────────────────
  group('TC-FE-008 / TC-FE-009 — AddEmployee → 409 conflict', () {
    blocTest<EmployeeBloc, EmployeeState>(
      'emits [mutationLoading, mutationFailure] with conflict message',
      build: build,
      seed: () => const EmployeeState(status: EmployeeStatus.success),
      setUp: () {
        when(() => mockCreate(any())).thenAnswer(
          (_) async =>
              const Left(ConflictFailure('Employee ID already exists')),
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

  // ── TC-FE-018 — AddEmployee network failure ────────────────────────────────
  group('TC-FE-018 — AddEmployee → network failure', () {
    blocTest<EmployeeBloc, EmployeeState>(
      'emits mutationFailure with "Something went wrong" message',
      build: build,
      seed: () => const EmployeeState(status: EmployeeStatus.success),
      setUp: () {
        when(() => mockCreate(any()))
            .thenAnswer((_) async => const Left(NetworkFailure()));
      },
      act: (bloc) => bloc.add(AddEmployee(tEmployee)),
      expect: () => [
        isA<EmployeeState>()
            .having((s) => s.mutationStatus, 'status', MutationStatus.loading),
        isA<EmployeeState>()
            .having((s) => s.mutationStatus, 'status', MutationStatus.failure)
            .having((s) => s.mutationError, 'error',
                'Something went wrong. Please try again.'),
      ],
    );
  });

  // ── TC-FE-013 — EditEmployee success ───────────────────────────────────────
  group('TC-FE-013 — EditEmployee → success', () {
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
      'replaces employee in list with updated record',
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
            .having(
              (s) => s.employees.first.designation,
              'designation',
              'Senior Engineer',
            ),
      ],
    );
  });

  // ── TC-FE-016 — DeleteEmployee success ─────────────────────────────────────
  group('TC-FE-016 — DeleteEmployee → success', () {
    blocTest<EmployeeBloc, EmployeeState>(
      'removes employee from list on delete',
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

  // ── TC-FE-017 — Delete last employee → empty employees list ───────────────
  group('TC-FE-017 — Delete last employee → empty state', () {
    blocTest<EmployeeBloc, EmployeeState>(
      'employees list is empty after deleting last record',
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
      verify: (bloc) {
        expect(bloc.state.employees, isEmpty);
      },
    );
  });
}
