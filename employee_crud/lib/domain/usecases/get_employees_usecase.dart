import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../entities/employee.dart';
import '../repositories/employee_repository.dart';

class GetEmployeesUsecase {
  final EmployeeRepository _repo;
  GetEmployeesUsecase(this._repo);
  Future<Either<Failure, List<Employee>>> call() => _repo.getEmployees();
}
