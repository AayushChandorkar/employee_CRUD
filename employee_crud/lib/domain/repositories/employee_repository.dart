import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../entities/employee.dart';

abstract class EmployeeRepository {
  Future<Either<Failure, List<Employee>>> getEmployees();
  Future<Either<Failure, Employee>> createEmployee(Employee employee);
  Future<Either<Failure, Employee>> updateEmployee(int id, Employee employee);
  Future<Either<Failure, void>> deleteEmployee(int id);
}
