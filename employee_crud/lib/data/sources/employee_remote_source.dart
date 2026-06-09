import 'package:dio/dio.dart';
import '../../core/constants/api_constants.dart';
import '../models/employee_model.dart';

abstract class EmployeeRemoteSource {
  Future<List<EmployeeModel>> getEmployees();
  Future<EmployeeModel> createEmployee(EmployeeModel model);
  Future<EmployeeModel> updateEmployee(int id, EmployeeModel model);
  Future<void> deleteEmployee(int id);
}

class EmployeeRemoteSourceImpl implements EmployeeRemoteSource {
  final Dio _dio;
  EmployeeRemoteSourceImpl(this._dio);

  @override
  Future<List<EmployeeModel>> getEmployees() async {
    final res = await _dio.get(ApiConstants.employees);
    final data = res.data['data'] as List;
    return data.map((e) => EmployeeModel.fromJson(e)).toList();
  }

  @override
  Future<EmployeeModel> createEmployee(EmployeeModel model) async {
    final res = await _dio.post(ApiConstants.employees, data: model.toJson());
    return EmployeeModel.fromJson(res.data['data']);
  }

  @override
  Future<EmployeeModel> updateEmployee(int id, EmployeeModel model) async {
    final res = await _dio.put(
      '${ApiConstants.employees}/$id',
      data: model.toJson(),
    );
    return EmployeeModel.fromJson(res.data['data']);
  }

  @override
  Future<void> deleteEmployee(int id) async {
    await _dio.delete('${ApiConstants.employees}/$id');
  }
}
