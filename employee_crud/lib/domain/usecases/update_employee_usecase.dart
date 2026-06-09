import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../entities/employee.dart';
import '../repositories/employee_repository.dart';

class UpdateEmployeeUsecase {
  final EmployeeRepository _repo;
  UpdateEmployeeUsecase(this._repo);
  Future<Either<Failure, Employee>> call(int id, Employee employee) =>
      _repo.updateEmployee(id, employee);
}
