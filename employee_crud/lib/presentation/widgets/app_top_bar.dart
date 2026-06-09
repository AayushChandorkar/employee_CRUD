import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

class AppTopBar extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback onAddEmployee;

  const AppTopBar({super.key, required this.onAddEmployee});

  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64,
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(bottom: BorderSide(color: AppColors.tableBorder)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Row(
        children: [
          Text('Employee Management', style: AppTextStyles.titleLg),
          const Spacer(),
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
