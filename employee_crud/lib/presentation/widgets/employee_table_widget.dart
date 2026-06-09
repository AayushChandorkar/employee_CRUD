import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../domain/entities/employee.dart';

const int _pageSize = 20;

class EmployeeTableWidget extends StatefulWidget {
  final List<Employee> employees;
  final void Function(Employee employee) onEdit;
  final void Function(Employee employee) onDelete;

  const EmployeeTableWidget({
    super.key,
    required this.employees,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  State<EmployeeTableWidget> createState() => _EmployeeTableWidgetState();
}

class _EmployeeTableWidgetState extends State<EmployeeTableWidget> {
  int _page = 0;

  List<Employee> get _paged {
    final start = _page * _pageSize;
    final end = (start + _pageSize).clamp(0, widget.employees.length);
    return widget.employees.sublist(start, end);
  }

  int get _totalPages => (widget.employees.length / _pageSize).ceil();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          decoration: const BoxDecoration(
            color: AppColors.surface,
            border: Border(
              bottom: BorderSide(color: AppColors.tableBorder),
            ),
          ),
          child: _buildTableHeader(),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: _paged.length,
            itemBuilder: (_, i) => _TableRow(
              employee: _paged[i],
              onEdit: widget.onEdit,
              onDelete: widget.onDelete,
            ),
          ),
        ),
        if (_totalPages > 1) _buildPagination(),
      ],
    );
  }

  Widget _buildTableHeader() {
    return Container(
      color: AppColors.tableHeader,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      child: Row(
        children: [
          _headerCell('NAME', flex: 3),
          _headerCell('EMPLOYEE ID', flex: 2),
          _headerCell('DESIGNATION', flex: 3),
          _headerCell('DEPARTMENT', flex: 2),
          _headerCell('ACTIONS', flex: 2, align: TextAlign.center),
        ],
      ),
    );
  }

  Widget _headerCell(String text, {int flex = 1, TextAlign align = TextAlign.left}) {
    return Expanded(
      flex: flex,
      child: Text(
        text,
        style: AppTextStyles.labelMd,
        textAlign: align,
      ),
    );
  }

  Widget _buildPagination() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: AppColors.tableBorder)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Text(
            'Page ${_page + 1} of $_totalPages',
            style: AppTextStyles.bodyMd.copyWith(color: AppColors.onSurfaceVariant),
          ),
          const SizedBox(width: 16),
          IconButton(
            onPressed: _page > 0 ? () => setState(() => _page--) : null,
            icon: const Icon(Icons.chevron_left_rounded),
            iconSize: 20,
          ),
          IconButton(
            onPressed: _page < _totalPages - 1 ? () => setState(() => _page++) : null,
            icon: const Icon(Icons.chevron_right_rounded),
            iconSize: 20,
          ),
        ],
      ),
    );
  }
}

class _TableRow extends StatefulWidget {
  final Employee employee;
  final void Function(Employee) onEdit;
  final void Function(Employee) onDelete;

  const _TableRow({
    required this.employee,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  State<_TableRow> createState() => _TableRowState();
}

class _TableRowState extends State<_TableRow> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        decoration: BoxDecoration(
          color: _hovered ? AppColors.tableRowHover : AppColors.surface,
          border: const Border(bottom: BorderSide(color: AppColors.tableBorder)),
        ),
        child: Row(
          children: [
            _dataCell(widget.employee.name, flex: 3),
            _dataCell(widget.employee.employeeId, flex: 2),
            _dataCell(widget.employee.designation, flex: 3),
            _departmentChip(widget.employee.department),
            Expanded(
              flex: 2,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _ActionButton(
                    icon: Icons.edit_outlined,
                    tooltip: 'Edit',
                    color: AppColors.primaryCta,
                    onTap: () => widget.onEdit(widget.employee),
                  ),
                  const SizedBox(width: 4),
                  _ActionButton(
                    icon: Icons.delete_outline_rounded,
                    tooltip: 'Delete',
                    color: AppColors.error,
                    onTap: () => widget.onDelete(widget.employee),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _dataCell(String text, {int flex = 1}) {
    return Expanded(
      flex: flex,
      child: Tooltip(
        message: text.length > 30 ? text : '',
        child: Text(
          text,
          style: AppTextStyles.bodyMd,
          overflow: TextOverflow.ellipsis,
          maxLines: 1,
        ),
      ),
    );
  }

  Widget _departmentChip(String department) {
    return Expanded(
      flex: 2,
      child: Wrap(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: _chipColor(department).withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              department,
              style: AppTextStyles.bodySm.copyWith(
                color: _chipColor(department),
                fontWeight: FontWeight.w600,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Color _chipColor(String dept) {
    final map = {
      'engineering': const Color(0xFF1A73E8),
      'hr': const Color(0xFF9334E6),
      'finance': const Color(0xFF1E8E3E),
      'marketing': const Color(0xFFE37400),
      'design': const Color(0xFFD93025),
      'operations': const Color(0xFF188038),
    };
    return map[dept.toLowerCase()] ?? AppColors.secondary;
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final Color color;
  final VoidCallback onTap;

  const _ActionButton({
    required this.icon,
    required this.tooltip,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          width: 36,
          height: 36,
          alignment: Alignment.center,
          child: Icon(icon, size: 18, color: color),
        ),
      ),
    );
  }
}
