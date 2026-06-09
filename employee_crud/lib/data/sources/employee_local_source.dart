import 'package:hive_flutter/hive_flutter.dart';
import '../models/employee_model.dart';

abstract class EmployeeLocalSource {
  List<EmployeeModel> getCachedEmployees();
  Future<void> cacheEmployees(List<EmployeeModel> employees);
  Future<void> clearCache();
}

class EmployeeLocalSourceImpl implements EmployeeLocalSource {
  final Box _box;
  EmployeeLocalSourceImpl(this._box);

  @override
  List<EmployeeModel> getCachedEmployees() {
    final raw = _box.get('employees');
    if (raw == null) return [];
    return (raw as List)
        .map((e) => EmployeeModel.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  @override
  Future<void> cacheEmployees(List<EmployeeModel> employees) async {
    await _box.put('employees', employees.map((e) => e.toJson()).toList());
  }

  @override
  Future<void> clearCache() async => _box.clear();
}
