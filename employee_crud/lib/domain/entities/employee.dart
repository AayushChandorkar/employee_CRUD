import 'package:equatable/equatable.dart';

class Employee extends Equatable {
  final int? id;
  final String name;
  final String employeeId;
  final String phone;
  final String email;
  final String designation;
  final String department;
  final String? createdAt;
  final String? updatedAt;

  const Employee({
    this.id,
    required this.name,
    required this.employeeId,
    required this.phone,
    required this.email,
    required this.designation,
    required this.department,
    this.createdAt,
    this.updatedAt,
  });

  @override
  List<Object?> get props => [id, employeeId, email];
}
