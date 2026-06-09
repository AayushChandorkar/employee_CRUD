import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../domain/entities/employee.dart';
import '../bloc/employee_bloc.dart';
import '../bloc/employee_event.dart';
import '../bloc/employee_state.dart';

class EmployeeFormDrawer extends StatefulWidget {
  final Employee? employee;

  const EmployeeFormDrawer({super.key, this.employee});

  @override
  State<EmployeeFormDrawer> createState() => _EmployeeFormDrawerState();
}

class _EmployeeFormDrawerState extends State<EmployeeFormDrawer> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _name;
  late final TextEditingController _employeeId;
  late final TextEditingController _phone;
  late final TextEditingController _email;
  late final TextEditingController _designation;
  late final TextEditingController _department;

  bool get _isEdit => widget.employee != null;

  @override
  void initState() {
    super.initState();
    final e = widget.employee;
    _name = TextEditingController(text: e?.name ?? '');
    _employeeId = TextEditingController(text: e?.employeeId ?? '');
    _phone = TextEditingController(text: e?.phone ?? '');
    _email = TextEditingController(text: e?.email ?? '');
    _designation = TextEditingController(text: e?.designation ?? '');
    _department = TextEditingController(text: e?.department ?? '');
  }

  @override
  void dispose() {
    _name.dispose();
    _employeeId.dispose();
    _phone.dispose();
    _email.dispose();
    _designation.dispose();
    _department.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    final employee = Employee(
      id: widget.employee?.id,
      name: _name.text.trim(),
      employeeId: _employeeId.text.trim(),
      phone: _phone.text.trim(),
      email: _email.text.trim(),
      designation: _designation.text.trim(),
      department: _department.text.trim(),
    );
    if (_isEdit) {
      context.read<EmployeeBloc>().add(EditEmployee(widget.employee!.id!, employee));
    } else {
      context.read<EmployeeBloc>().add(AddEmployee(employee));
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<EmployeeBloc, EmployeeState>(
      listenWhen: (prev, curr) => curr.mutationStatus != prev.mutationStatus,
      listener: (ctx, state) {
        if (state.mutationStatus == MutationStatus.success) {
          Navigator.of(ctx).pop();
          ScaffoldMessenger.of(ctx).showSnackBar(
            SnackBar(
              content: Text(_isEdit ? 'Employee updated.' : 'Employee added.'),
              backgroundColor: Colors.green.shade700,
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
      },
      child: Container(
        width: 480,
        color: AppColors.surface,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildHeader(),
            Expanded(child: _buildForm()),
            _buildFooter(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.tableBorder)),
      ),
      child: Row(
        children: [
          Text(
            _isEdit ? 'Edit Employee' : 'Add Employee',
            style: AppTextStyles.titleLg,
          ),
          const Spacer(),
          IconButton(
            icon: const Icon(Icons.close_rounded),
            onPressed: () => Navigator.of(context).pop(),
            tooltip: 'Close',
          ),
        ],
      ),
    );
  }

  Widget _buildForm() {
    return BlocBuilder<EmployeeBloc, EmployeeState>(
      builder: (context, state) {
        final serverError = state.mutationStatus == MutationStatus.failure
            ? state.mutationError
            : null;
        return SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (serverError != null) ...[
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.errorContainer,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      serverError,
                      style: AppTextStyles.bodyMd
                          .copyWith(color: AppColors.onErrorContainer),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
                _field(controller: _name, label: 'Full Name', validator: _requiredValidator),
                const SizedBox(height: 16),
                _field(
                  controller: _employeeId,
                  label: 'Employee ID',
                  enabled: !_isEdit,
                  validator: _requiredValidator,
                ),
                const SizedBox(height: 16),
                _field(
                  controller: _phone,
                  label: 'Phone',
                  keyboardType: TextInputType.phone,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  validator: (v) {
                    if (v == null || v.isEmpty) return 'Phone is required';
                    if (v.length != 10) return 'Phone must be exactly 10 digits';
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                _field(
                  controller: _email,
                  label: 'Email',
                  keyboardType: TextInputType.emailAddress,
                  validator: (v) {
                    if (v == null || v.isEmpty) return 'Email is required';
                    final emailRegex = RegExp(r'^[\w\-\.]+@([\w\-]+\.)+[\w]{2,4}$');
                    if (!emailRegex.hasMatch(v)) return 'Enter a valid email address';
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                _field(
                  controller: _designation,
                  label: 'Designation',
                  validator: _requiredValidator,
                ),
                const SizedBox(height: 16),
                _field(
                  controller: _department,
                  label: 'Department',
                  validator: _requiredValidator,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildFooter() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: AppColors.tableBorder)),
      ),
      child: BlocBuilder<EmployeeBloc, EmployeeState>(
        builder: (context, state) {
          final isLoading = state.mutationStatus == MutationStatus.loading;
          return Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: isLoading ? null : () => Navigator.of(context).pop(),
                  child: const Text('Cancel'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: isLoading ? null : _submit,
                  child: isLoading
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : Text(_isEdit ? 'Save Changes' : 'Add Employee'),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _field({
    required TextEditingController controller,
    required String label,
    String? Function(String?)? validator,
    TextInputType? keyboardType,
    List<TextInputFormatter>? inputFormatters,
    bool enabled = true,
  }) {
    return TextFormField(
      controller: controller,
      enabled: enabled,
      keyboardType: keyboardType,
      inputFormatters: inputFormatters,
      validator: validator,
      decoration: InputDecoration(labelText: label),
    );
  }

  String? _requiredValidator(String? v) =>
      (v == null || v.trim().isEmpty) ? 'This field is required' : null;
}
