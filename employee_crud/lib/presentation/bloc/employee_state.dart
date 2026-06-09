import 'package:equatable/equatable.dart';
import '../../domain/entities/employee.dart';

enum EmployeeStatus { initial, loading, success, failure }
enum MutationStatus { idle, loading, success, failure }

class EmployeeState extends Equatable {
  final EmployeeStatus status;
  final List<Employee> employees;
  final String? errorMessage;
  final MutationStatus mutationStatus;
  final String? mutationError;
  final int currentPage;

  const EmployeeState({
    this.status = EmployeeStatus.initial,
    this.employees = const [],
    this.errorMessage,
    this.mutationStatus = MutationStatus.idle,
    this.mutationError,
    this.currentPage = 0,
  });

  EmployeeState copyWith({
    EmployeeStatus? status,
    List<Employee>? employees,
    String? errorMessage,
    MutationStatus? mutationStatus,
    String? mutationError,
    bool clearMutationError = false,
    bool clearErrorMessage = false,
    int? currentPage,
  }) =>
      EmployeeState(
        status: status ?? this.status,
        employees: employees ?? this.employees,
        errorMessage: clearErrorMessage ? null : errorMessage ?? this.errorMessage,
        mutationStatus: mutationStatus ?? this.mutationStatus,
        mutationError: clearMutationError ? null : mutationError ?? this.mutationError,
        currentPage: currentPage ?? this.currentPage,
      );

  @override
  List<Object?> get props => [status, employees, errorMessage, mutationStatus, mutationError, currentPage];
}
