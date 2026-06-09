import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

class EmptyStateWidget extends StatelessWidget {
  final VoidCallback onAddEmployee;

  const EmptyStateWidget({super.key, required this.onAddEmployee});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerLow,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.people_outline_rounded,
              size: 56,
              color: AppColors.outline,
            ),
          ),
          const SizedBox(height: 24),
          Text('No Employees Yet', style: AppTextStyles.headlineSm),
          const SizedBox(height: 8),
          Text(
            'Get started by adding your first employee\nto the directory.',
            style: AppTextStyles.bodyLg.copyWith(color: AppColors.onSurfaceVariant),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          ElevatedButton.icon(
            onPressed: onAddEmployee,
            icon: const Icon(Icons.add, size: 18),
            label: const Text('Add Employee'),
          ),
        ],
      ),
    );
  }
}
