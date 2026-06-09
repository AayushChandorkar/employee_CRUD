import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../repositories/employee_repository.dart';

class DeleteEmployeeUsecase {
  final EmployeeRepository _repo;
  DeleteEmployeeUsecase(this._repo);
  Future<Either<Failure, void>> call(int id) => _repo.deleteEmployee(id);
}
