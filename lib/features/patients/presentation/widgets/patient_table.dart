import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/patient.dart';

class PatientTable extends StatelessWidget {
  const PatientTable({super.key});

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
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: SingleChildScrollView(
                child: DataTable(
                  horizontalMargin: 24,
                  columnSpacing: 32,
                  headingRowHeight: 56,
                  dataRowHeight: 64,
                  headingRowColor: MaterialStateProperty.all(
                    isDark ? Colors.white.withOpacity(0.02) : Colors.grey[50],
                  ),
                  columns: const [
                    DataColumn(label: Text("DATE", style: _columnStyle)),
                    DataColumn(label: Text("TIME", style: _columnStyle)),
                    DataColumn(label: Text("REG NO", style: _columnStyle)),
                    DataColumn(
                      label: Text("PATIENT NAME", style: _columnStyle),
                    ),
                    DataColumn(label: Text("AGE/GENDER", style: _columnStyle)),
                    DataColumn(
                      label: Text("CHECKED IN TO", style: _columnStyle),
                    ),
                    DataColumn(
                      label: Text("CHECKED IN BY", style: _columnStyle),
                    ),
                    DataColumn(
                      label: Text("TREATMENT TYPE", style: _columnStyle),
                    ),
                    DataColumn(label: Text("STATUS", style: _columnStyle)),
                    DataColumn(label: Text("ACTIONS", style: _columnStyle)),
                  ],
                  rows: [
                    _buildRow(
                      context,
                      "17/02/2026",
                      "11:31 AM",
                      "#400",
                      "Vijeesh",
                      "VI",
                      Colors.blue,
                      "26 / Male",
                      "OMR Department",
                      "Reception",
                      "New Case",
                      Colors.purple,
                      "Checked In",
                      AppColors.success,
                      patient: Patient(
                        id: "1",
                        registrationNo: "REG-10254",
                        name: "Vijeesh",
                        age: 26,
                        gender: "Male",
                        checkedInTo: "OMR Department",
                        checkedInBy: "Reception",
                        treatmentType: "New Case",
                        status: "Checked In",
                        date: DateTime(2026, 2, 17),
                        time: "11:31 AM",
                      ),
                    ),
                    _buildRow(
                      context,
                      "17/02/2026",
                      "11:32 AM",
                      "#72",
                      "Sara Zwean",
                      "SZ",
                      Colors.pink,
                      "13 / Female",
                      "OMR Department",
                      "Reception",
                      "Walk-In Case",
                      Colors.blue,
                      "Assigned",
                      AppColors.warning,
                      patient: Patient(
                        id: "2",
                        registrationNo: "REG-10255",
                        name: "Sara Zwean",
                        age: 13,
                        gender: "Female",
                        checkedInTo: "OMR Department",
                        checkedInBy: "Reception",
                        treatmentType: "Walk-In Case",
                        status: "Assigned",
                        date: DateTime(2026, 2, 17),
                        time: "11:32 AM",
                      ),
                    ),
                    _buildRow(
                      context,
                      "17/02/2026",
                      "11:45 AM",
                      "#401",
                      "Michael Jordan",
                      "MJ",
                      Colors.indigo,
                      "45 / Male",
                      "Conservative Dept",
                      "Dr. Smith",
                      "New Case",
                      Colors.purple,
                      "Waiting",
                      Colors.grey,
                    ),
                    _buildRow(
                      context,
                      "17/02/2026",
                      "12:00 PM",
                      "#402",
                      "Emma Stone",
                      "ES",
                      Colors.teal,
                      "32 / Female",
                      "Ortho Department",
                      "Reception",
                      "Follow Up",
                      Colors.orange,
                      "Checked In",
                      AppColors.success,
                    ),
                    _buildRow(
                      context,
                      "17/02/2026",
                      "12:15 PM",
                      "#403",
                      "Tom Brady",
                      "TB",
                      Colors.yellow,
                      "46 / Male",
                      "OMR Department",
                      "Dr. Doe",
                      "Walk-In Case",
                      Colors.blue,
                      "Completed",
                      AppColors.info,
                    ),
                  ],
                ),
              ),
            ),
          ),
          _buildPagination(context),
        ],
      ),
    );
  }

  static const _columnStyle = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.bold,
    color: AppColors.primary,
    letterSpacing: 0.5,
  );

  DataRow _buildRow(
    BuildContext context,
    String date,
    String time,
    String regNo,
    String name,
    String initials,
    Color avatarColor,
    String ageGender,
    String dept,
    String by,
    String type,
    Color typeColor,
    String status,
    Color statusColor, {
    Patient? patient,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return DataRow(
      cells: [
        DataCell(Text(date, style: _dataStyle(isDark))),
        DataCell(Text(time, style: _dataStyle(isDark))),
        DataCell(
          Text(
            regNo,
            style: TextStyle(fontFamily: 'monospace', color: Colors.grey[500]),
          ),
        ),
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
        DataCell(Text(ageGender, style: _dataStyle(isDark))),
        DataCell(Text(dept, style: _dataStyle(isDark))),
        DataCell(Text(by, style: _dataStyle(isDark))),
        DataCell(
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: typeColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(4),
              border: Border.all(color: typeColor.withOpacity(0.2)),
            ),
            child: Text(
              type,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w500,
                color: typeColor,
              ),
            ),
          ),
        ),
        DataCell(
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: statusColor,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  status,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: statusColor,
                  ),
                ),
              ],
            ),
          ),
        ),
        DataCell(
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildActionButton(Icons.visibility_rounded, Colors.grey, () {
                Navigator.pushNamed(
                  context,
                  '/patient-details',
                  arguments: patient,
                );
              }),
              _buildActionButton(Icons.edit_rounded, Colors.grey, () {}),
              _buildActionButton(Icons.delete_rounded, Colors.red[400]!, () {}),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildActionButton(
    IconData icon,
    Color color,
    VoidCallback onPressed,
  ) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 2),
      child: IconButton(
        icon: Icon(icon, size: 18, color: color),
        onPressed: onPressed,
        padding: EdgeInsets.zero,
        constraints: const BoxConstraints(),
        visualDensity: VisualDensity.compact,
      ),
    );
  }

  Widget _buildPagination(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(
            color: isDark ? AppColors.borderDark : AppColors.borderLight,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            "Showing 1-5 of 48 patients",
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
          Row(
            children: [
              _buildPageButton(context, "Previous", isEnabled: false),
              const SizedBox(width: 4),
              _buildPageButton(context, "1", isActive: true),
              const SizedBox(width: 4),
              _buildPageButton(context, "2"),
              const SizedBox(width: 4),
              _buildPageButton(context, "3"),
              const SizedBox(width: 4),
              _buildPageButton(context, "Next"),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPageButton(
    BuildContext context,
    String label, {
    bool isActive = false,
    bool isEnabled = true,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: isActive
            ? AppColors.primary
            : (isDark ? AppColors.surfaceDark : Colors.white),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(
          color: isActive
              ? AppColors.primary
              : (isDark ? AppColors.borderDark : AppColors.borderLight),
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: isActive
              ? Colors.white
              : (isEnabled ? Colors.grey[600] : Colors.grey[300]),
        ),
      ),
    );
  }

  TextStyle _dataStyle(bool isDark) => TextStyle(
    fontSize: 14,
    color: isDark ? AppColors.textDark : AppColors.textLight,
  );
}
