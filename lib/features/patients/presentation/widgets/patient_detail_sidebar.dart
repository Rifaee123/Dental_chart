import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
import 'package:diagnosis_and_treatment/features/patients/domain/entities/patient.dart';

class PatientDetailSidebar extends StatelessWidget {
  final int selectedSubIndex;
  final Function(int) onSubItemSelected;
  final Patient? patient;
  final bool hasData;

  const PatientDetailSidebar({
    super.key,
    required this.selectedSubIndex,
    required this.onSubItemSelected,
    this.patient,
    this.hasData = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: 280,
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
        border: Border(
          right: BorderSide(
            color: isDark ? AppColors.borderDark : AppColors.borderLight,
          ),
        ),
      ),
      child: Column(
        children: [
          _buildPatientHeader(context),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _buildSubNavItem(
                  context,
                  0,
                  Icons.fact_check_rounded,
                  "Check In",
                ),
                _buildSubNavItem(
                  context,
                  1,
                  Icons.history_edu_rounded,
                  "Medical History",
                ),
                _buildSubNavItem(
                  context,
                  2,
                  Icons.folder_shared_rounded,
                  "Radiology & Docs",
                ),
                _buildSubNavItem(
                  context,
                  3,
                  Icons.medical_information_rounded,
                  "Diagnosis & Treatment",
                ),
                _buildSubNavItem(context, 4, Icons.speed_rounded, "Express CS"),
                _buildSubNavItem(
                  context,
                  5,
                  Icons.medication_rounded,
                  "Prescription",
                ),
                _buildSubNavItem(context, 6, Icons.payments_rounded, "Billing"),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPatientHeader(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final name = patient?.name ?? (hasData ? "Mr. Vijeesh" : "New Patient");
    final registration =
        patient?.registrationNo ?? (hasData ? "REG-10254" : "Not Assigned");

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 24),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withOpacity(0.02) : Colors.grey[50],
        border: Border(
          bottom: BorderSide(
            color: isDark ? AppColors.borderDark : AppColors.borderLight,
          ),
        ),
      ),
      child: Column(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: hasData ? Colors.blue[100] : Colors.grey[200],
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 4),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Center(
              child: hasData
                  ? Text(
                      name.split(" ").last[0].toUpperCase(),
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    )
                  : Icon(
                      Icons.person_add_rounded,
                      color: Colors.grey[400],
                      size: 32,
                    ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            name,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (hasData) ...[
                Text(
                  "${patient?.age ?? 26} Years",
                  style: TextStyle(color: Colors.grey[500], fontSize: 13),
                ),
                const SizedBox(width: 8),
                Text("•", style: TextStyle(color: Colors.grey[300])),
                const SizedBox(width: 8),
                Text(
                  patient?.gender ?? "Male",
                  style: TextStyle(color: Colors.grey[500], fontSize: 13),
                ),
              ] else
                Text(
                  registration,
                  style: TextStyle(
                    color: Colors.grey[500],
                    fontSize: 13,
                    fontStyle: FontStyle.italic,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: hasData
                  ? Colors.green.withOpacity(0.1)
                  : Colors.amber.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: hasData
                    ? Colors.green.withOpacity(0.2)
                    : Colors.amber.withOpacity(0.2),
              ),
            ),
            child: Text(
              hasData ? "Active Patient" : "Pending Registration",
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: hasData ? Colors.green : Colors.amber[700],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSubNavItem(
    BuildContext context,
    int index,
    IconData icon,
    String label,
  ) {
    final isSelected = selectedSubIndex == index;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: InkWell(
        onTap: () => onSubItemSelected(index),
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: isSelected
                ? AppColors.primary.withOpacity(0.1)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
            border: isSelected
                ? const Border(
                    left: BorderSide(color: AppColors.primary, width: 4),
                  )
                : null,
          ),
          child: Row(
            children: [
              Icon(
                icon,
                size: 20,
                color: isSelected ? AppColors.primary : Colors.grey[500],
              ),
              const SizedBox(width: 12),
              Text(
                label,
                style: TextStyle(
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                  color: isSelected
                      ? AppColors.primary
                      : (isDark ? AppColors.textDark : AppColors.textLight),
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
