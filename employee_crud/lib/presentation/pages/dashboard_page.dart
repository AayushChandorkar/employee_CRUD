import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/theme/app_colors.dart';
import '../../domain/entities/employee.dart';
import '../bloc/employee_bloc.dart';
import '../bloc/employee_event.dart';
import '../bloc/employee_state.dart';
import '../widgets/app_sidebar.dart';
import '../widgets/app_top_bar.dart';
import '../widgets/empty_state_widget.dart';
import '../widgets/employee_table_widget.dart';
import '../widgets/employee_form_drawer.dart';
import '../widgets/delete_dialog.dart';
import '../widgets/error_banner.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  @override
  void initState() {
    super.initState();
    context.read<EmployeeBloc>().add(LoadEmployees());
  }

  void _openForm({Employee? employee}) {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'Close',
      barrierColor: Colors.black.withValues(alpha: 0.4),
      transitionDuration: const Duration(milliseconds: 250),
      pageBuilder: (ctx, anim, _) => Align(
        alignment: Alignment.centerRight,
        child: Material(
          color: Colors.transparent,
          child: SlideTransition(
            position: Tween<Offset>(begin: const Offset(1, 0), end: Offset.zero)
                .animate(CurvedAnimation(parent: anim, curve: Curves.easeOut)),
            child: SizedBox(
              height: double.infinity,
              child: BlocProvider.value(
                value: context.read<EmployeeBloc>(),
                child: EmployeeFormDrawer(employee: employee),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _openDeleteDialog(Employee employee) {
    showDialog(
      context: context,
      builder: (_) => BlocProvider.value(
        value: context.read<EmployeeBloc>(),
        child: DeleteDialog(employee: employee),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          const AppSidebar(),
          const VerticalDivider(width: 1),
          Expanded(
            child: Column(
              children: [
                AppTopBar(onAddEmployee: () => _openForm()),
                Expanded(child: _buildBody()),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBody() {
    return BlocBuilder<EmployeeBloc, EmployeeState>(
      builder: (context, state) {
        if (state.status == EmployeeStatus.loading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state.status == EmployeeStatus.failure) {
          return ErrorBanner(
            message: state.errorMessage ?? 'Failed to load employees.',
            onRetry: () => context.read<EmployeeBloc>().add(LoadEmployees()),
          );
        }

        if (state.employees.isEmpty) {
          return EmptyStateWidget(onAddEmployee: () => _openForm());
        }

        return Container(
          color: AppColors.background,
          padding: const EdgeInsets.all(24),
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: AppColors.tableBorder),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x14000000),
                  blurRadius: 3,
                  offset: Offset(0, 1),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: EmployeeTableWidget(
                employees: state.employees,
                onEdit: (e) => _openForm(employee: e),
                onDelete: _openDeleteDialog,
              ),
            ),
          ),
        );
      },
    );
  }
}
