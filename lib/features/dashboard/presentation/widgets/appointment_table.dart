import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class AppointmentTable extends StatelessWidget {
  const AppointmentTable({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? AppColors.borderDark : AppColors.borderLight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildHeader(context),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              horizontalMargin: 24,
              columnSpacing: 40,
              headingRowHeight: 48,
              dataRowHeight: 64,
              columns: const [
                DataColumn(label: Text("PATIENT", style: _columnStyle)),
                DataColumn(label: Text("TIME", style: _columnStyle)),
                DataColumn(label: Text("PROCEDURE", style: _columnStyle)),
                DataColumn(label: Text("DOCTOR", style: _columnStyle)),
                DataColumn(label: Text("STATUS", style: _columnStyle)),
                DataColumn(label: Text("")),
              ],
              rows: [
                _buildRow(
                  context,
                  "James Potter",
                  "JP",
                  Colors.blue,
                  "09:30 AM",
                  "Root Canal",
                  "Dr. Smith",
                  "In Progress",
                  AppColors.warning,
                ),
                _buildRow(
                  context,
                  "Lily Granger",
                  "LG",
                  Colors.pink,
                  "10:15 AM",
                  "Teeth Cleaning",
                  "Dr. Doe",
                  "Confirmed",
                  AppColors.info,
                ),
                _buildRow(
                  context,
                  "Ron Weasley",
                  "RW",
                  Colors.indigo,
                  "11:00 AM",
                  "Extraction",
                  "Dr. Smith",
                  "Pending",
                  AppColors.textSecondaryLight,
                ),
                _buildRow(
                  context,
                  "Harry Long",
                  "HL",
                  Colors.green,
                  "11:45 AM",
                  "Consultation",
                  "Dr. Brown",
                  "Confirmed",
                  AppColors.info,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "Upcoming Appointments",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: isDark ? AppColors.textDark : AppColors.textLight,
            ),
          ),
          TextButton(
            onPressed: () {},
            child: const Text(
              "View All",
              style: TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  DataRow _buildRow(
    BuildContext context,
    String name,
    String initials,
    Color avatarColor,
    String time,
    String procedure,
    String doctor,
    String status,
    Color statusColor,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return DataRow(
      cells: [
        DataCell(
          Row(
            children: [
              CircleAvatar(
                radius: 16,
                backgroundColor: avatarColor.withOpacity(0.1),
                child: Text(
                  initials,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: avatarColor,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Text(
                name,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: isDark ? AppColors.textDark : AppColors.textLight,
                ),
              ),
            ],
          ),
        ),
        DataCell(Text(time, style: _dataStyle(isDark))),
        DataCell(Text(procedure, style: _dataStyle(isDark))),
        DataCell(Text(doctor, style: _dataStyle(isDark))),
        DataCell(
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              status,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: statusColor,
              ),
            ),
          ),
        ),
        DataCell(
          IconButton(
            icon: const Icon(Icons.more_vert, size: 20, color: Colors.grey),
            onPressed: () {},
          ),
        ),
      ],
    );
  }

  static const _columnStyle = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w600,
    color: Colors.grey,
    letterSpacing: 0.5,
  );

  TextStyle _dataStyle(bool isDark) => TextStyle(
    fontSize: 14,
    color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
  );
}
