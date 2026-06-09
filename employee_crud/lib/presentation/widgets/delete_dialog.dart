import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../domain/entities/employee.dart';
import '../bloc/employee_bloc.dart';
import '../bloc/employee_event.dart';
import '../bloc/employee_state.dart';

class DeleteDialog extends StatelessWidget {
  final Employee employee;

  const DeleteDialog({super.key, required this.employee});

  @override
  Widget build(BuildContext context) {
    return BlocListener<EmployeeBloc, EmployeeState>(
      listenWhen: (prev, curr) => curr.mutationStatus != prev.mutationStatus,
      listener: (ctx, state) {
        if (state.mutationStatus == MutationStatus.success) {
          Navigator.of(ctx).pop();
          ScaffoldMessenger.of(ctx).showSnackBar(
            SnackBar(
              content: Text('${employee.name} has been removed.'),
              backgroundColor: Colors.green.shade700,
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
        if (state.mutationStatus == MutationStatus.failure) {
          Navigator.of(ctx).pop();
          ScaffoldMessenger.of(ctx).showSnackBar(
            SnackBar(
              content: Text(state.mutationError ?? 'Something went wrong. Please try again.'),
              backgroundColor: AppColors.error,
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
      },
      child: Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Container(
          width: 400,
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppColors.errorContainer,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.delete_outline_rounded,
                        color: AppColors.error, size: 20),
                  ),
                  const SizedBox(width: 12),
                  Text('Delete Employee', style: AppTextStyles.titleLg),
                ],
              ),
              const SizedBox(height: 16),
              RichText(
                text: TextSpan(
                  style: AppTextStyles.bodyMd
                      .copyWith(color: AppColors.onSurfaceVariant),
                  children: [
                    const TextSpan(text: 'Are you sure you want to delete '),
                    TextSpan(
                      text: employee.name,
                      style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          color: AppColors.onSurface),
                    ),
                    const TextSpan(
                        text:
                            '? This action cannot be undone.'),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              BlocBuilder<EmployeeBloc, EmployeeState>(
                builder: (context, state) {
                  final isLoading = state.mutationStatus == MutationStatus.loading;
                  return Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: isLoading
                              ? null
                              : () => Navigator.of(context).pop(),
                          child: const Text('Cancel'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.error,
                          ),
                          onPressed: isLoading
                              ? null
                              : () => context
                                  .read<EmployeeBloc>()
                                  .add(DeleteEmployee(employee.id!)),
                          child: isLoading
                              ? const SizedBox(
                                  width: 18,
                                  height: 18,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.white,
                                  ),
                                )
                              : const Text('Delete'),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
