import 'package:diagnosis_and_treatment/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

class PatientProfileView extends StatelessWidget {
  const PatientProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(32),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildGeneralInfoSection(isDark),
              const SizedBox(height: 24),
              _buildAnamnesisSection(isDark),
              const SizedBox(height: 24),
              _buildAppointmentHistorySection(isDark),
            ],
          ),
        ),
      ),
    );
    ();
  }

  Widget _buildAppointmentHistorySection(bool isDark) {
    return _buildSectionCard(
      isDark,
      title: "Appointment History",
      action: TextButton(
        onPressed: () {},
        child: const Text(
          "View All",
          style: TextStyle(
            color: AppColors.primary,
            fontSize: 13,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      padding: EdgeInsets.zero,
      child: SizedBox(
        width: double.infinity,
        child: DataTable(
          columnSpacing: 32,
          horizontalMargin: 24,
          headingRowColor: WidgetStateProperty.all(
            isDark ? Colors.white.withOpacity(0.02) : const Color(0xFFF9FAFB),
          ),
          columns: const [
            DataColumn(label: _TableHeading("Date")),
            DataColumn(label: _TableHeading("Doctor")),
            DataColumn(label: _TableHeading("Treatment")),
            DataColumn(label: _TableHeading("Status")),
          ],
          rows: [
            _buildAppointmentRow(
              "Mar 12, 2024",
              "Dr. Sarah Smith",
              "Routine Checkup",
              "Completed",
            ),
            _buildAppointmentRow(
              "Feb 15, 2024",
              "Dr. Robert Chen",
              "Dental Cleaning",
              "Completed",
            ),
            _buildAppointmentRow(
              "Jan 10, 2024",
              "Dr. Sarah Smith",
              "Initial Consultation",
              "Completed",
            ),
          ],
        ),
      ),
    );
  }

  DataRow _buildAppointmentRow(
    String date,
    String doctor,
    String treatment,
    String status,
  ) {
    return DataRow(
      cells: [
        DataCell(
          Text(date, style: const TextStyle(fontWeight: FontWeight.w500)),
        ),
        DataCell(Text(doctor)),
        DataCell(Text(treatment)),
        DataCell(
          Text(
            status,
            style: const TextStyle(
              color: Color(0xFF22C55E),
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAnamnesisSection(bool isDark) {
    return _buildSectionCard(
      isDark,
      title: "Anamnesis",
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "MEDICAL HISTORY",
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: Colors.grey,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 12),
          const Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              StatusTag(
                label: "Penicillin Allergy",
                bg: Color(0xFFFEF2F2),
                text: Color(0xFFDC2626),
              ),
              StatusTag(
                label: "Mild Asthma",
                bg: Color(0xFFFFF7ED),
                text: Color(0xFFC2410C),
              ),
              StatusTag(
                label: "Hypertension",
                bg: Color(0xFFEFF6FF),
                text: Color(0xFF1D4ED8),
              ),
            ],
          ),
          const SizedBox(height: 24),
          _buildInfoItem(
            "Family History",
            "History of Type 2 Diabetes (Maternal side).",
          ),
          const SizedBox(height: 16),
          _buildInfoItem(
            "Social History",
            "Non-smoker, occasional alcohol consumption. Active lifestyle.",
          ),
        ],
      ),
    );
  }

  Widget _buildSectionCard(
    bool isDark, {
    required String title,
    Widget? action,
    required Widget child,
    EdgeInsets? padding,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E293B) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: isDark
                      ? Colors.white.withOpacity(0.05)
                      : const Color(0xFFF3F4F6),
                ),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (action != null) action,
              ],
            ),
          ),
          Padding(padding: padding ?? const EdgeInsets.all(24), child: child),
        ],
      ),
    );
  }

  Widget _buildGeneralInfoSection(bool isDark) {
    return _buildSectionCard(
      isDark,
      title: "General Information",
      action: TextButton(
        onPressed: () {},
        child: const Text(
          "Edit Info",
          style: TextStyle(
            color: AppColors.primary,
            fontSize: 13,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      child: GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 3,
        childAspectRatio: 3,
        children: [
          _buildInfoItem(
            "Full Name",
            // widget.patient?.name ??
            "Amanda Halvorson",
          ),
          _buildInfoItem("Patient ID", "#PT-8842"),
          _buildInfoItem("Contact Number", "+1 (555) 123-4567"),
          _buildInfoItem("Email Address", "amanda.hal@example.com"),
          _buildInfoItem("Date of Birth", "Oct 12, 1995"),
          _buildInfoItem("Blood Group", "O-Positive"),
        ],
      ),
    );
  }

  Widget _buildInfoItem(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.bold,
            color: Colors.grey[400],
            letterSpacing: 1,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          value,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }
}

class StatusTag extends StatelessWidget {
  final String label;
  final Color bg;
  final Color text;

  const StatusTag({required this.label, required this.bg, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: text,
          fontSize: 11,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class _TableHeading extends StatelessWidget {
  final String label;
  const _TableHeading(this.label);

  @override
  Widget build(BuildContext context) {
    return Text(
      label.toUpperCase(),
      style: const TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.bold,
        color: Colors.grey,
        letterSpacing: 1,
      ),
    );
  }
}
