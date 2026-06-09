import 'package:mocktail/mocktail.dart';
import 'package:employee_crud/domain/usecases/get_employees_usecase.dart';
import 'package:employee_crud/domain/usecases/create_employee_usecase.dart';
import 'package:employee_crud/domain/usecases/update_employee_usecase.dart';
import 'package:employee_crud/domain/usecases/delete_employee_usecase.dart';
import 'package:employee_crud/domain/entities/employee.dart';

class MockGetEmployeesUsecase extends Mock implements GetEmployeesUsecase {}
class MockCreateEmployeeUsecase extends Mock implements CreateEmployeeUsecase {}
class MockUpdateEmployeeUsecase extends Mock implements UpdateEmployeeUsecase {}
class MockDeleteEmployeeUsecase extends Mock implements DeleteEmployeeUsecase {}

const tEmployee = Employee(
  id: 1,
  name: 'John Doe',
  employeeId: 'EMP001',
  phone: '9876543210',
  email: 'john@co.com',
  designation: 'Engineer',
  department: 'Engineering',
);

const tEmployeeList = [tEmployee];
