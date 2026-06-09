import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../entities/employee.dart';
import '../repositories/employee_repository.dart';

class CreateEmployeeUsecase {
  final EmployeeRepository _repo;
  CreateEmployeeUsecase(this._repo);
  Future<Either<Failure, Employee>> call(Employee employee) =>
      _repo.createEmployee(employee);
}
