import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../core/errors/failures.dart';
import '../../domain/entities/employee.dart';
import '../../domain/repositories/employee_repository.dart';
import '../models/employee_model.dart';
import '../sources/employee_remote_source.dart';
import '../sources/employee_local_source.dart';

class EmployeeRepositoryImpl implements EmployeeRepository {
  final EmployeeRemoteSource _remote;
  final EmployeeLocalSource _local;

  EmployeeRepositoryImpl(this._remote, this._local);

  @override
  Future<Either<Failure, List<Employee>>> getEmployees() async {
    try {
      final employees = await _remote.getEmployees();
      await _local.cacheEmployees(employees);
      return Right(employees);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError ||
          e.type == DioExceptionType.connectionTimeout) {
        final cached = _local.getCachedEmployees();
        return Right(cached);
      }
      return Left(ServerFailure(_extractError(e)));
    } catch (_) {
      return const Left(NetworkFailure());
    }
  }

  @override
  Future<Either<Failure, Employee>> createEmployee(Employee employee) async {
    try {
      final model = await _remote.createEmployee(EmployeeModel.fromEntity(employee));
      return Right(model);
    } on DioException catch (e) {
      if (e.response?.statusCode == 409) {
        return Left(ConflictFailure(_extractError(e)));
      }
      return Left(NetworkFailure());
    } catch (_) {
      return const Left(NetworkFailure());
    }
  }

  @override
  Future<Either<Failure, Employee>> updateEmployee(int id, Employee employee) async {
    try {
      final model = await _remote.updateEmployee(id, EmployeeModel.fromEntity(employee));
      return Right(model);
    } on DioException catch (e) {
      if (e.response?.statusCode == 409) {
        return Left(ConflictFailure(_extractError(e)));
      }
      return Left(NetworkFailure());
    } catch (_) {
      return const Left(NetworkFailure());
    }
  }

  @override
  Future<Either<Failure, void>> deleteEmployee(int id) async {
    try {
      await _remote.deleteEmployee(id);
      return const Right(null);
    } on DioException catch (e) {
      return Left(ServerFailure(_extractError(e)));
    } catch (_) {
      return const Left(NetworkFailure());
    }
  }

  String _extractError(DioException e) =>
      e.response?.data?['error'] as String? ?? 'Something went wrong. Please try again.';
}
