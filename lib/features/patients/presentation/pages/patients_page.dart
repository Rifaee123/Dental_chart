import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
import 'package:diagnosis_and_treatment/features/dashboard/presentation/widgets/sidebar.dart';
import '../widgets/patient_table.dart';
import '../widgets/patient_filters.dart';

class PatientsPage extends StatefulWidget {
  const PatientsPage({super.key});

  @override
  State<PatientsPage> createState() => _PatientsPageState();
}

class _PatientsPageState extends State<PatientsPage> {
  int _selectedIndex = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          Sidebar(
            selectedIndex: _selectedIndex,
            onItemSelected: (index) {
              if (index == 0) {
                Navigator.of(context).pushReplacementNamed('/dashboard');
              } else if (index != 1) {
                setState(() => _selectedIndex = index);
              }
            },
          ),
          Expanded(
            child: Column(
              children: [
                _buildHeader(context),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildPageHeader(context),
                        const SizedBox(height: 24),
                        const Expanded(child: PatientTable()),
                        const SizedBox(height: 16),
                        const Center(
                          child: Text(
                            "© 2024 DentsSoftware Hospital Management System. All rights reserved.",
                            style: TextStyle(color: Colors.grey, fontSize: 12),
                          ),
                        ),
                      ],
                    ),
                  ),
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
    final screenWidth = MediaQuery.of(context).size.width;

    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
        border: Border(
          bottom: BorderSide(
            color: isDark ? AppColors.borderDark : AppColors.borderLight,
          ),
        ),
      ),
      child: Row(
        children: [
          if (screenWidth > 800)
            Expanded(
              child: Container(
                constraints: const BoxConstraints(maxWidth: 400),
                height: 40,
                decoration: BoxDecoration(
                  color: isDark
                      ? const Color(0xFF1E293B)
                      : const Color(0xFFF9FAFB),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: isDark
                        ? AppColors.borderDark
                        : AppColors.borderLight,
                  ),
                ),
                child: const TextField(
                  decoration: InputDecoration(
                    hintText: "Search Patients...",
                    hintStyle: TextStyle(fontSize: 13, color: Colors.grey),
                    prefixIcon: Icon(
                      Icons.search_rounded,
                      size: 20,
                      color: Colors.grey,
                    ),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(vertical: 8),
                  ),
                ),
              ),
            )
          else
            const Icon(Icons.search, color: Colors.grey),
          const SizedBox(width: 16),
          _buildHeaderButton(
            Icons.add,
            "New Patient",
            AppColors.primary,
            Colors.white,
          ),
          const SizedBox(width: 12),
          _buildHeaderButton(
            Icons.event_note_rounded,
            "Quick Appointment",
            Colors.transparent,
            AppColors.primary,
            isOutlined: true,
          ),
          const Spacer(),
          _buildIconButton(Icons.notifications_none_rounded, hasBadge: true),
          const SizedBox(width: 8),
          _buildIconButton(Icons.settings_outlined),
        ],
      ),
    );
  }

  Widget _buildHeaderButton(
    IconData icon,
    String label,
    Color bg,
    Color text, {
    bool isOutlined = false,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(8),
        border: isOutlined ? Border.all(color: AppColors.borderLight) : null,
      ),
      child: Row(
        children: [
          Icon(icon, size: 16, color: text),
          const SizedBox(width: 8),
          Text(
            label,
            style: TextStyle(
              color: text,
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIconButton(IconData icon, {bool hasBadge = false}) {
    return Stack(
      children: [
        IconButton(
          icon: Icon(icon, color: Colors.grey[600]),
          onPressed: () {},
        ),
        if (hasBadge)
          Positioned(
            top: 12,
            right: 12,
            child: Container(
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                color: Colors.red,
                shape: BoxShape.circle,
                border: Border.fromBorderSide(
                  BorderSide(color: Colors.white, width: 1),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildPageHeader(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Patient List",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: isDark ? AppColors.textDark : AppColors.textLight,
                  ),
                ),
                Text(
                  "Manage patient records and check-in status.",
                  style: TextStyle(
                    fontSize: 14,
                    color: isDark
                        ? AppColors.textSecondaryDark
                        : AppColors.textSecondaryLight,
                  ),
                ),
              ],
            ),
            const PatientFilters(),
          ],
        ),
      ],
    );
  }
}
