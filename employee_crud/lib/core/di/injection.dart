import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../core/constants/api_constants.dart';
import '../../data/sources/employee_remote_source.dart';
import '../../data/sources/employee_local_source.dart';
import '../../data/repositories/employee_repository_impl.dart';
import '../../domain/repositories/employee_repository.dart';
import '../../domain/usecases/get_employees_usecase.dart';
import '../../domain/usecases/create_employee_usecase.dart';
import '../../domain/usecases/update_employee_usecase.dart';
import '../../domain/usecases/delete_employee_usecase.dart';
import '../../presentation/bloc/employee_bloc.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  await Hive.initFlutter();
  final employeeBox = await Hive.openBox('employees');

  // Dio
  final dio = Dio(BaseOptions(
    baseUrl: ApiConstants.baseUrl,
    connectTimeout: ApiConstants.connectTimeout,
    receiveTimeout: ApiConstants.receiveTimeout,
    headers: {'Content-Type': 'application/json'},
  ));
  sl.registerSingleton<Dio>(dio);

  // Sources
  sl.registerSingleton<EmployeeRemoteSource>(EmployeeRemoteSourceImpl(sl()));
  sl.registerSingleton<EmployeeLocalSource>(EmployeeLocalSourceImpl(employeeBox));

  // Repository
  sl.registerSingleton<EmployeeRepository>(
    EmployeeRepositoryImpl(sl(), sl()),
  );

  // Use cases
  sl.registerSingleton(GetEmployeesUsecase(sl()));
  sl.registerSingleton(CreateEmployeeUsecase(sl()));
  sl.registerSingleton(UpdateEmployeeUsecase(sl()));
  sl.registerSingleton(DeleteEmployeeUsecase(sl()));

  // Bloc
  sl.registerFactory(() => EmployeeBloc(sl(), sl(), sl(), sl()));
}
