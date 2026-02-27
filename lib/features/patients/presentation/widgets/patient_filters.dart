import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class PatientFilters extends StatelessWidget {
  const PatientFilters({super.key});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: [
        _buildFilter(context, "STATUS:", [
          "All Status",
          "Checked In",
          "Assigned",
          "Completed",
        ]),
        _buildFilter(context, "DOCTOR:", [
          "All Doctors",
          "Dr. Smith",
          "Dr. Doe",
        ]),
        _buildFilter(context, "DATE:", ["Today", "Yesterday", "This Week"]),
      ],
    );
  }

  Widget _buildFilter(
    BuildContext context,
    String label,
    List<String> options,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceDark : Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isDark ? AppColors.borderDark : AppColors.borderLight,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: Colors.grey[500],
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(width: 8),
          DropdownButton<String>(
            value: options[0],
            isDense: true,
            underline: const SizedBox(),
            icon: const Icon(Icons.keyboard_arrow_down, size: 16),
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: isDark ? AppColors.textDark : AppColors.textLight,
            ),
            items: options.map((String value) {
              return DropdownMenuItem<String>(value: value, child: Text(value));
            }).toList(),
            onChanged: (_) {},
          ),
        ],
      ),
    );
  }
}
