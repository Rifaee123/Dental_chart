import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class Department {
  final String name;
  final String fullName;
  final String description;
  final IconData icon;
  final Color color;

  Department({
    required this.name,
    required this.fullName,
    required this.description,
    required this.icon,
    required this.color,
  });
}

class DepartmentSelectionGrid extends StatelessWidget {
  final VoidCallback onBack;
  final Function(Department) onSelect;

  DepartmentSelectionGrid({
    super.key,
    required this.onBack,
    required this.onSelect,
  });

  final List<Department> departments = [
    Department(
      name: "OMR",
      fullName: "Oral Medicine & Radiology",
      description: "Diagnostics & Imaging",
      icon: Icons.biotech_rounded,
      color: Colors.blue,
    ),
    Department(
      name: "OMFS",
      fullName: "Oral & Maxillofacial Surgery",
      description: "Surgical Procedures",
      icon: Icons.medical_services_rounded,
      color: Colors.red,
    ),
    Department(
      name: "Periodontics",
      fullName: "Gum Disease & Implants",
      description: "Periodontal Care",
      icon: Icons.water_drop_rounded,
      color: Colors.green,
    ),
    Department(
      name: "Endodontics",
      fullName: "Root Canal Treatment",
      description: "Conservative Care",
      icon: Icons.science_rounded,
      color: Colors.purple,
    ),
    Department(
      name: "Orthodontics",
      fullName: "Braces & Aligners",
      description: "Dental Alignment",
      icon: Icons.straighten_rounded,
      color: Colors.cyan,
    ),
    Department(
      name: "Pedodontics",
      fullName: "Pediatric Dentistry",
      description: "Child Dental Care",
      icon: Icons.child_care_rounded,
      color: Colors.pink,
    ),
    Department(
      name: "Prosthodontics",
      fullName: "Dentures & Crowns",
      description: "Restorative Dentistry",
      icon: Icons.precision_manufacturing_rounded,
      color: Colors.orange,
    ),
    Department(
      name: "Public Health",
      fullName: "Community Dentistry",
      description: "Preventive Care",
      icon: Icons.public_rounded,
      color: Colors.teal,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                InkWell(
                  onTap: onBack,
                  child: Row(
                    children: [
                      const Icon(
                        Icons.arrow_back_rounded,
                        size: 16,
                        color: AppColors.primary,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        "Back to Patient Profile",
                        style: TextStyle(
                          color: AppColors.primary,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  "Select Department to Add Diagnosis",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: isDark ? AppColors.textDark : AppColors.textLight,
                  ),
                ),
                Text(
                  "Choose a specialized department to create a new diagnosis record.",
                  style: TextStyle(fontSize: 14, color: Colors.grey[500]),
                ),
              ],
            ),
            _buildActionButtons(isDark),
          ],
        ),
        const SizedBox(height: 32),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            crossAxisSpacing: 24,
            mainAxisSpacing: 24,
            childAspectRatio: 0.9,
          ),
          itemCount: departments.length,
          itemBuilder: (context, index) {
            final dept = departments[index];
            return _buildDepartmentCard(context, dept, isDark);
          },
        ),
      ],
    );
  }

  Widget _buildActionButtons(bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceDark : Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isDark ? AppColors.borderDark : AppColors.borderLight,
        ),
      ),
      child: Row(
        children: [
          Icon(Icons.history_rounded, size: 18, color: Colors.grey[600]),
          const SizedBox(width: 8),
          Text(
            "View History",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: isDark ? AppColors.textDark : AppColors.textLight,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDepartmentCard(
    BuildContext context,
    Department dept,
    bool isDark,
  ) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceDark : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? AppColors.borderDark : AppColors.borderLight,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: dept.color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(dept.icon, color: dept.color, size: 28),
          ),
          const SizedBox(height: 20),
          Text(
            dept.name,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: isDark ? AppColors.textDark : AppColors.textLight,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            dept.fullName.toUpperCase(),
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: Colors.grey[500],
              letterSpacing: 0.5,
            ),
          ),
          const Spacer(),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () => onSelect(dept),
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: AppColors.primary),
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                "Select Department",
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
