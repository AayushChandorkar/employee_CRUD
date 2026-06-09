import '../../domain/entities/employee.dart';

class EmployeeModel extends Employee {
  const EmployeeModel({
    super.id,
    required super.name,
    required super.employeeId,
    required super.phone,
    required super.email,
    required super.designation,
    required super.department,
    super.createdAt,
    super.updatedAt,
  });

  factory EmployeeModel.fromJson(Map<String, dynamic> json) => EmployeeModel(
        id: json['id'] as int?,
        name: json['name'] as String,
        employeeId: json['employee_id'] as String,
        phone: json['phone'] as String,
        email: json['email'] as String,
        designation: json['designation'] as String,
        department: json['department'] as String,
        createdAt: json['created_at'] as String?,
        updatedAt: json['updated_at'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'name': name,
        'employee_id': employeeId,
        'phone': phone,
        'email': email,
        'designation': designation,
        'department': department,
      };

  factory EmployeeModel.fromEntity(Employee e) => EmployeeModel(
        id: e.id,
        name: e.name,
        employeeId: e.employeeId,
        phone: e.phone,
        email: e.email,
        designation: e.designation,
        department: e.department,
        createdAt: e.createdAt,
        updatedAt: e.updatedAt,
      );
}
