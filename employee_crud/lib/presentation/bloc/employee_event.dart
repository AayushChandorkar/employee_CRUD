import 'package:equatable/equatable.dart';
import '../../domain/entities/employee.dart';

abstract class EmployeeEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadEmployees extends EmployeeEvent {}

class AddEmployee extends EmployeeEvent {
  final Employee employee;
  AddEmployee(this.employee);
  @override
  List<Object?> get props => [employee];
}

class EditEmployee extends EmployeeEvent {
  final int id;
  final Employee employee;
  EditEmployee(this.id, this.employee);
  @override
  List<Object?> get props => [id, employee];
}

class DeleteEmployee extends EmployeeEvent {
  final int id;
  DeleteEmployee(this.id);
  @override
  List<Object?> get props => [id];
}

class DismissError extends EmployeeEvent {}
