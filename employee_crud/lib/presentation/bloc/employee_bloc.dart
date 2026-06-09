import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_employees_usecase.dart';
import '../../domain/usecases/create_employee_usecase.dart';
import '../../domain/usecases/update_employee_usecase.dart';
import '../../domain/usecases/delete_employee_usecase.dart';
import 'employee_event.dart';
import 'employee_state.dart';

class EmployeeBloc extends Bloc<EmployeeEvent, EmployeeState> {
  final GetEmployeesUsecase _getEmployees;
  final CreateEmployeeUsecase _createEmployee;
  final UpdateEmployeeUsecase _updateEmployee;
  final DeleteEmployeeUsecase _deleteEmployee;

  EmployeeBloc(
    this._getEmployees,
    this._createEmployee,
    this._updateEmployee,
    this._deleteEmployee,
  ) : super(const EmployeeState()) {
    on<LoadEmployees>(_onLoad);
    on<AddEmployee>(_onAdd);
    on<EditEmployee>(_onEdit);
    on<DeleteEmployee>(_onDelete);
    on<DismissError>(_onDismissError);
  }

  Future<void> _onLoad(LoadEmployees event, Emitter<EmployeeState> emit) async {
    emit(state.copyWith(status: EmployeeStatus.loading, clearErrorMessage: true));
    final result = await _getEmployees();
    result.fold(
      (failure) => emit(state.copyWith(
        status: EmployeeStatus.failure,
        errorMessage: failure.message,
      )),
      (employees) => emit(state.copyWith(
        status: EmployeeStatus.success,
        employees: employees,
        currentPage: 0,
      )),
    );
  }

  Future<void> _onAdd(AddEmployee event, Emitter<EmployeeState> emit) async {
    emit(state.copyWith(mutationStatus: MutationStatus.loading, clearMutationError: true));
    final result = await _createEmployee(event.employee);
    result.fold(
      (failure) => emit(state.copyWith(
        mutationStatus: MutationStatus.failure,
        mutationError: failure.message,
      )),
      (employee) => emit(state.copyWith(
        mutationStatus: MutationStatus.success,
        employees: [...state.employees, employee],
      )),
    );
  }

  Future<void> _onEdit(EditEmployee event, Emitter<EmployeeState> emit) async {
    emit(state.copyWith(mutationStatus: MutationStatus.loading, clearMutationError: true));
    final result = await _updateEmployee(event.id, event.employee);
    result.fold(
      (failure) => emit(state.copyWith(
        mutationStatus: MutationStatus.failure,
        mutationError: failure.message,
      )),
      (updated) => emit(state.copyWith(
        mutationStatus: MutationStatus.success,
        employees: state.employees
            .map((e) => e.id == event.id ? updated : e)
            .toList(),
      )),
    );
  }

  Future<void> _onDelete(DeleteEmployee event, Emitter<EmployeeState> emit) async {
    emit(state.copyWith(mutationStatus: MutationStatus.loading, clearMutationError: true));
    final result = await _deleteEmployee(event.id);
    result.fold(
      (failure) => emit(state.copyWith(
        mutationStatus: MutationStatus.failure,
        mutationError: failure.message,
      )),
      (_) => emit(state.copyWith(
        mutationStatus: MutationStatus.success,
        employees: state.employees.where((e) => e.id != event.id).toList(),
      )),
    );
  }

  void _onDismissError(DismissError event, Emitter<EmployeeState> emit) {
    emit(state.copyWith(clearErrorMessage: true, clearMutationError: true));
  }
}
